import 'package:flutter/material.dart';
import 'services/notification_service.dart'; 

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Firebase Notification App")),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.notifications_active, size: 80, color: Colors.deepPurple),
              const SizedBox(height: 20),
              const Text(
                "أهلاً بكِ في تطبيق التنبيهات المطوّر",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 30),
              ElevatedButton.icon(
                onPressed: () {
                  MyNotificationService.showNotification(
                    title: "اختبار ناجح! ✅",
                    body: "كود التنبيهات شغال ",
                  );
                },
                icon: const Icon(Icons.send),
                label: const Text("ارسل تنبيه تجريبي"),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}