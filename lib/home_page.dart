import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class SmartBiteHome extends StatelessWidget {
  const SmartBiteHome({super.key});

  // Unique Color Palette
  static const Color primaryDark = Color(0xFF1A1C2E);
  static const Color accentIndigo = Color(0xFF6366F1);
  static const Color surfaceWhite = Color(0xFFF8FAFC);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: surfaceWhite,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const Padding(
          padding: EdgeInsets.only(left: 15),
          child: CircleAvatar(backgroundColor: accentIndigo, child: Icon(Icons.fastfood, size: 18, color: Colors.white)),
        ),
        title: Text("SmartBite", style: GoogleFonts.exo2(fontWeight: FontWeight.bold, color: primaryDark)),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_outlined, color: primaryDark)),
          IconButton(onPressed: () {}, icon: const Icon(Icons.account_circle_outlined, color: primaryDark)),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),

            // 1. HERO BANNER (Matches Reference)
            _buildHeroBanner(),

            const SizedBox(height: 25),
            _buildSectionHeader("Features", subtitle: "What can SmartBite do?"),
            const SizedBox(height: 15),

            // 2. FEATURE GRID (Modern 2x2)
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 15,
              mainAxisSpacing: 15,
              childAspectRatio: 0.85,
              children: [
                _buildModernCard("Menu Mode", "Explore full menu", Icons.restaurant_menu, accentIndigo),
                _buildModernCard("Deals Mode", "Best offers for you", Icons.local_offer_outlined, const Color(0xFF06B6D4)),
                _buildModernCard("Kitchen", "Order processing", Icons.blender_outlined, const Color(0xFFEC4899)),
                _buildModernCard("Analytics", "Sales & growth", Icons.analytics_outlined, const Color(0xFF8B5CF6)),
              ],
            ),

            const SizedBox(height: 25),
            _buildSectionHeader("Quick Start", subtitle: "Begin your order now"),
            const SizedBox(height: 15),

            // 3. QUICK START ACTION (Matches Reference)
            _buildQuickStartItem(),

            const SizedBox(height: 25),
            _buildSectionHeader("Why SmartBite?", subtitle: "Built for automated dining"),
            const SizedBox(height: 15),

            // 4. INFO LIST
            _buildInfoTile("AI-Powered", "Intelligent meal suggestions", Icons.psychology_outlined),
            _buildInfoTile("PKR Costs", "Real-time local market prices", Icons.payments_outlined),
            _buildInfoTile("Save Time", "Fast-track kitchen delivery", Icons.bolt_outlined),

            const SizedBox(height: 30),

            // 5. COMSATS PROJECT FOOTER (Matches Reference)
            _buildProjectFooter(),
            const SizedBox(height: 100),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        label: const Text("AI Expert", style: TextStyle(color: Colors.white)),
        icon: const Icon(Icons.auto_awesome, color: Colors.white),
        backgroundColor: const Color(0xFF1E3A8A),
      ),
    );
  }

  // --- UI BUILDER METHODS ---

  Widget _buildHeroBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFF2563EB), Color(0xFF3B82F6)], begin: Alignment.topLeft),
        borderRadius: BorderRadius.circular(25),
        boxShadow: [BoxShadow(color: Colors.blue.withOpacity(0.3), blurRadius: 20, offset: const Offset(0, 10))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(20)),
            child: const Text("Hello, Umer Khalil 👋", style: TextStyle(color: Colors.white, fontSize: 12)),
          ),
          const SizedBox(height: 15),
          Text("Manage Your\nRestaurant Smartly", style: GoogleFonts.poppins(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.white, height: 1.2)),
          const SizedBox(height: 10),
          const Text("Live menu, kitchen status & cost\nestimation in seconds.", style: TextStyle(color: Colors.white70, fontSize: 13)),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: Colors.blue, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
            child: const Text("Start New Session →"),
          )
        ],
      ),
    );
  }

  Widget _buildModernCard(String title, String desc, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10)]),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(10)), child: Icon(icon, color: color, size: 20)),
          const Spacer(),
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          Text(desc, style: const TextStyle(color: Colors.grey, fontSize: 10)),
          const SizedBox(height: 10),
          Row(
            children: [
              Text("Open", style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 12)),
              const Spacer(),
              Icon(Icons.arrow_forward_ios, size: 12, color: color),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildQuickStartItem() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.grey.shade200)),
      child: ListTile(
        leading: Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: Colors.blue.shade700, borderRadius: BorderRadius.circular(12)), child: const Icon(Icons.add_shopping_cart, color: Colors.white)),
        title: const Text("Create New Order", style: TextStyle(fontWeight: FontWeight.bold)),
        subtitle: const Text("Input customer details & generate bill"),
        trailing: const Icon(Icons.arrow_circle_right_outlined, color: Colors.blue, size: 30),
      ),
    );
  }

  Widget _buildInfoTile(String title, String desc, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15)),
      child: Row(
        children: [
          Icon(icon, color: Colors.blueGrey, size: 20),
          const SizedBox(width: 15),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
            Text(desc, style: const TextStyle(color: Colors.grey, fontSize: 11)),
          ]),
        ],
      ),
    );
  }

  Widget _buildProjectFooter() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFFF59E0B), Color(0xFFD97706)]),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          const Icon(Icons.verified_user_outlined, color: Colors.white, size: 40),
          const SizedBox(width: 15),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: const [
              Text("COMSATS University Project", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              Text("Final Year Project — BS Software Engineering\n2023-2027 | Sahiwal Campus", style: TextStyle(color: Colors.white70, fontSize: 10)),
            ]),
          )
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, {required String subtitle}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: primaryDark)),
        Text(subtitle, style: const TextStyle(color: Colors.grey, fontSize: 12)),
      ],
    );
  }
}