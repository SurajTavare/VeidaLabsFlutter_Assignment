import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/jiji_controller.dart';

class JijiHome extends StatelessWidget {
  const JijiHome({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(JijiController());
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;
    return Scaffold(

      backgroundColor: const Color(0xFFF7F8FA),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 20),

              const Text("Jiji",
                  style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
              const Text("Your AI Friend",
                  style: TextStyle(color: Colors.grey)),

              const SizedBox(height: 20),

              Image.asset("assets/images/jigi.png", height: h * 0.32),

              const SizedBox(height: 20),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Container(
                  height: h * 0.07,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: const [
                      BoxShadow(color: Colors.black12, blurRadius: 10)
                    ],
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.search, color: Colors.grey),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Obx(
                              () => TextField(
                            decoration: InputDecoration(
                              hintText: controller.query.value,
                              border: InputBorder.none,
                            ),
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                            color: Colors.teal,
                            borderRadius: BorderRadius.circular(12)),
                        child:
                        const Icon(Icons.send, color: Colors.white),
                      )
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: w * 0.05),
                child: Container(
                  padding: EdgeInsets.all(w * 0.04),
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: const [
                        BoxShadow(color: Colors.black12, blurRadius: 10)
                      ]),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("Jiji says",
                          style: TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 10),

                      Obx(() => Text(controller.answer.value)),

                      const SizedBox(height: 12),

                      const Text("• Retrieves data from external sources"),
                      const Text(
                          "• Uses a language model to generate answers"),
                      const Text("• Enhances response accuracy"),

                      const SizedBox(height: 16),

                      resourceTile("Presentation on RAG",
                          "PowerPoint Presentation", "Open"),
                      const SizedBox(height: 10),
                      resourceTile("What is RAG?",
                          "YouTube Video", "Watch"),
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget resourceTile(String title, String subtitle, String btn) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
          color: const Color(0xFFF3F4F6),
          borderRadius: BorderRadius.circular(12)),
      child: Row(
        children: [
          const Icon(Icons.insert_drive_file, color: Colors.red),
          const SizedBox(width: 10),
          Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                  Text(subtitle,
                      style:
                      const TextStyle(fontSize: 12, color: Colors.grey)),
                ],
              )),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
            onPressed: () {},
            child: Text(btn),
          )
        ],
      ),
    );
  }
}
