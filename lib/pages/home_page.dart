import 'dart:io';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../database/database_helper.dart';
import '../models/order.dart';
import '../models/order_item.dart';
import '../providers/cart_provider.dart';
import '../providers/product_provider.dart';
import 'payment_success_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() =>
      _HomePageState();
}

class _HomePageState extends State<HomePage>
    with AutomaticKeepAliveClientMixin {
  final currency = NumberFormat.currency(
    locale: 'id_ID',
    symbol: 'Rp ',
    decimalDigits: 0,
  );

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context
          .read<ProductProvider>()
          .getAllProducts();
    });
  }

  /// CART BOTTOM SHEET
  void _showCartBottomSheet(
      BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) {
        return Consumer<CartProvider>(
          builder:
              (context, cartProvider, child) {
            return Container(
              height:
                  MediaQuery.of(context)
                          .size
                          .height *
                      0.78,
              decoration: const BoxDecoration(
                color: Color(0xfff8f8f8),
                borderRadius:
                    BorderRadius.vertical(
                  top: Radius.circular(30),
                ),
              ),
              child: Column(
                children: [

                  /// HANDLE
                  Container(
                    margin:
                        const EdgeInsets.only(
                            top: 12),
                    width: 70,
                    height: 6,
                    decoration: BoxDecoration(
                      color:
                          Colors.grey.shade300,
                      borderRadius:
                          BorderRadius.circular(
                              20),
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// HEADER
                  Padding(
                    padding:
                        const EdgeInsets.symmetric(
                      horizontal: 20,
                    ),
                    child: Row(
                      mainAxisAlignment:
                          MainAxisAlignment
                              .spaceBetween,
                      children: [

                        const Text(
                          'Keranjang',
                          style: TextStyle(
                            fontSize: 25,
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),

                        Container(
                          padding:
                              const EdgeInsets.symmetric(
                            horizontal: 15,
                            vertical: 8,
                          ),
                          decoration:
                              BoxDecoration(
                            color: Colors
                                .orange.shade100,
                            borderRadius:
                                BorderRadius.circular(
                                    12),
                          ),
                          child: Text(
                            '${cartProvider.carts.fold(0, (sum, item) => sum + item.qty)} Item',
                            style:
                                const TextStyle(
                              color: Color(
                                  0xffff7b00),
                              fontWeight:
                                  FontWeight
                                      .bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// LIST CART
                  Expanded(
                    child:
                        cartProvider.carts.isEmpty
                            ? const Center(
                                child: Text(
                                  'Keranjang masih kosong',
                                  style:
                                      TextStyle(
                                    color:
                                        Colors.grey,
                                    fontSize: 16,
                                  ),
                                ),
                              )
                            : ListView.builder(
                                padding:
                                    const EdgeInsets.symmetric(
                                  horizontal:
                                      20,
                                ),
                                itemCount:
                                    cartProvider
                                        .carts
                                        .length,
                                itemBuilder:
                                    (context,
                                        index) {
                                  final cart =
                                      cartProvider
                                              .carts[
                                          index];

                                  return Container(
                                    margin:
                                        const EdgeInsets
                                            .only(
                                      bottom: 15,
                                    ),
                                    padding:
                                        const EdgeInsets
                                            .all(
                                                12),
                                    decoration:
                                        BoxDecoration(
                                      color: Colors
                                          .white,
                                      borderRadius:
                                          BorderRadius.circular(
                                              22),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors
                                              .black
                                              .withOpacity(
                                                  0.04),
                                          blurRadius:
                                              10,
                                          offset:
                                              const Offset(
                                                  0,
                                                  5),
                                        ),
                                      ],
                                    ),
                                    child: Row(
                                      children: [

                                        /// IMAGE
                                        ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(
                                                  16),
                                          child: cart
                                                  .product
                                                  .image
                                                  .isNotEmpty
                                              ? Image.file(
                                                  File(
                                                    cart.product.image,
                                                  ),
                                                  width:
                                                      75,
                                                  height:
                                                      75,
                                                  fit: BoxFit
                                                      .cover,
                                                )
                                              : Container(
                                                  width:
                                                      75,
                                                  height:
                                                      75,
                                                  color: Colors
                                                      .orange
                                                      .shade50,
                                                  child:
                                                      const Icon(
                                                    Icons
                                                        .inventory_2,
                                                    color:
                                                        Color(0xffff7b00),
                                                  ),
                                                ),
                                        ),

                                        const SizedBox(
                                            width:
                                                15),

                                        /// DETAIL
                                        Expanded(
                                          child:
                                              Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment
                                                    .start,
                                            children: [

                                              Text(
                                                cart.product
                                                    .name,
                                                maxLines:
                                                    1,
                                                overflow:
                                                    TextOverflow.ellipsis,
                                                style:
                                                    const TextStyle(
                                                  fontWeight:
                                                      FontWeight.bold,
                                                  fontSize:
                                                      16,
                                                ),
                                              ),

                                              const SizedBox(
                                                  height:
                                                      6),

                                              Text(
                                                currency
                                                    .format(
                                                  cart.product
                                                      .price,
                                                ),
                                                style:
                                                    const TextStyle(
                                                  color:
                                                      Color(0xffff7b00),
                                                  fontWeight:
                                                      FontWeight.bold,
                                                ),
                                              ),

                                              const SizedBox(
                                                  height:
                                                      12),

                                              Row(
                                                children: [

                                                  /// MINUS
                                                  GestureDetector(
                                                    onTap:
                                                        () {
                                                      if (cart.qty >
                                                          1) {
                                                        setState(
                                                            () {
                                                          cart.qty--;
                                                        });

                                                        cartProvider
                                                            .notifyListeners();
                                                      }
                                                    },
                                                    child:
                                                        Container(
                                                      padding:
                                                          const EdgeInsets.all(
                                                              7),
                                                      decoration:
                                                          BoxDecoration(
                                                        color: Colors
                                                            .grey
                                                            .shade200,
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                                10),
                                                      ),
                                                      child:
                                                          const Icon(
                                                        Icons
                                                            .remove,
                                                        size:
                                                            18,
                                                      ),
                                                    ),
                                                  ),

                                                  Padding(
                                                    padding:
                                                        const EdgeInsets.symmetric(
                                                      horizontal:
                                                          15,
                                                    ),
                                                    child:
                                                        Text(
                                                      cart.qty
                                                          .toString(),
                                                      style:
                                                          const TextStyle(
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontSize:
                                                            16,
                                                      ),
                                                    ),
                                                  ),

                                                  /// PLUS
                                                  GestureDetector(
                                                    onTap:
                                                        () {
                                                      setState(
                                                          () {
                                                        cart.qty++;
                                                      });

                                                      cartProvider
                                                          .notifyListeners();
                                                    },
                                                    child:
                                                        Container(
                                                      padding:
                                                          const EdgeInsets.all(
                                                              7),
                                                      decoration:
                                                          BoxDecoration(
                                                        gradient:
                                                            const LinearGradient(
                                                          colors: [
                                                            Color(
                                                                0xffff9f43),
                                                            Color(
                                                                0xffff7b00),
                                                          ],
                                                        ),
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                                10),
                                                      ),
                                                      child:
                                                          const Icon(
                                                        Icons
                                                            .add,
                                                        size:
                                                            18,
                                                        color:
                                                            Colors.white,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),

                                        /// DELETE
                                        IconButton(
                                          onPressed:
                                              () {
                                            cartProvider
                                                .removeCart(
                                                    index);
                                          },
                                          icon:
                                              const Icon(
                                            Icons
                                                .delete_outline,
                                            color:
                                                Colors.red,
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                  ),

                  /// TOTAL
                  Container(
                    padding:
                        const EdgeInsets.all(
                            20),
                    decoration:
                        const BoxDecoration(
                      color: Colors.white,
                      borderRadius:
                          BorderRadius.vertical(
                        top: Radius.circular(
                            25),
                      ),
                    ),
                    child: Column(
                      children: [

                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment
                                  .spaceBetween,
                          children: [

                            const Text(
                              'Total',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight:
                                    FontWeight
                                        .bold,
                              ),
                            ),

                            Text(
                              currency.format(
                                cartProvider
                                    .total,
                              ),
                              style:
                                  const TextStyle(
                                fontSize: 24,
                                fontWeight:
                                    FontWeight
                                        .bold,
                                color: Color(
                                    0xffff7b00),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(
                            height: 20),

                        SizedBox(
                          width:
                              double.infinity,
                          height: 58,
                          child:
                              ElevatedButton(
                            style:
                                ElevatedButton.styleFrom(
                              elevation: 0,
                              backgroundColor:
                                  const Color(
                                      0xffff7b00),
                              shape:
                                  RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.circular(
                                        18),
                              ),
                            ),
                            onPressed:
                                () async {
                              final order =
                                  OrderModel(
                                date: DateTime
                                    .now()
                                    .toString(),
                                total:
                                    cartProvider
                                        .total,
                              );

                              final orderId =
                                  await DatabaseHelper
                                      .instance
                                      .createOrder(
                                          order);

                              for (var cart in cartProvider.carts) {
                                await DatabaseHelper.instance.createOrderItem(
                                  OrderItem(
                                    orderId: orderId,
                                    productName: cart.product.name,
                                    qty: cart.qty,
                                    price: cart.product.price,
                                  ),
                                );

                                await DatabaseHelper.instance.reduceStock(
                                  cart.product.id!,
                                  cart.qty,
                                );
                              }

                              cartProvider
                                  .clearCart();

                              if (!mounted) {
                                return;
                              }

                              Navigator.pop(
                                  context);

                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      const PaymentSuccessPage(),
                                ),
                              );
                            },
                            child:
                                const Text(
                              'Checkout',
                              style:
                                  TextStyle(
                                color:
                                    Colors.white,
                                fontWeight:
                                    FontWeight
                                        .bold,
                                fontSize: 17,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    final productProvider =
        context.watch<ProductProvider>();

    final cartProvider =
        context.watch<CartProvider>();

    return Column(
      children: [

        /// BODY
        Expanded(
          child: Padding(
            padding:
                const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 10,
            ),
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [

                /// HEADER
                Container(
  width: double.infinity,
  padding: const EdgeInsets.all(22),
  decoration: BoxDecoration(
    gradient: const LinearGradient(
      colors: [Color(0xffff9f43), Color(0xffff7b00)],
    ),
    borderRadius: BorderRadius.circular(28),
  ),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [

      const Text(
        'Inventory Snapshot',
        style: TextStyle(
          color: Colors.white70,
          fontSize: 15,
        ),
      ),

      const SizedBox(height: 15),

      Text(
        '${productProvider.products.length} Produk Aktif',
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 24,
        ),
      ),

      const SizedBox(height: 10),

      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: const [

          Text(
            '• Stok Aman',
            style: TextStyle(color: Colors.white70),
          ),
        ],
      ),
    ],
  ),
),

                const SizedBox(height: 25),

                const Text(
                  'Daftar Produk',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight:
                        FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 15),

                /// GRID
                Expanded(
                  child:
                      productProvider
                              .products
                              .isEmpty
                          ? const Center(
                              child: Text(
                                'Belum ada produk',
                              ),
                            )
                          : GridView.builder(
                              padding:
                                  const EdgeInsets.only(
                                bottom: 10,
                              ),
                              itemCount:
                                  productProvider
                                      .products
                                      .length,
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount:
                                    2,
                                crossAxisSpacing:
                                    16,
                                mainAxisSpacing:
                                    16,
                                childAspectRatio:
                                    0.68,
                              ),
                              itemBuilder:
                                  (context,
                                      index) {
                                final product =
                                    productProvider
                                            .products[
                                        index];

                                return Container(
                                  decoration:
                                      BoxDecoration(
                                    color:
                                        Colors
                                            .white,
                                    borderRadius:
                                        BorderRadius.circular(
                                            24),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment
                                            .start,
                                    children: [

                                      /// IMAGE
                                      Expanded(
                                        child:
                                            ClipRRect(
                                          borderRadius:
                                              const BorderRadius.vertical(
                                            top: Radius.circular(
                                                24),
                                          ),
                                          child: product
                                                  .image
                                                  .isNotEmpty
                                              ? Image.file(
                                                  File(
                                                    product.image,
                                                  ),
                                                  width:
                                                      double.infinity,
                                                  fit: BoxFit.cover,
                                                )
                                              : Container(
                                                  color: Colors.orange.shade50,
                                                  child: const Center(
                                                    child: Icon(
                                                      Icons.inventory_2_outlined,
                                                      size: 55,
                                                      color: Colors.orange,
                                                    ),
                                                  ),
                                                ),
                                        ),
                                      ),

                                      Padding(
                                        padding:
                                            const EdgeInsets.all(
                                                14),
                                        child:
                                            Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [

                                            Text(
                                              product
                                                  .name,
                                              maxLines:
                                                  1,
                                              overflow:
                                                  TextOverflow.ellipsis,
                                              style:
                                                  const TextStyle(
                                                fontWeight:
                                                    FontWeight.bold,
                                                fontSize:
                                                    16,
                                              ),
                                            ),

                                            const SizedBox(
                                                height:
                                                    8),

                                            Text(
                                              currency
                                                  .format(
                                                product
                                                    .price,
                                              ),
                                              style:
                                                  const TextStyle(
                                                color:
                                                    Color(0xffff7b00),
                                                fontWeight:
                                                    FontWeight.bold,
                                                fontSize:
                                                    16,
                                              ),
                                            ),

                                            const SizedBox(
                                                height:
                                                    14),

                                            SizedBox(
                                              width:
                                                  double.infinity,
                                              height:
                                                  45,
                                              child:
                                                  ElevatedButton(
                                                style:
                                                    ElevatedButton.styleFrom(
                                                  elevation:
                                                      0,
                                                  backgroundColor:
                                                      const Color(0xffff7b00),
                                                  shape:
                                                      RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(14),
                                                  ),
                                                ),
                                                onPressed:
                                                    () {
                                                  context
                                                      .read<CartProvider>()
                                                      .addToCart(product);
                                                },
                                                child:
                                                    const Text(
                                                  'Tambah',
                                                  style:
                                                      TextStyle(
                                                    color:
                                                        Colors.white,
                                                    fontWeight:
                                                        FontWeight.bold,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                ),
              ],
            ),
          ),
        ),

        /// MINI CART
        if (cartProvider.carts.isNotEmpty)
          GestureDetector(
            onTap: () {
              _showCartBottomSheet(
                  context);
            },
            child: Container(
              margin:
                  const EdgeInsets.fromLTRB(
                16,
                0,
                16,
                10,
              ),
              padding:
                  const EdgeInsets.symmetric(
                horizontal: 18,
                vertical: 14,
              ),
              decoration: BoxDecoration(
                gradient:
                    const LinearGradient(
                  colors: [
                    Color(0xffff9f43),
                    Color(0xffff7b00),
                  ],
                ),
                borderRadius:
                    BorderRadius.circular(
                        20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.orange
                        .withOpacity(0.25),
                    blurRadius: 12,
                    offset:
                        const Offset(0, 5),
                  ),
                ],
              ),
              child: Row(
                children: [

                  Container(
                    padding:
                        const EdgeInsets.all(
                            10),
                    decoration:
                        BoxDecoration(
                      color: Colors.white
                          .withOpacity(0.2),
                      borderRadius:
                          BorderRadius.circular(
                              12),
                    ),
                    child: const Icon(
                      Icons.shopping_cart,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(width: 14),

                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment
                              .start,
                      children: [

                        Text(
                          '${cartProvider.carts.fold(0, (sum, item) => sum + item.qty)} Item',
                          style:
                              const TextStyle(
                            color:
                                Colors.white,
                            fontWeight:
                                FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),

                        const SizedBox(
                            height: 3),

                        const Text(
                          'Tap untuk lihat keranjang',
                          style: TextStyle(
                            color:
                                Colors.white70,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),

                  Column(
                    crossAxisAlignment:
                        CrossAxisAlignment
                            .end,
                    children: [

                      Text(
                        currency.format(
                          cartProvider.total,
                        ),
                        style:
                            const TextStyle(
                          color:
                              Colors.white,
                          fontWeight:
                              FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),

                      const Icon(
                        Icons
                            .keyboard_arrow_up,
                        color:
                            Colors.white,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}