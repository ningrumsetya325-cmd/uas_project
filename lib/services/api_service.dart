import 'dart:convert';
import '../models/product_item.dart';

class ApiService {
  // Simulasi respons JSON REST API lokal dengan 20 data produk UMKM riil dan gambar asli
  static const String _mockJsonResponse = '''
  [
    {
      "id": "P001",
      "name": "Kopi Arabika Gayo 250g",
      "category": "Minuman",
      "price": 25000,
      "stock": 24,
      "sold": 86,
      "trend": "up",
      "rating": 4.9,
      "image": "https://down-id.img.susercontent.com/file/id-11134207-23030-irsgshntv6nv11",
      "description": "Kopi Arabika murni dari dataran tinggi Gayo, Aceh. Diproses dengan teliti untuk menghasilkan cita rasa buah dan keasaman yang seimbang."
    },
    {
      "id": "P002",
      "name": "Keripik Pisang Coklat Lumer",
      "category": "Makanan",
      "price": 18000,
      "stock": 15,
      "sold": 142,
      "trend": "up",
      "rating": 4.8,
      "image": "https://down-id.img.susercontent.com/file/id-11134207-7r98s-lmg3ciunxzwn37",
      "description": "Camilan keripik pisang kepok renyah yang dibalut dengan lelehan coklat premium yang manis gurih melimpah."
    },
    {
      "id": "P003",
      "name": "Kain Batik Tulis Pekalongan",
      "category": "Pakaian",
      "price": 100000,
      "stock": 8,
      "sold": 34,
      "trend": "up",
      "rating": 5.0,
      "image": "https://down-id.img.susercontent.com/file/id-11134207-7ras9-m1anmfn02kytc6",
      "description": "Kain batik katun premium hasil kerajinan tangan pengrajin lokal Pekalongan. Motif otentik dan warna tahan lama."
    },
    {
      "id": "P004",
      "name": "Sambal Bawang Botol Suroboyo",
      "category": "Makanan",
      "price": 25000,
      "stock": 40,
      "sold": 210,
      "trend": "up",
      "rating": 4.7,
      "image": "https://tse2.mm.bing.net/th/id/OIP.4n-aHj-PZml89LXYFebA6wHaHa?pid=Api&P=0&h=180",
      "description": "Sambal bawang super pedas buatan rumahan dengan minyak kelapa asli. Dikemas higienis, siap saji dan tahan lama."
    },
    {
      "id": "P005",
      "name": "Madu Murni Hutan Riau 500ml",
      "category": "Minuman",
      "price": 95000,
      "stock": 12,
      "sold": 64,
      "trend": "down",
      "rating": 4.9,
      "image": "https://down-id.img.susercontent.com/file/id-11134207-7rbkd-maigw7io5krvc6",
      "description": "Madu mentah asli 100% dari lebah hutan liar Riau tanpa campuran air atau gula. Menjaga imunitas tubuh tetap prima."
    },
    {
      "id": "P006",
      "name": "Tas Anyaman Rotan Lombok",
      "category": "Kerajinan",
      "price": 120000,
      "stock": 5,
      "sold": 41,
      "trend": "up",
      "rating": 4.6,
      "image": "https://tse3.mm.bing.net/th/id/OIP.gqYa40F0Y2Ap77_AMKFoTgHaHa?pid=Api&P=0&h=180",
      "description": "Tas etnik selempang wanita berbentuk bulat dari bahan rotan alami khas Lombok. Cocok untuk pelengkap pakaian kasual."
    },
    {
      "id": "P007",
      "name": "Teh Hijau Organik Cianjur",
      "category": "Minuman",
      "price": 40000,
      "stock": 30,
      "sold": 55,
      "trend": "down",
      "rating": 4.5,
      "image": "https://down-id.img.susercontent.com/file/id-11134207-8224z-miq0uv7fkkjn25",
      "description": "Pucuk teh hijau organik pilihan dari perkebunan Cianjur Jawa Barat. Kaya antioksidan alami untuk detoksifikasi."
    },
    {
      "id": "P008",
      "name": "Kripik Usus Ayam Crispy 1kg",
      "category": "Makanan",
      "price": 75000,
      "stock": 18,
      "sold": 118,
      "trend": "up",
      "rating": 4.7,
      "image": "https://down-id.img.susercontent.com/file/id-11134207-7ras9-m1fmr15flv3q75",
      "description": "Kripik usus ayam gurih bumbu rempah tradisional yang digoreng garing rendah minyak. Kriuk renyah tahan lama."
    },
    {
      "id": "P009",
      "name": "Sepatu Kanvas Tenun Ikat",
      "category": "Pakaian",
      "price": 150000,
      "stock": 7,
      "sold": 22,
      "trend": "up",
      "rating": 4.8,
      "image": "https://tugujatim.id/wp-content/uploads/2023/03/WhatsApp-Image-2023-03-13-at-12.26.28.jpeg",
      "description": "Sepatu sneaker kasual yang memadukan bahan kanvas awet dengan ornamen kain tenun ikat tradisional Jepara."
    },
    {
      "id": "P010",
      "name": "Dompet Kulit Sapi Asli Garut",
      "category": "Pakaian",
      "price": 135000,
      "stock": 10,
      "sold": 73,
      "trend": "up",
      "rating": 4.9,
      "image": "https://tse1.mm.bing.net/th/id/OIP._8UNQM9NiW2QF9QPHZiAAwHaHa?pid=Api&P=0&h=180",
      "description": "Dompet pria lipat dua terbuat dari kulit sapi asli kualitas premium produksi Garut. Dijamin anti mengelupas."
    },
    {
      "id": "P011",
      "name": "Gula Aren Cair Organik 1L",
      "category": "Minuman",
      "price": 38000,
      "stock": 25,
      "sold": 90,
      "trend": "up",
      "rating": 4.7,
      "image": "https://p16-oec-va.ibyteimg.com/tos-maliva-i-o3syd03w52-us/4f78fda7808941e8b55c3df5a5988e74~tplv-o3syd03w52-resize-jpeg:700:0.jpeg",
      "description": "Gula aren cair murni tanpa pengawet. Sangat pas digunakan untuk pemanis kopi susu kekinian, bumbu dapur, maupun kue."
    },
    {
      "id": "P012",
      "name": "Kripik Tempe Sagu Bulat",
      "category": "Makanan",
      "price": 15000,
      "stock": 50,
      "sold": 340,
      "trend": "up",
      "rating": 4.8,
      "image": "https://id-test-11.slatic.net/p/f7a86ab22825dd7c9048dfc3df70589c.jpg",
      "description": "Kripik tempe irisan tipis bulat berbalut tepung sagu renyah krispi. Camilan asin gurih teman makan nasi yang pas."
    },
    {
      "id": "P013",
      "name": "Blouse Tenun Wanita Modern",
      "category": "Pakaian",
      "price": 90000,
      "stock": 6,
      "sold": 19,
      "trend": "down",
      "rating": 4.6,
      "image": "https://down-id.img.susercontent.com/file/sg-11134201-22120-08eyhq64n4kv08",
      "description": "Baju atasan wanita dengan kombinasi kain tenun ikat etnik nusantara yang elegan. Desain modis untuk acara formal."
    },
    {
      "id": "P014",
      "name": "Talenan Kayu Jati Solid",
      "category": "Kerajinan",
      "price": 55000,
      "stock": 14,
      "sold": 48,
      "trend": "up",
      "rating": 4.9,
      "image": "https://tse2.mm.bing.net/th/id/OIP.hGaUkW_ovf_l2LIezucAuAHaHa?pid=Api&P=0&h=180",
      "description": "Talenan dapur estetik bermaterial kayu jati perhutani pilihan. Kuat, awet, ramah pisau, dan dilapisi minyak alami food-grade."
    },
    {
      "id": "P015",
      "name": "Sabun Kelapa Alami Serai",
      "category": "Kerajinan",
      "price": 12000,
      "stock": 60,
      "sold": 125,
      "trend": "up",
      "rating": 4.7,
      "image": "https://down-id.img.susercontent.com/file/id-11134207-7ra0g-mc5vmii7ojxe66",
      "description": "Sabun mandi batangan herbal buatan tangan berbasis minyak kelapa murni dan ekstrak minyak serai alami."
    },
    {
      "id": "P016",
      "name": "Bawang Goreng Brebes Asli",
      "category": "Makanan",
      "price": 32000,
      "stock": 35,
      "sold": 195,
      "trend": "up",
      "rating": 4.8,
      "image": "https://down-id.img.susercontent.com/file/id-11134207-7r98x-lyslqogm2p7s06",
      "description": "Bawang goreng renyah dari bawang merah varietas Brebes asli tanpa campuran tepung. Harum dan gurih alami."
    },
    {
      "id": "P017",
      "name": "Lilin Aromaterapi Kedelai",
      "category": "Kerajinan",
      "price": 40000,
      "stock": 20,
      "sold": 80,
      "trend": "up",
      "rating": 4.6,
      "image": "https://tse4.mm.bing.net/th/id/OIP.mcYXOOSqx21xiboPUCkHEQHaHa?pid=Api&P=0&h=180",
      "description": "Scented candle ramah lingkungan terbuat dari lilin kedelai (soy wax) beraroma terapi lavender yang menenangkan."
    },
    {
      "id": "P018",
      "name": "Sirup Markisa Asli Medan",
      "category": "Minuman",
      "price": 42000,
      "stock": 15,
      "sold": 52,
      "trend": "down",
      "rating": 4.7,
      "image": "https://down-id.img.susercontent.com/file/id-11134207-7ras9-m3ne0un2eacud3",
      "description": "Sirup buah markisa asli perasan pertama khas Brastagi, Medan. Manis segar alami tanpa pemanis buatan."
    },
    {
      "id": "P019",
      "name": "Piring Kayu Mahoni Estetik",
      "category": "Kerajinan",
      "price": 24000,
      "stock": 22,
      "sold": 67,
      "trend": "up",
      "rating": 4.8,
      "image": "https://tse3.mm.bing.net/th/id/OIP.fKW25M6n_Jj9tonkUgXENwHaHa?pid=Api&P=0&h=180",
      "description": "Piring makan saji estetik bermaterial kayu mahoni pilihan berdiameter 20cm dengan pengerjaan halus."
    },
    {
      "id": "P020",
      "name": "Kemeja Batik Katun Pria",
      "category": "Pakaian",
      "price": 95000,
      "stock": 11,
      "sold": 104,
      "trend": "up",
      "rating": 4.7,
      "image": "https://down-id.img.susercontent.com/file/id-11134207-7r98r-lrxqrrklg7vdbd",
      "description": "Baju kemeja batik lengan pendek pria dengan bahan katun prima yang adem menyerap keringat. Jahitan rapi berkancing dalam."
    }
  ]
  ''';
  // Fungsi Asynchronous mengambil data REST API tiruan
  Future<List<ProductItem>> fetchProducts() async {
    // Simulasi delay jaringan internet selama 1.5 detik (Syarat FutureBuilder)
    await Future.delayed(const Duration(milliseconds: 1500));

    try {
      final List<dynamic> decodedData = json.decode(_mockJsonResponse);

      return decodedData
          .map((item) => ProductItem.fromJson(item))
          .toList();
    } catch (e) {
      throw Exception("Gagal memuat data dari REST API: $e");
    }
  }

}