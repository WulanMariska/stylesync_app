import 'package:flutter/material.dart';

// StatefulWidget digunakan karena halaman forgot password
// memiliki state loading yang dapat berubah
class ForgotPasswordScreen extends StatefulWidget {
  // Constructor
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

// State class untuk mengatur perubahan state
class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  // GlobalKey digunakan untuk validasi form
  final _formKey = GlobalKey<FormState>();

  // Controller untuk mengambil input email
  final TextEditingController emailController = TextEditingController();

  // State loading saat proses reset password berjalan
  bool isLoading = false;

  // Function reset password
  Future<void> resetPassword() async {
    // Mengecek apakah form valid
    if (_formKey.currentState!.validate()) {
      // Mengubah state loading menjadi true
      setState(() {
        isLoading = true;
      });

      // Simulasi loading selama 2 detik
      await Future.delayed(
        const Duration(seconds: 2),
      );

      // Mengubah loading menjadi false
      setState(() {
        isLoading = false;
      });

      // Menampilkan snackbar berhasil reset password
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Link reset telah dikirim ke email Anda',
          ),
        ),
      );
    }
  }

  // Dispose digunakan untuk membersihkan controller
  // agar tidak terjadi memory leak
  @override
  void dispose() {
    emailController.dispose();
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

            padding: const EdgeInsets.symmetric(
              horizontal: 24,
            ),

            // Column digunakan untuk menyusun widget vertikal
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Icon halaman forgot password
                const Icon(
                  Icons.lock_reset_rounded,
                  size: 90,
                  color: Color(0xFF1E1E1E),
                ),

                // Jarak antar widget
                const SizedBox(height: 24),

                // Judul halaman
                const Text(
                  'Forgot Password',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1E1E1E),
                  ),
                ),

                const SizedBox(height: 10),

                // Subtitle halaman
                const Text(
                  'Enter your email to reset password',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.grey,
                  ),
                ),

                const SizedBox(height: 40),

                // Form untuk validasi input email
                Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      // Input email
                      TextFormField(
                        // Menghubungkan input dengan controller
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

                        // Dekorasi TextFormField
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

                      const SizedBox(height: 30),

                      // SizedBox untuk ukuran tombol
                      SizedBox(
                        width: double.infinity,
                        height: 55,
                        child: ElevatedButton(
                          // Tombol disable saat loading
                          onPressed: isLoading ? null : resetPassword,

                          child: isLoading

                              // Loading indicator
                              ? const CircularProgressIndicator(
                                  color: Colors.white,
                                )

                              // Text tombol reset password
                              : const Text(
                                  'Kirim Link Reset',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      // Tombol kembali ke login
                      TextButton(
                        // Navigasi kembali ke halaman sebelumnya
                        onPressed: () {
                          Navigator.pop(context);
                        },

                        child: const Text(
                          'Kembali ke Login',
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
