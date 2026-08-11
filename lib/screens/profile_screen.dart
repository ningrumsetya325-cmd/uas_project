import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  Widget menuItem({
    required IconData icon,
    required Color color,
    required String title,
  }) {
    return Card(
      elevation: 1,
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 5,
        ),
        leading: Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: color.withOpacity(0.12),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            icon,
            color: color,
          ),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 17,
          color: Colors.grey,
        ),
        onTap: () {},
      ),
    );
  }

  Widget statItem({
    required IconData icon,
    required Color color,
    required String total,
    required String title,
  }) {
    return Expanded(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: color,
            size: 27,
          ),
          const SizedBox(height: 5),
          Text(
            total,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 12,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final double screenWidth =
        MediaQuery.of(context).size.width;

    final bool isTablet = screenWidth >= 700;

    return Scaffold(
        backgroundColor: const Color(0xFFF5F7FA),

        body: SafeArea(
            child: Center(
                child: ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: isTablet ? 700 : double.infinity,
                    ),
                    child: SingleChildScrollView(
                        child: Column(
                            children: [
                          Container(
                          width: double.infinity,
                          padding: EdgeInsets.only(
                            top: isTablet ? 45 : 35,
                            bottom: isTablet ? 80 : 70,
                          ),
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Color(0xFF2563EB),
                                Color(0xFF1D4ED8),
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.only(
                              bottomLeft: Radius.circular(35),
                              bottomRight: Radius.circular(35),
                            ),
                          ),
                          child: Column(
                            children: [

                              CircleAvatar(
                                radius: isTablet ? 60 : 50,
                                backgroundColor: Colors.white,
                                child: Icon(
                                  Icons.person,
                                  color: const Color(0xFF2563EB),
                                  size: isTablet ? 70 : 60,
                                ),
                              ),

                              const SizedBox(height: 15),

                              Text(
                                "Setyaningrum",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: isTablet ? 28 : 24,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              const SizedBox(height: 5),

                              Text(
                                "@setya_market",
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: isTablet ? 17 : 15,
                                ),
                              ),

                              const SizedBox(height: 18),

                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 18,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.amber,
                                  borderRadius:
                                  BorderRadius.circular(30),
                                ),
                                child: const Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [

                                    Icon(
                                      Icons.workspace_premium,
                                      color: Colors.white,
                                      size: 20,
                                    ),

                                    SizedBox(width: 8),

                                    Text(
                                      "Member Gold",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),

                      Transform.translate(
                        offset: const Offset(0, -35),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                          ),
                          child: Card(
                            elevation: 8,
                            shape: RoundedRectangleBorder(
                              borderRadius:
                              BorderRadius.circular(20),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 20,
                              ),
                              child: Row(
                                children: [

                                  statItem(
                                    icon: Icons.inventory_2,
                                    color: Colors.blue,
                                    total: "12",
                                    title: "Pesanan",
                                  ),

                                  Container(
                                    width: 1,
                                    height: 55,
                                    color: Colors.grey.shade300,
                                  ),

                                  statItem(
                                    icon: Icons.favorite,
                                    color: Colors.red,
                                    total: "8",
                                    title: "Favorit",
                                  ),

                                  Container(
                                    width: 1,
                                    height: 55,
                                    color: Colors.grey.shade300,
                                  ),

                                  statItem(
                                    icon: Icons.shopping_cart,
                                    color: Colors.green,
                                    total: "3",
                                    title: "Keranjang",
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                              const SizedBox(height: 5),

                              menuItem(
                                icon: Icons.inventory_2,
                                color: Colors.blue,
                                title: "Pesanan Saya",
                              ),

                              menuItem(
                                icon: Icons.favorite,
                                color: Colors.red,
                                title: "Produk Favorit",
                              ),

                              menuItem(
                                icon: Icons.shopping_cart,
                                color: Colors.green,
                                title: "Keranjang Saya",
                              ),

                              menuItem(
                                icon: Icons.location_on,
                                color: Colors.orange,
                                title: "Alamat Pengiriman",
                              ),

                              menuItem(
                                icon: Icons.notifications,
                                color: Colors.deepPurple,
                                title: "Notifikasi",
                              ),

                              menuItem(
                                icon: Icons.settings,
                                color: Colors.grey,
                                title: "Pengaturan",
                              ),

                              menuItem(
                                icon: Icons.info_outline,
                                color: Colors.teal,
                                title: "Tentang Aplikasi",
                              ),

                              const SizedBox(height: 20),

                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 16),
                                child: SizedBox(
                                  width: double.infinity,
                                  height: 52,
                                  child: ElevatedButton.icon(
                                    onPressed: () {
                                      Navigator.pop(context);
                                    },
                                    icon: const Icon(Icons.logout),
                                    label: const Text("Keluar Akun"),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.red,
                                      foregroundColor: Colors.white,
                                    ),
                                  ),
                                ),
                              ),

                              const SizedBox(height: 30),
                            ],
                        ),
                    ),
                ),
            ),
        ),
    );
  }
}