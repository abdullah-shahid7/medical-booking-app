import 'package:flutter/material.dart';
import 'notification_settings_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF7F9FC),

      appBar: AppBar(
        backgroundColor: Colors.transparent,

        elevation: 0,

        centerTitle: true,

        title: const Text(
          "Settings",

          style: TextStyle(
            color: Color(0xff2563EB),

            fontWeight: FontWeight.bold,
          ),
        ),

        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },

          icon: const Icon(Icons.arrow_back, color: Color(0xff2563EB)),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            settingTile(
              context,

              Icons.notifications_none,

              "Notification Settings",

              true,
            ),

            settingTile(context, Icons.delete_outline, "Delete Account", false),
          ],
        ),
      ),
    );
  }

  Widget settingTile(
    BuildContext context,

    IconData icon,

    String title,

    bool clickable,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(18),
      ),

      child: ListTile(
        onTap: clickable
            ? () {
                Navigator.push(
                  context,

                  MaterialPageRoute(
                    builder: (context) => const NotificationSettingsScreen(),
                  ),
                );
              }
            : null,

        leading: Container(
          height: 42,

          width: 42,

          decoration: BoxDecoration(
            color: const Color(0xffE7EEFF),

            borderRadius: BorderRadius.circular(14),
          ),

          child: Icon(icon, color: const Color(0xff2563EB)),
        ),

        title: Text(
          title,

          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),

        trailing: clickable
            ? const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey)
            : null,
      ),
    );
  }
}
