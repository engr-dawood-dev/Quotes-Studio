import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import 'package:quotes_studio/View/constants/theme_view.dart';
import '../../Controller/Favourite Quotes Controller/favourite_quotes_controller.dart';

class FavouriteQuotes extends StatelessWidget {
  FavouriteQuotes({super.key});

  final FavoriteQuotesController favoriteQuotesController =
  Get.put(FavoriteQuotesController());

  @override
  Widget build(BuildContext context) {
    var appHeight = MediaQuery.of(context).size.height;
    var appWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      body: SafeArea(
        child: Container(
          height: appHeight,
          width: appWidth,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFFFEB47B),
                Color(0xFF12FFF7),
              ],
            ),
          ),
          child: Obx(() {
            if (favoriteQuotesController.isLoading.value) {
              return  Center(
                child: CircularProgressIndicator(
                  color: secondaryColor,
                ),
              );
            }

            if (favoriteQuotesController.favoriteQuotes.isEmpty) {
              return Center(
                child: Text(
                  "No favourite quotes!",
                  style: GoogleFonts.poppins(
                    color: const Color(0xFF4A4A4A),
                    fontSize: appWidth * 0.06,
                  ),
                ),
              );
            }

            return ListView.builder(
              itemCount: favoriteQuotesController.favoriteQuotes.length,
              itemBuilder: (context, index) {
                final quote = favoriteQuotesController.favoriteQuotes[index];
                return Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 16.0,
                        horizontal: 12.0,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            quote['text'],
                            style: GoogleFonts.poppins(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "Category: ${quote['category']}",
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              color: Colors.grey[600],
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 12),
                          IconButton(
                            icon:  Icon(Icons.favorite, color: secondaryColor),
                            onPressed: () {
                              favoriteQuotesController.updateFavoriteQuotes(
                                quote['quoteId'],
                                false, // Toggle to remove from favorites
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            );
          }),
        ),
      ),
    );
  }
}
