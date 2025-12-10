import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';

// 🚀 PERBAIKAN PENTING 1: Uncomment untuk mengimpor opsi konfigurasi Firebase
// Ini sangat penting, terutama saat menjalankan di Web/Desktop.
import 'firebase_options.dart'; 

import 'provider/cart_provider.dart';
import 'pages/login.dart';
import 'pages/home.dart';
import 'pages/cart.dart';
import 'service/auth_services.dart'; // Hapus '/' di depan jika path relatif dari 'lib/'

void main() async {
  // Wajib dipanggil sebelum menggunakan binding (termasuk Firebase)
  WidgetsFlutterBinding.ensureInitialized();
  
  // ✅ PERBAIKAN PENTING 2: Menggunakan opsi default yang dihasilkan oleh flutterfire configure
  // Ini menyediakan konfigurasi (API Key, Project ID, dll.) yang diperlukan Firebase.
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (e) {
    // Tambahkan penanganan error jika inisialisasi gagal (misalnya, jika firebase_options.dart hilang)
    print('Error initializing Firebase: $e');
    // Anda mungkin ingin menampilkan layar error atau log pesan ini ke pengguna di production.
  }
  
  runApp(const MyApp());
}

// File: main.dart (Bagian Class MyApp)

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CartProvider()),
        Provider<AuthService>(create: (_) => AuthService()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Cafe Order App',
        home: const Root(),
        routes: {
          '/home': (context) => const HomePage(),
          '/cart': (context) => const CartPage(),
          
          // ✅ PERBAIKAN: Tambahkan rute '/login' di sini
          '/login': (context) => const LoginPage(), 
        },
      ),
    );
  }
}

class Root extends StatelessWidget {
  const Root({super.key});
  
  @override
  Widget build(BuildContext context) {
    // Pastikan Firebase sudah diinisialisasi sebelum mengakses AuthService yang bergantung padanya
    // 💡 Optimasi 2: Gunakan Provider.of secara eksplisit dengan tipe (AuthService)
    final auth = Provider.of<AuthService>(context, listen: false); 
    
    // StreamBuilder mendengarkan perubahan status login dari Firebase Authentication
    return StreamBuilder(
      stream: auth.authStateChanges,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          // Tampilkan loading saat menunggu koneksi Firebase atau status otentikasi
          return const Scaffold(body: Center(child: CircularProgressIndicator()));
        }
        
        // snapshot.hasData akan bernilai TRUE jika ada user yang login (User!=null)
        if (snapshot.hasData) {
          return const HomePage();
        } else {
          return const LoginPage();
        }
      },
    );
  }
}