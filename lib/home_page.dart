import 'package:flutter/material.dart';

void main() {
  runApp(const TravelApp());
}

class TravelApp extends StatelessWidget {
  const TravelApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Travel App',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blue,
      ),
      home: const HomePage(),
    );
  }
}

// --- MODEL DATA ---
class Destination {
  final String title;
  final String imagePath;
  final double rating;
  final String review;
  final String description;
  final String location;
  final String category; // Tambahkan kategori (Hotel, Pesawat, dll)

  Destination({
    required this.title,
    required this.imagePath,
    required this.rating,
    required this.review,
    required this.description,
    required this.location,
    required this.category,
  });
}

// --- HALAMAN UTAMA ---
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Destination> allDestinations = [
    Destination(
      title: "Pantai Bali",
      imagePath: "assets/2.jpg",
      rating: 4.8,
      review: "Tempat yang menenangkan, cocok untuk liburan keluarga!",
      location: "Bali, Indonesia",
      category: "Kegiatan",
      description: "Nikmati keindahan matahari terbenam di pesisir pantai Bali yang ikonik.",
    ),
    Destination(
      title: "Gunung Bromo",
      imagePath: "assets/3.jpg",
      rating: 4.7,
      review: "Sunrise terbaik seumur hidup!",
      location: "Jawa Timur, Indonesia",
      category: "Kegiatan",
      description: "Gunung Bromo adalah bagian dari Taman Nasional Bromo Tengger Semeru.",
    ),
    Destination(
      title: "Hotel Mulia",
      imagePath: "assets/4.jpg",
      rating: 4.9,
      review: "Menginap dengan fasilitas bintang 5 terbaik.",
      location: "Jakarta, Indonesia",
      category: "Hotel",
      description: "Pengalaman menginap mewah di jantung kota Jakarta.",
    ),
    Destination(
      title: "Garuda Indonesia GA-123",
      imagePath: "assets/6.jpg", 
      rating: 4.5,
      review: "Penerbangan sangat nyaman dan tepat waktu.",
      location: "International",
      category: "Pesawat",
      description: "Terbang bersama maskapai terbaik Indonesia.",
    ),
  ];

  List<Destination> displayedDestinations = [];
  String query = "";
  String selectedCategory = "Semua"; // Tracking kategori yang dipilih

  @override
  void initState() {
    super.initState();
    displayedDestinations = allDestinations;
  }

  // Fungsi Filter Gabungan
  void _applyFilter() {
    setState(() {
      displayedDestinations = allDestinations.where((dest) {
        final matchesQuery = dest.title.toLowerCase().contains(query.toLowerCase());
        final matchesCategory = selectedCategory == "Semua" || dest.category == selectedCategory;
        return matchesQuery && matchesCategory;
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        title: const Text("TravelApp", style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          if (selectedCategory != "Semua")
            IconButton(
              icon: const Icon(Icons.refresh),
              onPressed: () {
                setState(() {
                  selectedCategory = "Semua";
                  _applyFilter();
                });
              },
            )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Halo Alfi,\nMau kemana hari ini?",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, height: 1.2),
            ),
            const SizedBox(height: 20),

            // Search Bar
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4))],
              ),
              child: TextField(
                onChanged: (val) {
                  query = val;
                  _applyFilter();
                },
                decoration: const InputDecoration(
                  hintText: "Cari destinasi...",
                  prefixIcon: Icon(Icons.search, color: Colors.blue),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 15),
                ),
              ),
            ),

            const SizedBox(height: 25),

            // Horizontal Menu Filter
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildMenuIcon(Icons.grid_view_rounded, "Semua"),
                  _buildMenuIcon(Icons.hotel, "Hotel"),
                  _buildMenuIcon(Icons.flight, "Pesawat"),
                  _buildMenuIcon(Icons.hiking, "Kegiatan"),
                  _buildMenuIcon(Icons.directions_bus, "Bus"),
                  _buildMenuIcon(Icons.train, "Kereta"),
                ],
              ),
            ),

            const SizedBox(height: 30),

            Text(
              "Kategori: $selectedCategory",
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 15),

            // List Destinasi
            displayedDestinations.isEmpty
                ? const Center(
                    child: Padding(
                      padding: EdgeInsets.only(top: 50),
                      child: Text("Tidak ada data untuk kategori ini"),
                    ),
                  )
                : ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: displayedDestinations.length,
                    itemBuilder: (context, index) {
                      return _buildReviewCard(context, displayedDestinations[index]);
                    },
                  ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuIcon(IconData icon, String label) {
    bool isActive = selectedCategory == label;

    return Padding(
      padding: const EdgeInsets.only(right: 20),
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedCategory = label;
            _applyFilter();
          });
        },
        child: Column(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: isActive ? Colors.blue : Colors.blue[50],
                borderRadius: BorderRadius.circular(15),
                boxShadow: isActive ? [BoxShadow(color: Colors.blue.withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 4))] : [],
              ),
              child: Icon(icon, color: isActive ? Colors.white : Colors.blue[700], size: 26),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: TextStyle(
                fontSize: 12, 
                fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
                color: isActive ? Colors.blue[800] : Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReviewCard(BuildContext context, Destination dest) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => DetailPage(destination: dest)));
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10, offset: const Offset(0, 5))],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.only(topLeft: Radius.circular(20), bottomLeft: Radius.circular(20)),
              child: Image.asset(dest.imagePath, width: 100, height: 100, fit: BoxFit.cover),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(dest.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    Row(
                      children: [
                        const Icon(Icons.star, color: Colors.orange, size: 14),
                        Text(" ${dest.rating}", style: const TextStyle(fontSize: 12)),
                        const SizedBox(width: 10),
                        Text("• ${dest.category}", style: const TextStyle(fontSize: 12, color: Colors.blue)),
                      ],
                    ),
                    const SizedBox(height: 5),
                    Text(dest.review, style: TextStyle(fontSize: 12, color: Colors.grey[600]), maxLines: 2, overflow: TextOverflow.ellipsis),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DetailPage extends StatelessWidget {
  final Destination destination;
  const DetailPage({super.key, required this.destination});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 350,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Image.asset(destination.imagePath, fit: BoxFit.cover),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(destination.title, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      const Icon(Icons.location_on, color: Colors.red, size: 16),
                      Text(destination.location, style: const TextStyle(color: Colors.grey)),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Text(destination.description),
                  const SizedBox(height: 40),
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue[700], 
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                      ),
                      onPressed: () {
                        // Menampilkan Notifikasi Berhasil
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("Berhasil melakukan booking di ${destination.title}!"),
                            backgroundColor: Colors.green,
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      },
                      child: const Text("Booking Sekarang"),
                    ),
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}