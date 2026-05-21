import 'dart:async';

import 'package:flutter/material.dart';

class PaymentSuccessPage extends StatefulWidget {
  const PaymentSuccessPage({super.key});

  @override
  State<PaymentSuccessPage> createState() =>
      _PaymentSuccessPageState();
}

class _PaymentSuccessPageState
    extends State<PaymentSuccessPage>
    with SingleTickerProviderStateMixin {

  late AnimationController controller;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    controller.forward();

    Timer(
      const Duration(seconds: 2),
      () {
        if (mounted) {
          Navigator.pop(context);
        }
      },
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff6fff7),

      body: Center(
        child: ScaleTransition(
          scale: CurvedAnimation(
            parent: controller,
            curve: Curves.elasticOut,
          ),

          child: Column(
            mainAxisAlignment:
                MainAxisAlignment.center,
            children: [

              /// ICON
              Container(
                width: 130,
                height: 130,

                decoration: BoxDecoration(
                  color: Color(0xffff7b00),
                  shape: BoxShape.circle,

                  boxShadow: [
                    BoxShadow(
                      color: Color(0xffff7b00)
                          .withOpacity(0.3),
                      blurRadius: 25,
                    ),
                  ],
                ),

                child: const Icon(
                  Icons.check,
                  color: Colors.white,
                  size: 80,
                ),
              ),

              const SizedBox(height: 30),

              /// TITLE
              const Text(
                'Pembayaran Berhasil',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              /// SUBTITLE
              const Text(
                'Transaksi berhasil disimpan',
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 15,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}