import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'saved_card_screen.dart';

class AddCardScreen extends StatefulWidget {
  const AddCardScreen({super.key});

  @override
  State<AddCardScreen> createState() => _AddCardScreenState();
}

class _AddCardScreenState extends State<AddCardScreen> {
  TextEditingController cardHolderController = TextEditingController();
  TextEditingController cardNumberController = TextEditingController();
  TextEditingController expiryController = TextEditingController();
  TextEditingController cvvController = TextEditingController();

  bool isLoading = false;

  Future insertCard() async {
    setState(() {
      isLoading = true;
    });

    var res = await http.post(
      Uri.parse(
        "https://devtechnical.com/NewApp/medical%20booking%20app/insertcard.php",
      ),
      body: {
        "card_holder_name": cardHolderController.text,
        "card_number": cardNumberController.text,
        "expiry_date": expiryController.text,
        "cvv": cvvController.text,
      },
    );

    print(res.body);

    if (!mounted) return;

    setState(() {
      isLoading = false;
    });

    if (res.statusCode == 200) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Card Saved Successfully")));

      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const SavedCardScreen()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Something went wrong. Try again.")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        title: const Text(
          "Add Card",

          style: TextStyle(color: Color(0xff2860F5)),
        ),

        centerTitle: true,

        backgroundColor: Colors.white,

        elevation: 0,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            Container(
              height: 160,

              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),

                color: const Color(0xff2860F5),
              ),

              child: const Center(
                child: Text(
                  "0000 0000 0000",

                  style: TextStyle(color: Colors.white, fontSize: 22),
                ),
              ),
            ),

            const SizedBox(height: 25),

            field("Card Holder Name", cardHolderController),

            field("Card Number", cardNumberController),

            Row(
              children: [
                Expanded(child: field("Expiry Date", expiryController)),

                const SizedBox(width: 10),

                Expanded(child: field("CVV", cvvController)),
              ],
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,

              height: 55,

              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xff2860F5),
                ),

                onPressed: isLoading ? null : insertCard,

                child: isLoading
                    ? const SizedBox(
                        height: 22,
                        width: 22,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2.4,
                        ),
                      )
                    : const Text(
                        "Save Card",

                        style: TextStyle(color: Colors.white),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget field(String hint, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),

      child: TextField(
        controller: controller,

        decoration: InputDecoration(
          hintText: hint,

          filled: true,

          fillColor: const Color(0xffEEF3FF),

          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),

            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}
