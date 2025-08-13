import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

class MotivationCategoriesController extends GetxController {

  var successQuotes = <Map<String, dynamic>>[].obs;

  var favoriteQuotes = <String>{}.obs; // Stores the quoteId of favorite quotes

  @override
  void onInit() {
    fetchSuccessQuotes();
    fetchUserFavorites();
    super.onInit();
  }

  void fetchSuccessQuotes() async {
    try {
      QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection('quotes')
          .where('category', isEqualTo: 'Motivation')
          .get();

      successQuotes.value = querySnapshot.docs
          .map((doc) =>
      {
        'quoteId': doc['quoteId'],
        'text': doc['text'],
        'category': doc['category'],
      })
          .toList();
    } catch (e) {
      print("Error fetching quotes: $e");
    }
  }

  void fetchUserFavorites() async {
    try {
      String userId = FirebaseAuth.instance.currentUser!.uid;
      DocumentSnapshot userDoc = await FirebaseFirestore.instance
          .collection('users')
          .doc(userId)
          .get();

      if (userDoc.exists && userDoc['favoriteQuotes'] != null) {
        favoriteQuotes.clear();
        favoriteQuotes.addAll(List<String>.from(userDoc['favoriteQuotes']));
        favoriteQuotes.refresh(); // Notify UI of the initial state
      }
    } catch (e) {
      print("Error fetching user favorites: $e");
    }
  }


  void toggleFavorite(String quoteId) async {
    try {
      String userId = FirebaseAuth.instance.currentUser!.uid;

      if (favoriteQuotes.contains(quoteId)) {
        // Remove from favorites
        favoriteQuotes.remove(quoteId);
        favoriteQuotes.refresh(); // Notify UI immediately
        await FirebaseFirestore.instance
            .collection('users')
            .doc(userId)
            .update({
          'favoriteQuotes': FieldValue.arrayRemove([quoteId]),
        });
      } else {
        // Add to favorites
        favoriteQuotes.add(quoteId);
        favoriteQuotes.refresh(); // Notify UI immediately
        await FirebaseFirestore.instance
            .collection('users')
            .doc(userId)
            .set({
          'favoriteQuotes': FieldValue.arrayUnion([quoteId]),
        }, SetOptions(merge: true));
      }
    } catch (e) {
      print("Error toggling favorite: $e");
    }
  }
}