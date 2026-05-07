# StyleSync App

## Deskripsi Aplikasi
StyleSync App adalah aplikasi Flutter sederhana bertema fashion outfit recommendation. 
Aplikasi ini dibuat untuk memenuhi tugas UTS Mobile Programming dengan menerapkan login validation, navigation, state management, dan dashboard outfit modern.

---

## Fitur Aplikasi
- Login Screen
  - Validasi email dan password
  - Show / hide password
  - Loading indicator
  - Snackbar success dan error

- Forgot Password Screen
  - Validasi format email
  - Loading state
  - Snackbar reset password
  - Navigasi kembali ke login

- Dashboard Screen
  - Menampilkan data user login
  - ListView.builder dengan 10 dummy outfit
  - Card styling modern
  - Bottom Navigation Bar
  - Logout menggunakan Navigator.pushAndRemoveUntil

---


## Cara run 
flutter pub get	-> ambil/install dependency
flutter run	-> menjalankan aplikasi


## Screenshot Aplikasi

### Login Screen
![Login Screen](assets/screenshots/login.png)

### Forgot Password Screen
![Forgot Password Screen](assets/screenshots/forgot.png)

### Dashboard Screen
![Dashboard Screen](assets/screenshots/dashboard.png)

## Struktur Folder
```text
lib/
 ┣ screens/
 ┣ widgets/
 ┣ models/
 ┗ utils/