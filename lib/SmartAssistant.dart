import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SmartAssistantUI extends StatelessWidget {
  const SmartAssistantUI({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(10))),
          const SizedBox(height: 20),
          const Text("How can I help you today?", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 30),
          // AI Pulse Animation (Simulated)
          CircleAvatar(
            radius: 40,
            backgroundColor: Colors.deepOrange.withOpacity(0.1),
            child: const Icon(Icons.graphic_eq, size: 40, color: Colors.deepOrange),
          ),
          const SizedBox(height: 20),
          const Text("Listening...", style: TextStyle(color: Colors.grey)),
          const SizedBox(height: 30),
          TextField(
            decoration: InputDecoration(
              hintText: "Type your order here...",
              suffixIcon: const Icon(Icons.send, color: Colors.deepOrange),
              filled: true,
              fillColor: Colors.grey.shade100,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(30), borderSide: BorderSide.none),
            ),
          ),
        ],
      ),
    );
  }
}