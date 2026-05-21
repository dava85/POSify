import 'package:flutter/material.dart';

import '../pages/add_product_page.dart';
import '../pages/history_page.dart';
import '../pages/home_page.dart';

class CustomBottomNavbar extends StatelessWidget {
  final int currentIndex;

  const CustomBottomNavbar({
    super.key,
    required this.currentIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(15),
      padding: const EdgeInsets.symmetric(
        vertical: 10,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment:
            MainAxisAlignment.spaceAround,
        children: [

          /// HOME
          GestureDetector(
            onTap: () {
              if (currentIndex != 0) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        const HomePage(),
                  ),
                );
              }
            },
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [

                Icon(
                  Icons.home_rounded,
                  color: currentIndex == 0
                      ? const Color(0xffff7b00)
                      : Colors.grey,
                ),

                const SizedBox(height: 4),

                Text(
                  'Home',
                  style: TextStyle(
                    color: currentIndex == 0
                        ? const Color(0xffff7b00)
                        : Colors.grey,
                    fontWeight:
                        FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),

          /// ADD PRODUCT
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      const AddProductPage(),
                ),
              );
            },
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0xffff9f43),
                    Color(0xffff7b00),
                  ],
                ),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.add,
                color: Colors.white,
                size: 30,
              ),
            ),
          ),

          /// HISTORY
          GestureDetector(
            onTap: () {
              if (currentIndex != 1) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        const HistoryPage(),
                  ),
                );
              }
            },
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [

                Icon(
                  Icons.receipt_long_rounded,
                  color: currentIndex == 1
                      ? const Color(0xffff7b00)
                      : Colors.grey,
                ),

                const SizedBox(height: 4),

                Text(
                  'Riwayat',
                  style: TextStyle(
                    color: currentIndex == 1
                        ? const Color(0xffff7b00)
                        : Colors.grey,
                    fontWeight:
                        FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}