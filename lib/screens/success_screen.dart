import 'package:flutter/material.dart';

import '../models/product_item.dart';
import 'dashboard_screen.dart';

class SuccessScreen extends StatelessWidget {
  final ProductItem product;
  final int quantity;
  final String paymentMethod;
  final int total;

  const SuccessScreen({
    super.key,
    required this.product,
    required this.quantity,
    required this.paymentMethod,
    required this.total,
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
        title: const Text("Pembayaran Berhasil"),
        automaticallyImplyLeading: false,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,

          children: [

            const SizedBox(height: 20),

            const CircleAvatar(
              radius: 45,
              backgroundColor: Colors.green,
              child: Icon(
                Icons.check,
                color: Colors.white,
                size: 50,
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              "Pembayaran Berhasil",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              "Terima kasih telah berbelanja di UMKM Marketplace.",
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 30),

            Card(
              elevation: 3,

              child: Padding(
                padding: const EdgeInsets.all(16),

                child: Column(
                  children: [

                    ListTile(
                      leading: Image.network(
                        product.image,
                        width: 60,
                        height: 60,
                        fit: BoxFit.cover,
                      ),

                      title: Text(product.name),

                      subtitle: Text(product.category),
                    ),

                    const Divider(),

                    Row(
                      mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,
                      children: [
                        const Text("Jumlah"),
                        Text("$quantity"),
                      ],
                    ),

                    const SizedBox(height: 10),

                    Row(
                      mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,
                      children: [
                        const Text("Metode"),
                        Text(paymentMethod),
                      ],
                    ),

                    const SizedBox(height: 10),

                    Row(
                      mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "Total",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          formatRupiah(total),
                          style: const TextStyle(
                            color: Colors.blue,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              height: 50,

              child: ElevatedButton.icon(
                icon: const Icon(Icons.home),

                label: const Text(
                  "Kembali ke Dashboard",
                ),

                onPressed: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                      const DashboardScreen(),
                    ),
                        (route) => false,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}