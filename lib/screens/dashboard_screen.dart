import 'package:flutter/material.dart';

// Import halaman login untuk navigasi logout
import 'login_screen.dart';

// StatelessWidget digunakan karena dashboard
// tidak memiliki perubahan state utama
class DashboardScreen extends StatelessWidget {
  // Constructor
  DashboardScreen({super.key});

  // List data dummy outfit
  // Menggunakan List<Map<String, String>>
  final List<Map<String, String>> outfitList = [
    {
      'title': 'Casual Outfit',
      'subtitle': 'Perfect for daily campus look',
      'image': 'assets/images/outfit1.jpg',
    },
    {
      'title': 'Korean Style',
      'subtitle': 'Simple and trendy fashion',
      'image': 'assets/images/outfit2.jpg',
    },
    {
      'title': 'Streetwear Look',
      'subtitle': 'Modern urban outfit inspiration',
      'image': 'assets/images/outfit3.jpg',
    },
    {
      'title': 'Vintage Fashion',
      'subtitle': 'Classic aesthetic style',
      'image': 'assets/images/outfit4.jpg',
    },
    {
      'title': 'Summer Outfit',
      'subtitle': 'Fresh and colorful outfit ideas',
      'image': 'assets/images/outfit5.jpg',
    },
    {
      'title': 'Minimalist Style',
      'subtitle': 'Clean and elegant appearance',
      'image': 'assets/images/outfit6.jpg',
    },
    {
      'title': 'Office Wear',
      'subtitle': 'Professional and stylish look',
      'image': 'assets/images/outfit7.jpg',
    },
    {
      'title': 'Denim Look',
      'subtitle': 'Classic denim outfit inspiration',
      'image': 'assets/images/outfit8.jpg',
    },
    {
      'title': 'Monochrome Style',
      'subtitle': 'Black and white fashion trend',
      'image': 'assets/images/outfit9.jpg',
    },
    {
      'title': 'Hijab Casual',
      'subtitle': 'Comfortable hijab daily outfit',
      'image': 'assets/images/outfit10.jpg',
    },
  ];

  @override
  Widget build(BuildContext context) {
    // Scaffold sebagai struktur dasar halaman
    return Scaffold(
      // Background halaman
      backgroundColor: const Color(0xFFF8F5F2),

      // AppBar bagian atas aplikasi
      appBar: AppBar(
        // Warna AppBar
        backgroundColor: const Color(0xFFF8F5F2),

        // Menghilangkan shadow AppBar
        elevation: 0,

        // Judul di tengah
        centerTitle: true,

        // Judul aplikasi
        title: const Text(
          'StyleSync',
          style: TextStyle(
            color: Color(0xFF1E1E1E),
            fontWeight: FontWeight.bold,
          ),
        ),

        // Action button di AppBar
        actions: [
          // Tombol logout
          IconButton(
            onPressed: () {
              // Navigasi logout
              // pushAndRemoveUntil digunakan
              // agar user tidak bisa kembali
              // ke dashboard setelah logout
              Navigator.pushAndRemoveUntil(
                context,

                MaterialPageRoute(
                  builder: (context) => const LoginScreen(),
                ),

                // Menghapus semua route sebelumnya
                (route) => false,
              );
            },
            icon: const Icon(
              Icons.logout,
              color: Color(0xFF1E1E1E),
            ),
          ),
        ],
      ),

      body: SafeArea(
        // Center untuk menempatkan widget di tengah
        child: Center(
          // Container untuk mengatur ukuran dan padding
          child: Container(
            width: 390,

            padding: const EdgeInsets.symmetric(
              horizontal: 20,
            ),

            // Column untuk menyusun widget vertikal
            child: Column(
              children: [
                // Card welcome user
                Card(
                  // Shadow card
                  elevation: 5,

                  // Rounded corner card
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),

                  child: Padding(
                    // Padding isi card
                    padding: const EdgeInsets.all(20),

                    // Row untuk susunan horizontal
                    child: Row(
                      children: [
                        // Container icon profile
                        Container(
                          width: 60,
                          height: 60,
                          decoration: BoxDecoration(
                            color: const Color(0xFF1E1E1E),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: const Icon(
                            Icons.person,
                            color: Colors.white,
                            size: 32,
                          ),
                        ),

                        const SizedBox(width: 16),

                        // Expanded agar text fleksibel
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Text welcome user
                              Text(
                                'Welcome, admin@test.com✨',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              SizedBox(height: 6),

                              // Subtitle welcome
                              Text(
                                'Discover your perfect outfit today',
                                style: TextStyle(
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // Expanded agar ListView
                // mengisi sisa ruang layar
                Expanded(
                  // ListView.builder untuk
                  // menampilkan list outfit
                  child: ListView.builder(
                    // Jumlah item list
                    itemCount: outfitList.length,

                    // Builder item list
                    itemBuilder: (context, index) {
                      // Card setiap outfit
                      return Card(
                        // Shadow card
                        elevation: 4,

                        // Margin bawah card
                        margin: const EdgeInsets.only(
                          bottom: 16,
                        ),

                        // Rounded corner card
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),

                        child: Padding(
                          padding: const EdgeInsets.all(18),

                          // Row isi card
                          child: Row(
                            children: [
                              // Container gambar outfit
                              Container(
                                width: 55,
                                height: 55,

                                decoration: BoxDecoration(
                                  color: const Color(0xFF1E1E1E),
                                  borderRadius: BorderRadius.circular(14),
                                ),

                                // ClipRRect agar gambar rounded
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(14),

                                  // Menampilkan gambar asset
                                  child: Image.asset(
                                    // Mengambil image dari list
                                    outfitList[index]['image']!,

                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),

                              const SizedBox(width: 16),

                              // Expanded agar text fleksibel
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    // Title outfit
                                    Text(
                                      outfitList[index]['title']!,
                                      style: const TextStyle(
                                        fontSize: 17,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),

                                    const SizedBox(height: 5),

                                    // Subtitle outfit
                                    Text(
                                      outfitList[index]['subtitle']!,
                                      style: const TextStyle(
                                        color: Colors.grey,
                                      ),
                                    ),
                                  ],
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
          ),
        ),
      ),

      // Bottom Navigation Bar
      bottomNavigationBar: BottomNavigationBar(
        // Item aktif pertama
        currentIndex: 0,

        // Warna item aktif
        selectedItemColor: const Color(0xFF1E1E1E),

        // List item navigation
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favorite',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
