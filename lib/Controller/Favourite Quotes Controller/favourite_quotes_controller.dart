import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FavoriteQuotesController extends GetxController {
  var favoriteQuotes = <Map<String, dynamic>>[].obs; // List of user's favorite quotes
  var isLoading = true.obs; // Loading indicator

  @override
  void onInit() {
    super.onInit();
    _listenToFavoriteQuotes(); // Start real-time listener for favorite quotes
  }

  void _listenToFavoriteQuotes() {
    String userId = FirebaseAuth.instance.currentUser!.uid;

    FirebaseFirestore.instance
        .collection('users')
        .doc(userId)
        .snapshots()
        .listen((userDoc) async {
      try {
        isLoading.value = true; // Start loading indicator
        if (userDoc.exists && userDoc['favoriteQuotes'] != null) {
          List<String> favoriteQuoteIds = List<String>.from(userDoc['favoriteQuotes']);

          if (favoriteQuoteIds.isNotEmpty) {
            QuerySnapshot querySnapshot = await FirebaseFirestore.instance
                .collection('quotes')
                .where('quoteId', whereIn: favoriteQuoteIds)
                .get();

            favoriteQuotes.value = querySnapshot.docs
                .map((doc) => {
              'quoteId': doc['quoteId'],
              'text': doc['text'],
              'category': doc['category'],
            })
                .toList();
          } else {
            favoriteQuotes.clear(); // No favorites
          }
        } else {
          favoriteQuotes.clear(); // No document or empty favorites
        }
      } catch (e) {
        print("Error fetching favorite quotes: $e");
      } finally {
        isLoading.value = false; // Stop loading indicator
      }
    });
  }

  void updateFavoriteQuotes(String quoteId, bool isFavorite) async {
    try {
      String userId = FirebaseAuth.instance.currentUser!.uid;
      DocumentReference userDocRef =
      FirebaseFirestore.instance.collection('users').doc(userId);

      if (isFavorite) {
        // Add to favorites
        await userDocRef.update({
          'favoriteQuotes': FieldValue.arrayUnion([quoteId]),
        });
      } else {
        // Remove from favorites
        await userDocRef.update({
          'favoriteQuotes': FieldValue.arrayRemove([quoteId]),
        });
      }
    } catch (e) {
      print("Error updating favorites: $e");
    }
  }
}
