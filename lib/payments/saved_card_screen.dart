import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'payment_screen.dart';

class SavedCardScreen extends StatefulWidget {
  final int? appointmentId;

  const SavedCardScreen({super.key, this.appointmentId});

  @override
  State<SavedCardScreen> createState() => _SavedCardScreenState();
}

class _SavedCardScreenState extends State<SavedCardScreen> {
  List cards = [];

  bool hide = true;

  Future getCards() async {
    var res = await http.post(
      Uri.parse(
        'https://devtechnical.com/NewApp/medical%20booking%20app/getcard.php',
      ),
    );
    var result = jsonDecode(res.body);
    setState(() {
      cards = result;
    });
  }

  @override
  void initState() {
    getCards();
    super.initState();
  }

  String _lastFour(dynamic number) {
    var str = (number ?? '').toString();
    if (str.length <= 4) return str;
    return str.substring(str.length - 4);
  }

  void _onCardTap() {
    if (widget.appointmentId != null) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) =>
              PaymentScreen(appointmentId: widget.appointmentId!),
        ),
      );
    } else {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF7F9FC),

      appBar: AppBar(
        backgroundColor: Colors.transparent,

        elevation: 0,

        centerTitle: true,

        title: const Text(
          "My Cards",

          style: TextStyle(
            color: Color(0xff2563EB),

            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(20),

        itemCount: cards.length,

        itemBuilder: (context, index) {
          var card = cards[index];

          return GestureDetector(
            onTap: _onCardTap,
            behavior: HitTestBehavior.opaque,
            child: Container(
              height: 210,

              margin: const EdgeInsets.only(bottom: 20),

              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xff2563EB), Color(0xff4F7CFF)],
                ),

                borderRadius: BorderRadius.circular(25),
              ),

              padding: const EdgeInsets.all(25),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,

                    children: [
                      const Text(
                        "VISA",

                        style: TextStyle(
                          color: Colors.white,

                          fontSize: 24,

                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      IconButton(
                        onPressed: () {
                          setState(() {
                            hide = !hide;
                          });
                        },

                        icon: Icon(
                          hide ? Icons.visibility_off : Icons.visibility,

                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),

                  const Spacer(),

                  Text(
                    hide
                        ? "**** **** **** ${_lastFour(card['card_number'])}"
                        : (card['card_number'] ?? '').toString(),

                    style: const TextStyle(
                      color: Colors.white,

                      fontSize: 20,

                      letterSpacing: 2,
                    ),
                  ),

                  const SizedBox(height: 20),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,

                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          const Text(
                            "CARD HOLDER",

                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 10,
                            ),
                          ),

                          Text(
                            (card['card_holder_name'] ?? '').toString(),

                            style: const TextStyle(
                              color: Colors.white,

                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),

                      Column(
                        children: [
                          const Text(
                            "EXPIRY",

                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 10,
                            ),
                          ),

                          Text(
                            (card['expiry_date'] ?? '').toString(),

                            style: const TextStyle(
                              color: Colors.white,

                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),

                      Column(
                        children: [
                          const Text(
                            "CVV",

                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 10,
                            ),
                          ),

                          Text(
                            hide ? "***" : (card['cvv'] ?? '').toString(),

                            style: const TextStyle(
                              color: Colors.white,

                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
