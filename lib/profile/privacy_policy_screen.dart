import 'package:flutter/material.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF7F9FC),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Privacy Policy",
          style: TextStyle(
            color: Color(0xff2563EB),
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back, color: Color(0xff2563EB)),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Last Update label
            Text(
              "Last Update: 14/08/2024",
              style: TextStyle(
                color: const Color(0xff2563EB).withOpacity(0.6),
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 12),

            // Intro paragraphs
            const Text(
              "Lorem ipsum dolor sit amet, consectetur adipiscing elit. "
              "Praesent pellentesque congue lorem, vel tincidunt tortor "
              "placerat a. Proin ac diam quam. Aenean in sagittis magna, "
              "ut feugiat diam. Fusce a scelerisque neque, sed accumsan metus.",
              style: TextStyle(
                fontSize: 14,
                height: 1.6,
                color: Color(0xff5A6472),
              ),
            ),

            const SizedBox(height: 16),

            const Text(
              "Nunc auctor tortor in dolor luctus, quis euismod urna "
              "tincidunt. Aenean arcu metus, bibendum at rhoncus at, "
              "volutpat ut lacus. Morbi pellentesque malesuada eros semper "
              "ultrices. Vestibulum lobortis enim vel neque auctor, a "
              "ultrices ex placerat. Mauris ut lacinia justo, sed suscipit "
              "tortor. Nam egestas nulla posuere neque tincidunt porta.",
              style: TextStyle(
                fontSize: 14,
                height: 1.6,
                color: Color(0xff5A6472),
              ),
            ),

            const SizedBox(height: 28),

            // Terms & Conditions heading
            const Text(
              "Terms & Conditions",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xff2563EB),
              ),
            ),

            const SizedBox(height: 14),

            termItem(
              number: 1,
              text:
                  "Ut lacinia justo sit amet lorem sodales accumsan. Donec "
                  "malesuada eleifend fermentum. Donec condimentum, nunc at "
                  "rhoncus faucibus, ex nisi laoreet ipsum, eu pharetra eros "
                  "est vitae orci. Morbi quis rhoncus mi. Nullam lacinia "
                  "ornare accumsan. Duis laoreet, ex eget rutrum pharetra, "
                  "lectus nisl posuere risus, vel facilisis nisi tellus ac "
                  "turpis.",
            ),

            termItem(
              number: 2,
              text:
                  "Ut lacinia justo sit amet lorem sodales accumsan. Donec "
                  "malesuada eleifend fermentum. Donec condimentum, nunc at "
                  "rhoncus faucibus, ex nisi laoreet ipsum, eu pharetra eros "
                  "est vitae orci. Morbi quis rhoncus mi. Nullam lacinia "
                  "ornare accumsan. Duis laoreet, ex eget rutrum pharetra, "
                  "lectus nisl posuere risus, vel facilisis nisi tellus.",
            ),

            termItem(
              number: 3,
              text:
                  "Lorem ipsum dolor sit amet, consectetur adipiscing elit. "
                  "Praesent pellentesque congue lorem, vel tincidunt tortor "
                  "placerat a. Proin ac diam quam. Aenean in sagittis magna, "
                  "ut feugiat diam.",
            ),

            termItem(
              number: 4,
              text:
                  "Nunc auctor tortor in dolor luctus, quis euismod urna "
                  "tincidunt. Aenean arcu metus, bibendum at rhoncus at, "
                  "volutpat ut lacus. Morbi pellentesque malesuada eros "
                  "semper ultrices. Vestibulum lobortis enim vel neque "
                  "auctor, a ultrices ex placerat. Mauris ut lacinia justo, "
                  "sed suscipit tortor. Nam egestas nulla posuere neque.",
              isLast: true,
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget termItem({
    required int number,
    required String text,
    bool isLast = false,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: isLast ? 0 : 18),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "$number.",
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Color(0xff5A6472),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 14,
                height: 1.6,
                color: Color(0xff5A6472),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
