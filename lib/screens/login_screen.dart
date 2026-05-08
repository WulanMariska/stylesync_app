import 'package:flutter/material.dart';

// StatefulWidget digunakan karena halaman login memiliki state
// seperti loading, error message, dan show/hide password
class LoginScreen extends StatefulWidget {
  // Constructor
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

// State class untuk mengelola perubahan data pada LoginScreen
class _LoginScreenState extends State<LoginScreen> {
  // GlobalKey digunakan untuk mengontrol dan validasi Form
  final _formKey = GlobalKey<FormState>();

  // Controller untuk mengambil input email dari user
  final TextEditingController emailController = TextEditingController();

  // Controller untuk mengambil input password dari user
  final TextEditingController passwordController = TextEditingController();

  // State loading saat proses login berjalan
  bool isLoading = false;

  // State untuk show/hide password
  bool isPasswordVisible = false;

  // Menyimpan pesan error login
  String errorMessage = '';

  // Function login user
  Future<void> loginUser() async {
    // Mengecek apakah form valid
    if (_formKey.currentState!.validate()) {
      // Mengubah state loading menjadi true
      setState(() {
        isLoading = true;
        errorMessage = '';
      });

      // Simulasi loading selama 2 detik
      await Future.delayed(
        const Duration(seconds: 2),
      );

      // Mengambil input email dan password
      String email = emailController.text.trim();
      String password = passwordController.text.trim();

      // Validasi login hardcoded
      if (email == 'admin@test.com' && password == 'Admin123') {
        // Mengubah loading menjadi false
        setState(() {
          isLoading = false;
        });

        // Menampilkan snackbar login berhasil
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Login berhasil!',
            ),
          ),
        );

        // Navigasi ke halaman dashboard
        Navigator.pushNamed(
          context,
          '/dashboard',
        );
      } else {
        // Jika login gagal
        setState(() {
          isLoading = false;

          // Menyimpan pesan error
          errorMessage = 'Email atau password salah';
        });

        // Menampilkan snackbar error
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(errorMessage),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  // Dispose digunakan untuk membersihkan controller
  // agar tidak terjadi memory leak
  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Scaffold sebagai struktur dasar halaman
    return Scaffold(
      // Warna background halaman
      backgroundColor: const Color(0xFFF8F5F2),

      body: SafeArea(
        // Center untuk menempatkan widget di tengah layar
        child: Center(
          // Container untuk mengatur ukuran dan padding
          child: Container(
            width: 390,
            height: double.infinity,

            padding: const EdgeInsets.symmetric(
              horizontal: 24,
            ),

            // Form digunakan untuk validasi input
            child: Form(
              key: _formKey,

              // Column untuk menyusun widget vertikal
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Icon aplikasi
                  const Icon(
                    Icons.checkroom_rounded,
                    size: 90,
                    color: Color(0xFF1E1E1E),
                  ),

                  // Jarak antar widget
                  const SizedBox(height: 24),

                  // Judul halaman login
                  const Text(
                    'Welcome Back',
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1E1E1E),
                    ),
                  ),

                  const SizedBox(height: 10),

                  // Subtitle halaman login
                  const Text(
                    'Find your perfect outfit today',
                    style: TextStyle(
                      fontSize: 15,
                      color: Colors.grey,
                    ),
                  ),

                  const SizedBox(height: 40),

                  // Input email
                  TextFormField(
                    // Menghubungkan field dengan controller
                    controller: emailController,

                    // Validator email
                    validator: (value) {
                      // Validasi jika kosong
                      if (value == null || value.isEmpty) {
                        return 'Email tidak boleh kosong';
                      }

                      // Validasi format email regex
                      if (!RegExp(
                        r'^[^@]+@[^@]+\.[^@]+',
                      ).hasMatch(value)) {
                        return 'Format email tidak valid';
                      }

                      return null;
                    },

                    // Dekorasi input field
                    decoration: InputDecoration(
                      hintText: 'Email',

                      filled: true,
                      fillColor: Colors.white,

                      // Icon email
                      prefixIcon: const Icon(
                        Icons.email_outlined,
                      ),

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Input password
                  TextFormField(
                    controller: passwordController,

                    // Menyembunyikan password
                    obscureText: !isPasswordVisible,

                    // Validator password
                    validator: (value) {
                      // Validasi kosong
                      if (value == null || value.isEmpty) {
                        return 'Password tidak boleh kosong';
                      }

                      // Validasi minimal karakter
                      if (value.length < 8) {
                        return 'Minimal 8 karakter';
                      }

                      // Validasi harus huruf dan angka
                      if (!RegExp(
                        r'^(?=.*[A-Za-z])(?=.*\d).+$',
                      ).hasMatch(value)) {
                        return 'Harus mengandung huruf dan angka';
                      }

                      return null;
                    },

                    decoration: InputDecoration(
                      hintText: 'Password',

                      filled: true,
                      fillColor: Colors.white,

                      // Icon password
                      prefixIcon: const Icon(
                        Icons.lock_outline,
                      ),

                      // Tombol show/hide password
                      suffixIcon: IconButton(
                        onPressed: () {
                          // Mengubah state password visible
                          setState(() {
                            isPasswordVisible = !isPasswordVisible;
                          });
                        },
                        icon: Icon(
                          isPasswordVisible
                              ? Icons.visibility
                              : Icons.visibility_off,
                        ),
                      ),

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Align untuk posisi tombol di kanan
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      // Navigasi ke forgot password
                      onPressed: () {
                        Navigator.pushNamed(
                          context,
                          '/forgot-password',
                        );
                      },

                      child: const Text(
                        'Forgot Password?',
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  // SizedBox untuk ukuran tombol login
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      // Jika loading tombol disable
                      onPressed: isLoading ? null : loginUser,

                      child: isLoading

                          // Loading indicator
                          ? const CircularProgressIndicator(
                              color: Colors.white,
                            )

                          // Text tombol login
                          : const Text(
                              'Login',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
