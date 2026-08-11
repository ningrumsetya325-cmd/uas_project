import 'package:flutter/material.dart';

import '../models/product_item.dart';
import 'success_screen.dart';

class CheckoutScreen extends StatefulWidget {
  final ProductItem product;
  final int quantity;

  const CheckoutScreen({
    super.key,
    required this.product,
    required this.quantity,
  });

  @override
  State<CheckoutScreen> createState() =>
      _CheckoutScreenState();
}

class _CheckoutScreenState
    extends State<CheckoutScreen> {

  String paymentMethod = "QRIS";

  final voucherController =
  TextEditingController();

  bool useVoucher = false;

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

    int subtotal =
        widget.product.price * widget.quantity;

    int discount =
    useVoucher ? 10000 : 0;

    int total =
        subtotal - discount;

    return Scaffold(

      appBar: AppBar(
        title: const Text("Checkout"),
      ),

      body: SingleChildScrollView(

        padding: const EdgeInsets.all(20),

        child: Column(

          crossAxisAlignment:
          CrossAxisAlignment.start,

          children: [

            const Text(
              "Ringkasan Pesanan",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),

            const SizedBox(height: 15),

            ListTile(
              leading: Image.network(
                widget.product.image,
                width: 60,
                fit: BoxFit.cover,
              ),

              title: Text(widget.product.name),

              subtitle: Text(
                "${widget.quantity} x ${formatRupiah(widget.product.price)}",
              ),
            ),

            const Divider(),

            const SizedBox(height: 20),

            const Text(
              "Metode Pembayaran",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),

            RadioListTile(
              value: "QRIS",
              groupValue: paymentMethod,
              title: const Text("QRIS"),
              onChanged: (value) {
                setState(() {
                  paymentMethod = value!;
                });
              },
            ),

            RadioListTile(
              value: "Transfer Bank",
              groupValue: paymentMethod,
              title: const Text("Transfer Bank"),
              onChanged: (value) {
                setState(() {
                  paymentMethod = value!;
                });
              },
            ),

            RadioListTile(
              value: "COD",
              groupValue: paymentMethod,
              title: const Text("COD"),
              onChanged: (value) {
                setState(() {
                  paymentMethod = value!;
                });
              },
            ),

            const SizedBox(height: 20),

            TextField(
              controller: voucherController,
              decoration: const InputDecoration(
                labelText: "Kode Voucher",
                hintText: "HEMAT10",
              ),
            ),

            const SizedBox(height: 10),

            ElevatedButton(

              onPressed: () {

                if (voucherController.text
                    .trim()
                    .toUpperCase() ==
                    "HEMAT10") {

                  setState(() {
                    useVoucher = true;
                  });

                } else {

                  ScaffoldMessenger.of(context)
                      .showSnackBar(

                    const SnackBar(
                      content: Text(
                        "Voucher tidak valid",
                      ),
                    ),

                  );

                }

              },

              child: const Text(
                "Gunakan Voucher",
              ),

            ),

            const SizedBox(height: 25),

            Card(

              child: Padding(

                padding:
                const EdgeInsets.all(16),

                child: Column(

                  children: [

                    Row(
                      mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,
                      children: [
                        const Text("Subtotal"),
                        Text(formatRupiah(subtotal)),
                      ],
                    ),

                    const SizedBox(height: 10),

                    Row(
                      mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,
                      children: [
                        const Text("Diskon"),
                        Text(formatRupiah(discount)),
                      ],
                    ),

                    const Divider(),

                    Row(
                      mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "Total",
                          style: TextStyle(
                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),
                        Text(
                          formatRupiah(total),
                          style: const TextStyle(
                            color: Colors.blue,
                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(

              width: double.infinity,

              height: 50,

              child: ElevatedButton(

                onPressed: () {

                  Navigator.pushReplacement(

                    context,

                    MaterialPageRoute(

                      builder: (_) =>
                          SuccessScreen(
                            product: widget.product,
                            quantity: widget.quantity,
                            paymentMethod:
                            paymentMethod,
                            total: total,
                          ),
                    ),
                  );
                },
                child: const Text(
                  "Bayar Sekarang",
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}