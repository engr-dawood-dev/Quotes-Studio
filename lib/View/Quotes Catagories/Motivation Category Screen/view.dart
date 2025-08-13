import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:share_plus/share_plus.dart';
import '../../../Controller/Quotes Categories Controller/Motivation Category Controller/motivation_category_screen.dart';
import '../../constants/theme_view.dart';

class MotivationCategoryScreen extends StatelessWidget {
  MotivationCategoryScreen({super.key});
  final MotivationCategoriesController quoteController =
      Get.put(MotivationCategoriesController());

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
          child: Obx(
            () {
              if (quoteController.successQuotes.isEmpty) {
                return Center(
                  child: CircularProgressIndicator(
                    color: secondaryColor,
                  ),
                );
              }
              return ListView.builder(
                itemCount: quoteController.successQuotes.length,
                itemBuilder: (context, index) {
                  final quote = quoteController.successQuotes[index];
                  final isFavorite =
                      quoteController.favoriteQuotes.contains(quote['quoteId']);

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
                                color: secondaryColor,
                                fontWeight: FontWeight.w500,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 16),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                IconButton(
                                  onPressed: () {
                                    quoteController
                                        .toggleFavorite(quote['quoteId']);
                                  },
                                  icon: Obx(
                                    () => Icon(
                                      Icons.favorite,
                                      color: quoteController.favoriteQuotes
                                              .contains(quote['quoteId'])
                                          ? secondaryColor
                                          : Colors.grey,
                                    ),
                                  ),
                                ),
                                IconButton(
                                  onPressed: () {
                                    Share.share(
                                      quote['text'],
                                      subject: 'Quotes Studio!',
                                    );
                                  },
                                  icon: const Icon(
                                    Icons.share,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}
