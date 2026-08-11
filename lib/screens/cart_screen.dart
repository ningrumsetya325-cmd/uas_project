import 'package:flutter/material.dart';

import '../models/product_item.dart';
import 'checkout_screen.dart';

class CartScreen extends StatefulWidget {
  final ProductItem product;

  const CartScreen({
    super.key,
    required this.product,
  });

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {

  int quantity = 1;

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

    int total = widget.product.price * quantity;

    return Scaffold(

      appBar: AppBar(
        title: const Text("Keranjang"),
      ),

      body: Padding(

        padding: const EdgeInsets.all(20),

        child: Column(

          children: [

            Card(

              elevation: 3,

              child: Padding(

                padding: const EdgeInsets.all(16),

                child: Row(

                  children: [

                    ClipRRect(

                      borderRadius:
                      BorderRadius.circular(10),

                      child: Image.network(

                        widget.product.image,

                        width: 90,

                        height: 90,

                        fit: BoxFit.cover,

                      ),

                    ),

                    const SizedBox(width: 15),

                    Expanded(

                      child: Column(

                        crossAxisAlignment:
                        CrossAxisAlignment.start,

                        children: [

                          Text(

                            widget.product.name,

                            style: const TextStyle(

                              fontWeight:
                              FontWeight.bold,

                              fontSize: 16,

                            ),

                          ),

                          const SizedBox(height: 5),

                          Text(widget.product.category),

                          const SizedBox(height: 10),

                          Text(

                            formatRupiah(widget.product.price),

                            style: const TextStyle(

                              color: Colors.blue,

                              fontWeight:
                              FontWeight.bold,

                            ),

                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),

            const Text(

              "Jumlah Pembelian",

              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),

            ),

            const SizedBox(height: 10),

            Row(

              mainAxisAlignment:
              MainAxisAlignment.center,

              children: [

                IconButton(
                  onPressed: () {
                    if (quantity > 1) {
                      setState(() {
                        quantity--;
                      });
                    }
                  },
                  icon: const Icon(Icons.remove_circle),
                ),

                Text(
                  quantity.toString(),
                  style: const TextStyle(
                    fontSize: 22,
                  ),
                ),

                IconButton(
                  onPressed: () {
                    setState(() {
                      quantity++;
                    });
                  },
                  icon: const Icon(Icons.add_circle),
                ),
              ],
            ),

            const Spacer(),

            Row(

              mainAxisAlignment:
              MainAxisAlignment.spaceBetween,

              children: [

                const Text(

                  "Total",

                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),

                ),

                Text(

                  formatRupiah(total),

                  style: const TextStyle(

                    fontSize: 20,

                    fontWeight: FontWeight.bold,

                    color: Colors.blue,

                  ),

                ),

              ],
            ),

            const SizedBox(height: 20),

            SizedBox(

              width: double.infinity,

              height: 50,

              child: ElevatedButton(

                onPressed: () {

                  Navigator.push(

                    context,
                    MaterialPageRoute(
                      builder: (_) => CheckoutScreen(
                        product: widget.product,
                        quantity: quantity,
                      ),
                    ),
                  );
                },

                child: const Text(
                  "Lanjut Checkout",
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}