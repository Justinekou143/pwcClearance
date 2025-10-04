import 'package:flutter/material.dart';
import 'package:clearpasspwc/user/userinformation.dart'; // Import the UserInformation page
import 'package:clearpasspwc/user/changepassword.dart'; // Import the ChangePassword page

class UserSetting extends StatelessWidget {
  const UserSetting({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF870000), Color(0xFF190A05)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Column(
        children: [
          const SizedBox(height: 80),
          const Text(
            "Settings",
            style: TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  buildSettingsButton(context, "About Us"),
                  buildSettingsButton(context, "Contact Us"),
                  buildSettingsButton(context, "Information"), // Information button
                  buildSettingsButton(context, "Change Password"),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildSettingsButton(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 10),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.1),
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: ElevatedButton(
          onPressed: () {
            if (title == "Information") {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const UserInformation()),
              );
            } else if (title == "Change Password") {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const Changepassword()),
              );
            }
            // You can add navigation logic for "About Us" and "Contact Us" if needed
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            foregroundColor: Colors.white,
            shadowColor: Colors.transparent,
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: const TextStyle(fontSize: 16)),
              const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.white),
            ],
          ),
        ),
      ),
    );
  }
}
