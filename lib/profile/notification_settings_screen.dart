import 'package:flutter/material.dart';

class NotificationSettingsScreen extends StatefulWidget {
  const NotificationSettingsScreen({super.key});

  @override
  State<NotificationSettingsScreen> createState() =>
      _NotificationSettingsScreenState();
}

class _NotificationSettingsScreenState
    extends State<NotificationSettingsScreen> {
  bool sound = true;

  bool callSound = true;

  bool vibrate = false;

  bool specialOffers = true;

  bool paymentNotifications = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF7F9FC),

      appBar: AppBar(
        backgroundColor: Colors.transparent,

        elevation: 0,

        centerTitle: true,

        title: const Text(
          "Notification Settings",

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
            notificationTile(
              icon: Icons.volume_up_outlined,

              title: "Sound",

              value: sound,

              onChanged: (value) {
                setState(() {
                  sound = value;
                });
              },
            ),

            notificationTile(
              icon: Icons.call_outlined,

              title: "Call Sound",

              value: callSound,

              onChanged: (value) {
                setState(() {
                  callSound = value;
                });
              },
            ),

            notificationTile(
              icon: Icons.vibration,

              title: "Vibrate",

              value: vibrate,

              onChanged: (value) {
                setState(() {
                  vibrate = value;
                });
              },
            ),

            notificationTile(
              icon: Icons.local_offer_outlined,

              title: "Special Offers",

              value: specialOffers,

              onChanged: (value) {
                setState(() {
                  specialOffers = value;
                });
              },
            ),

            notificationTile(
              icon: Icons.payment_outlined,

              title: "Payment Notifications",

              value: paymentNotifications,

              onChanged: (value) {
                setState(() {
                  paymentNotifications = value;
                });
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget notificationTile({
    required IconData icon,

    required String title,

    required bool value,

    required Function(bool) onChanged,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(18),
      ),

      child: ListTile(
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

        trailing: Switch(
          value: value,

          onChanged: onChanged,

          activeThumbColor: const Color(0xff2563EB),
        ),
      ),
    );
  }
}
