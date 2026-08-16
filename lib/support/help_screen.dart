import 'package:flutter/material.dart';

class HelpCenterScreen extends StatefulWidget {
  const HelpCenterScreen({super.key});

  @override
  State<HelpCenterScreen> createState() => _HelpCenterScreenState();
}

class _HelpCenterScreenState extends State<HelpCenterScreen> {
  // true = FAQ tab selected, false = Contact Us tab selected
  bool isFaqSelected = true;

  String selectedCategory = "Popular Topic";

  final List<String> categories = ["Popular Topic", "General", "Services"];

  final List<String> faqQuestions = [
    "Lorem ipsum dolor sit amet?",
    "Lorem ipsum dolor sit amet?",
    "Lorem ipsum dolor sit amet?",
    "Lorem ipsum dolor sit amet?",
    "Lorem ipsum dolor sit amet?",
    "Lorem ipsum dolor sit amet?",
    "Lorem ipsum dolor sit amet?",
  ];

  final String faqAnswer =
      "Lorem ipsum dolor sit amet, consectetur adipiscing elit. "
      "Praesent pellentesque congue lorem, vel tincidunt tortor placerat a. "
      "Proin ac diam quam. Aenean in sagittis magna, ut feugiat diam.";

  final List<Map<String, dynamic>> contactOptions = [
    {
      "icon": Icons.headset_mic_outlined,
      "title": "Customer Service",
      "detail":
          "Our support team is available 24/7 to help you.\n"
          "Call us at +1 (800) 123-4567 or start a live chat.",
    },
    {
      "icon": Icons.language,
      "title": "Website",
      "detail":
          "Visit our official website for more information:\n"
          "www.example.com/help",
    },
    {
      "icon": Icons.phone_iphone_outlined,
      "title": "Whatsapp",
      "detail": "Message us directly on WhatsApp:\n+1 (800) 987-6543",
    },
    {
      "icon": Icons.facebook_outlined,
      "title": "Facebook",
      "detail": "Reach out to us on Facebook:\nfacebook.com/example",
    },
    {
      "icon": Icons.camera_alt_outlined,
      "title": "Instagram",
      "detail": "Follow and message us on Instagram:\n@example",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF7F9FC),
      body: Column(
        children: [
          // ---------------- Header ----------------
          Container(
            width: double.infinity,
            padding: EdgeInsets.only(
              top: MediaQuery.of(context).padding.top + 10,
              bottom: 24,
              left: 20,
              right: 20,
            ),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xff2F5BFF), Color(0xff1E44E0)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(28),
                bottomRight: Radius.circular(28),
              ),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                    ),
                    const Expanded(
                      child: Text(
                        "Help Center",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: 48),
                  ],
                ),

                const SizedBox(height: 6),

                const Text(
                  "How Can We Help You?",
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),

                const SizedBox(height: 18),

                // Search bar
                Container(
                  height: 46,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const TextField(
                    decoration: InputDecoration(
                      hintText: "Search...",
                      hintStyle: TextStyle(color: Colors.grey),
                      prefixIcon: Icon(Icons.search, color: Colors.grey),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),

                const SizedBox(height: 18),

                // FAQ / Contact Us toggle
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() => isFaqSelected = true);
                          },
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            decoration: BoxDecoration(
                              color: isFaqSelected
                                  ? Colors.white
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(26),
                            ),
                            child: Text(
                              "FAQ",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                color: isFaqSelected
                                    ? const Color(0xff1E44E0)
                                    : Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() => isFaqSelected = false);
                          },
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            decoration: BoxDecoration(
                              color: !isFaqSelected
                                  ? Colors.white
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(26),
                            ),
                            child: Text(
                              "Contact Us",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                color: !isFaqSelected
                                    ? const Color(0xff1E44E0)
                                    : Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // ---------------- Body ----------------
          Expanded(child: isFaqSelected ? buildFaqView() : buildContactView()),
        ],
      ),
    );
  }

  // ---------------- FAQ View ----------------
  Widget buildFaqView() {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
      children: [
        // Category chips
        SizedBox(
          height: 38,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: categories.length,
            separatorBuilder: (_, _) => const SizedBox(width: 10),
            itemBuilder: (context, index) {
              final category = categories[index];
              final bool selected = category == selectedCategory;
              return GestureDetector(
                onTap: () {
                  setState(() => selectedCategory = category);
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: selected
                        ? const Color(0xff2F5BFF)
                        : const Color(0xffE7EEFF),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    category,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: selected ? Colors.white : const Color(0xff2F5BFF),
                    ),
                  ),
                ),
              );
            },
          ),
        ),

        const SizedBox(height: 18),

        // FAQ accordion list
        ...faqQuestions.map((question) => faqTile(question)),
      ],
    );
  }

  Widget faqTile(String question) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200,
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(horizontal: 16),
          childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          iconColor: const Color(0xff2F5BFF),
          collapsedIconColor: Colors.grey,
          title: Text(
            question,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Color(0xff1F2937),
            ),
          ),
          children: [
            Text(
              faqAnswer,
              style: const TextStyle(
                fontSize: 13,
                height: 1.5,
                color: Color(0xff6B7280),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------- Contact Us View ----------------
  Widget buildContactView() {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
      children: contactOptions.map((option) {
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.shade200,
                blurRadius: 8,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Theme(
            data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
            child: ExpansionTile(
              tilePadding: const EdgeInsets.symmetric(horizontal: 12),
              childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              iconColor: const Color(0xff2F5BFF),
              collapsedIconColor: Colors.grey,
              leading: Container(
                height: 42,
                width: 42,
                decoration: BoxDecoration(
                  color: const Color(0xffE7EEFF),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  option["icon"] as IconData,
                  color: const Color(0xff2F5BFF),
                ),
              ),
              title: Text(
                option["title"] as String,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Color(0xff1F2937),
                ),
              ),
              children: [
                Text(
                  option["detail"] as String,
                  style: const TextStyle(
                    fontSize: 13,
                    height: 1.5,
                    color: Color(0xff6B7280),
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}
