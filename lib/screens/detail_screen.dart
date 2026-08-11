import 'package:flutter/material.dart';

import '../models/product_item.dart';
import 'cart_screen.dart';

class DetailScreen extends StatelessWidget {
  final ProductItem product;

  const DetailScreen({
    super.key,
    required this.product,
  });

  String formatRupiah(int value) {
    String text = value.toString();

    String result = "";

    int count = 0;

    for (int i = text.length - 1; i >= 0; i--) {
      count++;

      result = text[i] + result;

      if (count % 3 == 0 && i != 0) {
        result = ".$result";
      }
    }

    return "Rp $result";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Detail Produk"),
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,

          children: [

            Image.network(
              product.image,
              width: double.infinity,
              height: 280,
              fit: BoxFit.cover,
            ),

            Padding(
              padding: const EdgeInsets.all(20),

              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: [

                  Text(
                    product.name,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Chip(
                    label: Text(product.category),
                  ),

                  const SizedBox(height: 15),

                  Text(
                    formatRupiah(product.price),
                    style: const TextStyle(
                      color: Colors.blue,
                      fontSize: 24,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 20),

                  Row(
                    children: [

                      const Icon(
                        Icons.star,
                        color: Colors.amber,
                      ),

                      const SizedBox(width: 5),

                      Text(
                        product.rating.toString(),
                      ),

                      const Spacer(),

                      Text(
                        "Stok : ${product.stock}",
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),

                  Text(
                    "Terjual : ${product.sold}",
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    "Deskripsi",
                    style: TextStyle(
                      fontWeight:
                      FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    product.description,
                    textAlign:
                    TextAlign.justify,
                  ),

                  const SizedBox(height: 30),

                  SizedBox(
                    width: double.infinity,
                    height: 50,

                    child: ElevatedButton.icon(

                      icon: const Icon(
                        Icons.shopping_cart,
                      ),

                      label: const Text(
                        "Tambah ke Keranjang",
                      ),

                      onPressed: () {

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                CartScreen(
                                  product: product,
                                ),
                          ),
                        );

                      },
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