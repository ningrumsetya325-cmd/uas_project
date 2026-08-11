import 'package:flutter/material.dart';

import '../models/product_item.dart';
import '../services/api_service.dart';
import 'detail_screen.dart';
import 'map_screen.dart';
import 'profile_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final ApiService apiService = ApiService();

  final TextEditingController searchController =
  TextEditingController();

  String keyword = "";

  @override
  Widget build(BuildContext context) {
    final bool tablet =
        MediaQuery.of(context).size.width >= 700;

    return Scaffold(
        appBar: AppBar(
          elevation: 0,
          title: const Text("UMKM Insight Dashboard"),

          actions: [

            IconButton(
              tooltip: "Peta UMKM",
              icon: const Icon(Icons.location_on),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const MapScreen(),
                  ),
                );
              },
            ),

            IconButton(
              tooltip: "Profil",
              icon: const Icon(Icons.person),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ProfileScreen(),
                  ),
                );
              },
            ),

          ],
        ),

        body: FutureBuilder<List<ProductItem>>(
            future: apiService.fetchProducts(),

            builder: (context, snapshot) {

              if (snapshot.connectionState ==
                  ConnectionState.waiting) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              }

              if (snapshot.hasError) {
                return Center(
                  child: Text(snapshot.error.toString()),
                );
              }

              final products = snapshot.data ?? [];

              final filteredProducts = products.where((item) {
                return item.name
                    .toLowerCase()
                    .contains(keyword.toLowerCase());
              }).toList();

              return Padding(
                padding: const EdgeInsets.all(16),

                child: Column(
                  children: [

                  TextField(
                  controller: searchController,
                  decoration: InputDecoration(
                    hintText: "Cari produk UMKM...",
                    prefixIcon:
                    const Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius:
                      BorderRadius.circular(15),
                    ),
                  ),

                  onChanged: (value) {
                    setState(() {
                      keyword = value;
                    });
                  },
                ),

                const SizedBox(height: 20),

                Row(
                  children: [

                    Expanded(
                      child: Card(
                        elevation: 3,
                        child: Padding(
                          padding:
                          const EdgeInsets.all(16),
                          child: Column(
                            children: [

                              const Icon(
                                Icons.inventory,
                                size: 40,
                                color: Colors.blue,
                              ),

                              const SizedBox(height: 10),

                              Text(
                                "${products.length}",
                                style: const TextStyle(
                                  fontSize: 22,
                                  fontWeight:
                                  FontWeight.bold,
                                ),
                              ),

                              const Text(
                                "Total Produk",
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(width: 12),

                    Expanded(
                      child: Card(
                        elevation: 3,
                        child: const Padding(
                          padding:
                          EdgeInsets.all(16),
                          child: Column(
                            children: [

                              Icon(
                                Icons.star,
                                size: 40,
                                color: Colors.amber,
                              ),

                              SizedBox(height: 10),

                              Text(
                                "4.8",
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight:
                                  FontWeight.bold,
                                ),
                              ),

                              Text(
                                "Rating",
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                  ],
                ),

                const SizedBox(height: 20),
                  Expanded(
                      child: GridView.builder(
                          itemCount: filteredProducts.length,

                          gridDelegate:
                          SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: tablet ? 2 : 1,
                            crossAxisSpacing: 16,
                            mainAxisSpacing: 16,
                            childAspectRatio: tablet ? 1.45 : 1.25,
                          ),

                          itemBuilder: (context, index) {

                            final product =
                            filteredProducts[index];

                            return Card(
                              elevation: 4,
                              shape: RoundedRectangleBorder(
                                borderRadius:
                                BorderRadius.circular(18),
                              ),

                              child: Padding(
                                padding:
                                const EdgeInsets.all(14),

                                child: Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,

                                    children: [

                                Expanded(
                                child: ClipRRect(
                                borderRadius:
                                BorderRadius.circular(
                                    14),

                                child: Image.network(
                                  product.image,
                                  width: double.infinity,
                                  fit: BoxFit.cover,

                                  errorBuilder:
                                      (context,
                                      error,
                                      stackTrace) {
                                    return Container(
                                      color:
                                      Colors.grey.shade200,
                                      child: const Center(
                                        child: Icon(
                                          Icons.image_not_supported,
                                          size: 60,
                                          color: Colors.grey,
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ),

                            const SizedBox(height: 12),

                            Text(
                            product.name,
                            maxLines: 2,
                            overflow:
                            TextOverflow.ellipsis,
                            style: const TextStyle(
                            fontSize: 17,
                            fontWeight:
                            FontWeight.bold,
                            ),
                            ),

                            const SizedBox(height: 6),

                            Row(
                            children: [

                            const Icon(
                            Icons.star,
                            color: Colors.amber,
                            size: 18,
                            ),

                            const SizedBox(width: 4),

                            Text(
                            product.rating
                                .toString(),
                            ),

                            const Spacer(),

                            Text(
                            "Rp ${product.price.toStringAsFixed(0)}",
                            style: const TextStyle(
                            color: Colors.blue,
                            fontWeight:
                            FontWeight.bold,
                            fontSize: 16,
                            ),
                            ),
                            ],
                            ),

                            const SizedBox(height: 10),
                                      SizedBox(
                                        width: double.infinity,
                                        child: ElevatedButton.icon(
                                          icon: const Icon(Icons.visibility),
                                          label: const Text("Lihat Detail"),
                                          onPressed: () {
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (_) => DetailScreen(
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
                            );
                          },
                      ),
                  ),
                  ],
                ),
              );
            },
        ),
    );
  }
}