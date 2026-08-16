import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'payment_method_screen.dart';
import 'payment_success_screen.dart';

class PaymentScreen extends StatefulWidget {
  final int appointmentId;

  const PaymentScreen({super.key, required this.appointmentId});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  static const Color primary = Color(0xff2563EB);

  Map? appointment;
  Map? doctor;
  bool isLoading = true;
  bool hasError = false;

  String amount = "100.00";

  Future getData() async {
    setState(() {
      isLoading = true;
      hasError = false;
    });

    try {
      // 1) Get appointment details (same pattern as AppointmentScreen3)
      var res = await http.post(
        Uri.parse(
          'https://devtechnical.com/NewApp/medical%20booking%20app/getappointment.php',
        ),
      );
      var result = jsonDecode(res.body);

      var foundAppointment = (result as List).firstWhere(
        (d) => d['id'].toString() == widget.appointmentId.toString(),
        orElse: () => null,
      );

      if (foundAppointment == null) {
        if (!mounted) return;
        setState(() {
          isLoading = false;
          hasError = true;
        });
        return;
      }

      // 2) Get doctor details using the doctor_id stored on the appointment
      // (same pattern as HomeScreen's getDoctors)
      var doctorRes = await http.post(
        Uri.parse(
          'https://devtechnical.com/NewApp/medical%20booking%20app/getdoctor.php',
        ),
      );
      var doctorResult = jsonDecode(doctorRes.body);

      var foundDoctor = (doctorResult as List).firstWhere(
        (d) => d['id'].toString() == foundAppointment['doctor_id'].toString(),
        orElse: () => null,
      );

      if (!mounted) return;

      setState(() {
        appointment = foundAppointment;
        doctor = foundDoctor;
        amount = _extractFee(foundDoctor);
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        isLoading = false;
        hasError = true;
      });
    }
  }

  // The "fee" field on the doctor (e.g. "$100" or "100") -> plain number string.
  // Falls back to "100.00" if no fee is set.
  String _extractFee(Map? doctorData) {
    var raw = doctorData?['fee']?.toString() ?? '';
    var digits = raw.replaceAll(RegExp(r'[^0-9.]'), '');
    if (digits.isEmpty) return "100.00";
    var value = double.tryParse(digits);
    if (value == null) return "100.00";
    return value.toStringAsFixed(2);
  }

  @override
  void initState() {
    getData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: primary,
      body: SafeArea(
        child: isLoading
            ? const Center(
                child: CircularProgressIndicator(color: Colors.white),
              )
            : hasError || appointment == null
            ? Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.error_outline,
                        size: 50,
                        color: Colors.white,
                      ),
                      const SizedBox(height: 14),
                      const Text(
                        'Could not load payment details',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.white, fontSize: 15),
                      ),
                      const SizedBox(height: 18),
                      ElevatedButton(
                        onPressed: getData,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: const Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 10,
                          ),
                          child: Text(
                            'Retry',
                            style: TextStyle(color: primary),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              )
            : _buildContent(),
      ),
    );
  }

  Widget _buildContent() {
    final data = appointment!;
    final doc = doctor ?? {};

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
          child: Row(
            children: [
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: const Icon(
                  Icons.arrow_back_ios_new,
                  color: Colors.white,
                  size: 20,
                ),
              ),
              const Expanded(
                child: Center(
                  child: Text(
                    "Payment",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 20),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: 30),
          child: Text(
            "\$ $amount",
            style: const TextStyle(
              color: Colors.white,
              fontSize: 34,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Expanded(
          child: Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(30),
                topRight: Radius.circular(30),
              ),
            ),
            padding: const EdgeInsets.all(24),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 26,
                        backgroundColor: const Color(0xffEEF3FF),
                        backgroundImage:
                            (doc['image'] != null &&
                                doc['image'].toString().isNotEmpty)
                            ? NetworkImage(doc['image'])
                            : null,
                        child:
                            (doc['image'] == null ||
                                doc['image'].toString().isEmpty)
                            ? const Icon(Icons.person, color: primary)
                            : null,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              (data['doctor_name'] ?? doc['name'] ?? '')
                                  .toString(),
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                                color: primary,
                              ),
                            ),
                            Text(
                              (doc['specialization'] ?? '').toString(),
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey.shade600,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Row(
                              children: [
                                _pill(
                                  Icons.star,
                                  Colors.amber,
                                  (doc['rating'] ?? '-').toString(),
                                ),
                                const SizedBox(width: 8),
                                _pill(
                                  Icons.chat_bubble,
                                  primary,
                                  (doc['reviews_count'] ??
                                          doc['reviewsCount'] ??
                                          '-')
                                      .toString(),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Container(
                        height: 34,
                        width: 34,
                        decoration: BoxDecoration(
                          color: primary,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(
                          Icons.info_outline,
                          color: Colors.white,
                          size: 18,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Divider(),
                  const SizedBox(height: 10),
                  _detailRow(
                    "Date / Hour",
                    "${data['appointment_month'] ?? ''} ${data['appointment_date'] ?? ''}, ${data['appointment_year'] ?? ''} / ${data['appointment_time'] ?? ''}",
                  ),
                  _detailRow("Duration", "30 Minutes"),
                  _detailRow(
                    "Booking for",
                    (data['patient_type'] ?? '').toString(),
                  ),
                  const SizedBox(height: 10),
                  const Divider(),
                  const SizedBox(height: 10),
                  _detailRow("Amount", "\$$amount"),
                  _detailRow("Duration", "30 Minutes"),
                  const SizedBox(height: 10),
                  const Divider(),
                  const SizedBox(height: 10),
                  _detailRow("Total", "\$$amount", bold: true),
                  const SizedBox(height: 10),
                  const Divider(),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Payment Method",
                        style: TextStyle(color: primary, fontSize: 13),
                      ),
                      Row(
                        children: [
                          const Text(
                            "Card  ",
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 13,
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => PaymentMethodScreen(
                                    appointmentId: widget.appointmentId,
                                  ),
                                ),
                              );
                            },
                            child: const Text(
                              "Change",
                              style: TextStyle(
                                color: primary,
                                fontWeight: FontWeight.w600,
                                fontSize: 13,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => PaymentSuccessScreen(
                              doctorName:
                                  (data['doctor_name'] ?? doc['name'] ?? '')
                                      .toString(),
                              dateText:
                                  "${data['appointment_month'] ?? ''} ${data['appointment_date'] ?? ''}, ${data['appointment_year'] ?? ''}",
                              timeText: (data['appointment_time'] ?? '')
                                  .toString(),
                            ),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primary,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: const Text(
                        "Pay Now",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _pill(IconData icon, Color color, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: const Color(0xffEEF3FF),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: color),
          const SizedBox(width: 4),
          Text(
            value,
            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }

  Widget _detailRow(String label, String value, {bool bold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: primary, fontSize: 13)),
          Text(
            value,
            style: TextStyle(
              fontSize: 13,
              fontWeight: bold ? FontWeight.bold : FontWeight.w500,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}
