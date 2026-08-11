import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';
import 'package:url_launcher/url_launcher.dart';

import '../services/location_service.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final MapController mapController = MapController();
  final LocationService locationService = LocationService();

  Position? currentPosition;

  bool loadingLocation = false;

  String searchText = '';

  Map<String, dynamic>? selectedProduct;

  // ============================================================
  // DATA 20 UMKM
  // ============================================================

  final List<Map<String, dynamic>> umkmLocations = [
    {
      'name': 'Kopi Arabika Gayo',
      'city': 'Aceh',
      'price': 'Rp25.000',
      'rating': 4.9,
      'lat': 4.6951,
      'lng': 96.7494,
    },
    {
      'name': 'Batik Pekalongan',
      'city': 'Pekalongan',
      'price': 'Rp100.000',
      'rating': 5.0,
      'lat': -6.8898,
      'lng': 109.6753,
    },
    {
      'name': 'Tas Rotan Lombok',
      'city': 'Lombok',
      'price': 'Rp120.000',
      'rating': 4.8,
      'lat': -8.6500,
      'lng': 116.3249,
    },
    {
      'name': 'Madu Hutan Riau',
      'city': 'Riau',
      'price': 'Rp95.000',
      'rating': 4.9,
      'lat': 0.5071,
      'lng': 101.4478,
    },
    {
      'name': 'Keripik Balado',
      'city': 'Padang',
      'price': 'Rp35.000',
      'rating': 4.8,
      'lat': -0.9471,
      'lng': 100.4172,
    },
    {
      'name': 'Songket Palembang',
      'city': 'Palembang',
      'price': 'Rp250.000',
      'rating': 4.9,
      'lat': -2.9761,
      'lng': 104.7754,
    },
    {
      'name': 'Pempek Palembang',
      'city': 'Palembang',
      'price': 'Rp45.000',
      'rating': 4.8,
      'lat': -2.9909,
      'lng': 104.7566,
    },
    {
      'name': 'Kerajinan Bambu',
      'city': 'Bandung',
      'price': 'Rp75.000',
      'rating': 4.7,
      'lat': -6.9175,
      'lng': 107.6191,
    },
    {
      'name': 'Brownies Bandung',
      'city': 'Bandung',
      'price': 'Rp55.000',
      'rating': 4.9,
      'lat': -6.9147,
      'lng': 107.6098,
    },
    {
      'name': 'Gudeg Jogja',
      'city': 'Yogyakarta',
      'price': 'Rp40.000',
      'rating': 4.9,
      'lat': -7.7956,
      'lng': 110.3695,
    },
    {
      'name': 'Bakpia Pathok',
      'city': 'Yogyakarta',
      'price': 'Rp30.000',
      'rating': 4.8,
      'lat': -7.7900,
      'lng': 110.3650,
    },
    {
      'name': 'Batik Solo',
      'city': 'Solo',
      'price': 'Rp150.000',
      'rating': 4.9,
      'lat': -7.5755,
      'lng': 110.8243,
    },
    {
      'name': 'Kerajinan Jepara',
      'city': 'Jepara',
      'price': 'Rp200.000',
      'rating': 4.7,
      'lat': -6.5924,
      'lng': 110.6710,
    },
    {
      'name': 'Lumpia Semarang',
      'city': 'Semarang',
      'price': 'Rp35.000',
      'rating': 4.8,
      'lat': -6.9667,
      'lng': 110.4167,
    },
    {
      'name': 'Bakso Malang',
      'city': 'Malang',
      'price': 'Rp40.000',
      'rating': 4.9,
      'lat': -7.9819,
      'lng': 112.6265,
    },
    {
      'name': 'Keripik Tempe Malang',
      'city': 'Malang',
      'price': 'Rp30.000',
      'rating': 4.8,
      'lat': -7.9666,
      'lng': 112.6326,
    },
    {
      'name': 'Kopi Toraja',
      'city': 'Toraja',
      'price': 'Rp85.000',
      'rating': 4.9,
      'lat': -2.9701,
      'lng': 119.8970,
    },
    {
      'name': 'Tenun Sumba',
      'city': 'Sumba',
      'price': 'Rp300.000',
      'rating': 4.9,
      'lat': -9.6548,
      'lng': 120.2642,
    },
    {
      'name': 'Abon Ikan Manado',
      'city': 'Manado',
      'price': 'Rp65.000',
      'rating': 4.8,
      'lat': 1.4748,
      'lng': 124.8421,
    },
    {
      'name': 'Kerajinan Papua',
      'city': 'Jayapura',
      'price': 'Rp175.000',
      'rating': 4.9,
      'lat': -2.5337,
      'lng': 140.7181,
    },
  ];

  @override
  void initState() {
    super.initState();
  }


  List<Map<String, dynamic>> get filteredProducts {
    if (searchText.trim().isEmpty) {
      return umkmLocations;
    }

    return umkmLocations.where((item) {
      final String name =
      item['name'].toString().toLowerCase();

      final String city =
      item['city'].toString().toLowerCase();

      return name.contains(searchText) ||
          city.contains(searchText);
    }).toList();
  }

  // ============================================================
  // MENGAMBIL LOKASI PENGGUNA
  // ============================================================

  Future<void> getCurrentLocation() async {
    setState(() {
      loadingLocation = true;
    });

    try {
      final Position position =
      await locationService.getCurrentLocation();

      if (!mounted) return;

      setState(() {
        currentPosition = position;
        loadingLocation = false;
      });

      mapController.move(
        LatLng(
          position.latitude,
          position.longitude,
        ),
        15,
      );
    } catch (e) {
      if (!mounted) return;

      setState(() {
        loadingLocation = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            e.toString().replaceFirst(
              'Exception: ',
              '',
            ),
          ),
        ),
      );
    }
  }

  // ============================================================
  // MEMBUKA GOOGLE MAPS
  // ============================================================

  Future<void> openGoogleMaps(
      double latitude,
      double longitude,
      ) async {
    final Uri url = Uri.parse(
      'https://www.google.com/maps/search/?api=1&query=$latitude,$longitude',
    );

    try {
      if (await canLaunchUrl(url)) {
        await launchUrl(
          url,
          mode: LaunchMode.externalApplication,
        );
      } else {
        if (!mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Google Maps tidak dapat dibuka.',
            ),
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Gagal membuka Google Maps.',
          ),
        ),
      );
    }
  }

  // ============================================================
  // BUILD HALAMAN
  // ============================================================

  @override
  Widget build(BuildContext context) {
    final double screenWidth =
        MediaQuery.of(context).size.width;

    final bool isTablet = screenWidth >= 700;

    return Scaffold(
        appBar: AppBar(
          title: const Text(
            'Peta UMKM',
            style: TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
          backgroundColor: const Color(0xff2563EB),
          foregroundColor: Colors.white,
          elevation: 0,
        ),

        // ========================================================
        // TOMBOL LOKASI
        // ========================================================

        floatingActionButton: FloatingActionButton(
          backgroundColor: const Color(0xff2563EB),
          foregroundColor: Colors.white,
          onPressed: loadingLocation
              ? null
              : getCurrentLocation,
          child: loadingLocation
              ? const SizedBox(
            width: 22,
            height: 22,
            child: CircularProgressIndicator(
              color: Colors.white,
              strokeWidth: 2,
            ),
          )
              : const Icon(
            Icons.my_location,
          ),
        ),

        // ========================================================
        // BODY
        // ========================================================

        body: Stack(
          children: [

          // ====================================================
          // PETA INDONESIA
          // ====================================================

          FlutterMap(
          mapController: mapController,

          options: const MapOptions(
            initialCenter: LatLng(
              -2.5489,
              118.0149,
            ),
            initialZoom: 4.7,
            minZoom: 3.5,
            maxZoom: 18,
          ),

          children: [

          // ==================================================
          // OPENSTREETMAP
          // ==================================================

          TileLayer(
          urlTemplate:
          'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
          userAgentPackageName:
          'com.example.uas_project',
        ),

        // ==================================================
        // MARKER UMKM
        // ==================================================

        MarkerLayer(
            markers: [
              // ==================================================
              // 20 MARKER UMKM
              // ==================================================

              ...filteredProducts.map(
                    (item) {
                  return Marker(
                    point: LatLng(
                      item['lat'] as double,
                      item['lng'] as double,
                    ),
                    width: 55,
                    height: 65,

                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedProduct = item;
                        });

                        mapController.move(
                          LatLng(
                            item['lat'] as double,
                            item['lng'] as double,
                          ),
                          7,
                        );
                      },

                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [

                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              color: Colors.red,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Colors.white,
                                width: 3,
                              ),
                              boxShadow: const [
                                BoxShadow(
                                  color: Colors.black26,
                                  blurRadius: 5,
                                  offset: Offset(0, 2),
                                ),
                              ],
                            ),
                            child: const Icon(
                              Icons.storefront,
                              color: Colors.white,
                              size: 23,
                            ),
                          ),

                          const Icon(
                            Icons.arrow_drop_down,
                            color: Colors.red,
                            size: 20,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ).toList(),

              // ==================================================
              // MARKER LOKASI PENGGUNA
              // ==================================================

              if (currentPosition != null)
                Marker(
                  point: LatLng(
                    currentPosition!.latitude,
                    currentPosition!.longitude,
                  ),
                  width: 55,
                  height: 55,

                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.blue,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white,
                        width: 3,
                      ),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 6,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.my_location,
                      color: Colors.white,
                      size: 27,
                    ),
                  ),
                ),
            ],
        ),
          ],
        ),

      // ========================================================
      // SEARCH BAR
      // ========================================================

      Positioned(
        top: 12,
        left: isTablet ? 70 : 12,
        right: isTablet ? 70 : 12,

        child: Material(
          elevation: 5,
          borderRadius: BorderRadius.circular(15),

          child: TextField(
            decoration: InputDecoration(
              filled: true,
              fillColor: Colors.white,

              hintText:
              'Cari produk atau kota...',

              prefixIcon: const Icon(
                Icons.search,
                color: Colors.grey,
              ),

              suffixIcon: searchText.isNotEmpty
                  ? IconButton(
                icon: const Icon(
                  Icons.clear,
                ),
                onPressed: () {
                  setState(() {
                    searchText = '';
                    selectedProduct = null;
                  });
                },
              )
                  : null,

              border: OutlineInputBorder(
                borderRadius:
                BorderRadius.circular(15),
                borderSide: BorderSide.none,
              ),

              contentPadding:
              const EdgeInsets.symmetric(
                vertical: 15,
              ),
            ),

            onChanged: (value) {
              setState(() {
                searchText =
                    value.toLowerCase();
                selectedProduct = null;
              });
            },
          ),
        ),
      ),

      // ========================================================
      // JUMLAH UMKM
      // ========================================================

      Positioned(
        top: 75,
        left: isTablet ? 70 : 15,

        child: Container(
          padding:
          const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 7,
          ),

          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius:
            BorderRadius.circular(20),

            boxShadow: const [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 5,
                offset: Offset(0, 2),
              ),
            ],
          ),

          child: Text(
            '${filteredProducts.length} UMKM ditemukan',

            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
            // ========================================================
            // DETAIL PRODUK UMKM
            // ========================================================

            if (selectedProduct != null)
              Positioned(
                left: isTablet ? 40 : 12,
                right: isTablet ? 40 : 12,
                bottom: 15,

                child: Material(
                  elevation: 10,
                  borderRadius:
                  BorderRadius.circular(20),

                  child: Container(
                    padding: const EdgeInsets.all(16),

                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius:
                      BorderRadius.circular(20),
                    ),

                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment:
                      CrossAxisAlignment.start,

                      children: [

                        // ==================================================
                        // NAMA PRODUK
                        // ==================================================

                        Row(
                          children: [

                            Container(
                              width: 50,
                              height: 50,

                              decoration: BoxDecoration(
                                color: Colors.blue.shade50,
                                borderRadius:
                                BorderRadius.circular(12),
                              ),

                              child: const Icon(
                                Icons.storefront,
                                color: Colors.blue,
                                size: 30,
                              ),
                            ),

                            const SizedBox(width: 12),

                            Expanded(
                              child: Column(
                                crossAxisAlignment:
                                CrossAxisAlignment.start,

                                children: [

                                  Text(
                                    selectedProduct!['name']
                                        .toString(),

                                    style: const TextStyle(
                                      fontSize: 17,
                                      fontWeight:
                                      FontWeight.bold,
                                    ),
                                  ),

                                  const SizedBox(height: 4),

                                  Row(
                                    children: [

                                      const Icon(
                                        Icons.location_on,
                                        color: Colors.red,
                                        size: 16,
                                      ),

                                      const SizedBox(width: 3),

                                      Text(
                                        selectedProduct!['city']
                                            .toString(),

                                        style:
                                        const TextStyle(
                                          color: Colors.grey,
                                          fontSize: 13,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),

                            IconButton(
                              onPressed: () {
                                setState(() {
                                  selectedProduct = null;
                                });
                              },

                              icon: const Icon(
                                Icons.close,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 12),

                        // ==================================================
                        // RATING DAN HARGA
                        // ==================================================

                        Row(
                          children: [

                            const Icon(
                              Icons.star,
                              color: Colors.amber,
                              size: 20,
                            ),

                            const SizedBox(width: 5),

                            Text(
                              selectedProduct!['rating']
                                  .toString(),

                              style: const TextStyle(
                                fontWeight:
                                FontWeight.w600,
                              ),
                            ),

                            const Spacer(),

                            Text(
                              selectedProduct!['price']
                                  .toString(),

                              style: const TextStyle(
                                color: Colors.blue,
                                fontSize: 18,
                                fontWeight:
                                FontWeight.bold,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 14),

                        // ==================================================
                        // TOMBOL GOOGLE MAPS
                        // ==================================================

                        SizedBox(
                          width: double.infinity,
                          height: 45,

                          child: ElevatedButton.icon(
                            style:
                            ElevatedButton.styleFrom(
                              backgroundColor:
                              const Color(0xff2563EB),

                              foregroundColor:
                              Colors.white,

                              shape:
                              RoundedRectangleBorder(
                                borderRadius:
                                BorderRadius.circular(
                                  12,
                                ),
                              ),
                            ),

                            onPressed: () {
                              openGoogleMaps(
                                selectedProduct!['lat']
                                as double,

                                selectedProduct!['lng']
                                as double,
                              );
                            },

                            icon: const Icon(
                              Icons.navigation,
                            ),

                            label: const Text(
                              'Buka Google Maps',
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
    );
  }
}