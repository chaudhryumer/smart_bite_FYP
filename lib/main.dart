import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:get/get.dart';
import 'firebase_options.dart'; // Ensure this is generated

// Import your existing feature files
import 'home_page.dart';
import 'KitchenDashboard.dart';
import 'menu_mode.dart';
import 'deals_mode.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase once
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const SmartBite());
}

class SmartBite extends StatelessWidget {
  const SmartBite({super.key});

  @override
  Widget build(BuildContext context) {
    // Returning only ONE GetMaterialApp solves the GlobalKey conflict
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SmartBite',
      theme: ThemeData(
        primarySwatch: Colors.deepOrange,
        useMaterial3: true,
      ),
      initialRoute: '/home',
      getPages: [
        GetPage(name: '/home', page: () => const SmartBiteHome()),
        GetPage(name: '/KitchenDashboard', page: () => const KitchenDashboard()),
        GetPage(name: '/MenuMode', page: () => const MenuMode()),
        GetPage(name: '/DealsMode', page: () => const DealsMode()),
      ],
    );
  }
}