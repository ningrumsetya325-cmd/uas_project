import 'package:flutter/material.dart';

import '../models/product_item.dart';
import '../screens/detail_screen.dart';

class ProductCard extends StatelessWidget {
  final ProductItem product;

  const ProductCard({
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

    return Card(

      elevation: 3,

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),

      child: Column(

        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [

          Expanded(

            flex: 5,

            child: ClipRRect(

              borderRadius:
              const BorderRadius.vertical(
                top: Radius.circular(18),
              ),

              child: Image.network(

                product.image,

                width: double.infinity,

                fit: BoxFit.cover,

                errorBuilder:
                    (context, error, stackTrace) {

                  return Container(

                    color: Colors.grey.shade200,

                    child: const Center(

                      child: Icon(
                        Icons.image_not_supported,
                        size: 45,
                      ),

                    ),

                  );

                },

              ),

            ),

          ),

          Expanded(

            flex: 4,

            child: Padding(

              padding:
              const EdgeInsets.all(12),

              child: Column(

                  crossAxisAlignment:
                  CrossAxisAlignment.start,

                  children: [

                    Text(

                      product.name,

                      maxLines: 2,

                      overflow:
                      TextOverflow.ellipsis,

                      style: const TextStyle(

                        fontWeight:
                        FontWeight.bold,

                        fontSize: 15,

                      ),

                    ),

                    const SizedBox(height: 5),

                    Text(

                      product.category,

                      style: const TextStyle(
                        color: Colors.grey,
                      ),

                    ),

                    const Spacer(),

                    Row(

                      children: [

                        const Icon(

                          Icons.star,

                          color: Colors.amber,

                          size: 18,

                        ),

                        const SizedBox(width: 5),

                        Text(
                          product.rating.toString(),
                        ),

                        const Spacer(),

                        Text(

                          formatRupiah(
                            product.price,
                          ),

                          style: const TextStyle(

                            color: Colors.blue,

                            fontWeight:
                            FontWeight.bold,

                          ),

                        ),

                      ],

                    ),

                    const SizedBox(height: 10),

                    SizedBox(

                      width: double.infinity,

                      child: ElevatedButton(

                        onPressed: () {

                          Navigator.push(

                            context,

                            MaterialPageRoute(

                              builder: (_) =>
                                  DetailScreen(
                                    product: product,
                                  ),
                            ),
                          );
                        },
                        child: const Text(
                          "Lihat Detail",
                        ),
                      ),
                    ),
                  ]
              ),
            ),
          ),
        ],
      ),
    );
  }
}