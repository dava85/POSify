import 'package:flutter/material.dart';

import 'home_page.dart';
import 'history_page.dart';
import 'add_product_page.dart';
import 'manage_product_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() =>
      _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int currentIndex = 0;

  final pages = [
    const HomePage(),
    const HistoryPage(),
  ];

  final titles = [
    'POSify',
    'Riwayat Pesanan',
  ];

  final subtitles = [
    'Fast. Simple. Reliable',
    'Semua transaksi tersimpan',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          const Color(0xfff7f7f7),

      /// TOP BAR
      appBar: AppBar(
        automaticallyImplyLeading: false,
        elevation: 0,
        backgroundColor:
            Colors.transparent,

        title: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            Text(
              titles[currentIndex],
              style: const TextStyle(
                color: Colors.black,
                fontWeight:
                    FontWeight.bold,
                fontSize: 24,
              ),
            ),

            const SizedBox(height: 3),

            Text(
              subtitles[currentIndex],
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 13,
              ),
            ),
          ],
        ),
        actions: [
  if (currentIndex == 0) // Home
    IconButton(
      onPressed: () {
        // nanti buka halaman manage produk
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const ManageProductPage(),
          ),
        );
      },
      icon: const Icon(
        Icons.inventory_2_outlined,
        color: Color(0xffff7b00),
      ),
    ),

  if (currentIndex == 1) // History
    IconButton(
      onPressed: () {
      },
      icon: const Icon(
        Icons.filter_list,
        color: Color(0xffff7b00),
      ),
    ),
],
      ),

      /// PAGE
      body: IndexedStack(
        index: currentIndex,
        children: pages,
      ),

      /// NAVBAR
      bottomNavigationBar: Container(
        margin: const EdgeInsets.all(15),
        padding: const EdgeInsets.symmetric(
          vertical: 10,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius:
              BorderRadius.circular(22),
          boxShadow: [
            BoxShadow(
              color:
                  Colors.black.withOpacity(0.05),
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
                setState(() {
                  currentIndex = 0;
                });
              },
              child: Column(
                mainAxisSize:
                    MainAxisSize.min,
                children: [
                  Icon(
                    Icons.home_rounded,
                    color:
                        currentIndex == 0
                            ? const Color(
                                0xffff7b00)
                            : Colors.grey,
                  ),

                  const SizedBox(height: 4),

                  Text(
                    'Home',
                    style: TextStyle(
                      color:
                          currentIndex == 0
                              ? const Color(
                                  0xffff7b00)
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
                padding:
                    const EdgeInsets.all(14),
                decoration:
                    const BoxDecoration(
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
                setState(() {
                  currentIndex = 1;
                });
              },
              child: Column(
                mainAxisSize:
                    MainAxisSize.min,
                children: [
                  Icon(
                    Icons
                        .receipt_long_rounded,
                    color:
                        currentIndex == 1
                            ? const Color(
                                0xffff7b00)
                            : Colors.grey,
                  ),

                  const SizedBox(height: 4),

                  Text(
                    'Riwayat',
                    style: TextStyle(
                      color:
                          currentIndex == 1
                              ? const Color(
                                  0xffff7b00)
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
      ),
    );
  }
}