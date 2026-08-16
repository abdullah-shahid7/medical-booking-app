import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'doctor_model.dart';
import '../appointments/appointment_screen_1.dart';

class DoctorProfileScreen extends StatefulWidget {
  final int doctorId;

  const DoctorProfileScreen({super.key, required this.doctorId});

  @override
  State<DoctorProfileScreen> createState() => _DoctorProfileScreenState();
}

class _DoctorProfileScreenState extends State<DoctorProfileScreen> {
  static const Color primary = Color(0xff2563EB);
  // static const Color primaryLight = Color(0xff3B82F6);
  static const Color primaryLighter = Color(0xffEFF6FF);
  static const Color bg = Color(0xffF8FAFC);
  static const Color textPrimary = Color(0xff0F172A);
  static const Color textSecondary = Color(0xff475569);

  Map? doctor;
  bool isLoading = true;
  bool notFound = false;
  String errorMessage = "";

  Color? get successLight => null;

  Color? get success => null;

  Future getDoctorDetail() async {
    try {
      var res = await http.post(
        Uri.parse(
          'https://devtechnical.com/NewApp/medical%20booking%20app/getdoctor.php',
        ),
        body: {'id': widget.doctorId.toString()},
      );

      debugPrint("STATUS CODE: ${res.statusCode}");
      debugPrint("BODY: ${res.body}");

      if (res.statusCode != 200) {
        throw Exception("Server error: ${res.statusCode}");
      }

      var result = jsonDecode(res.body);

      Map? found;

      if (result is List) {
        found = result.cast<Map?>().firstWhere(
          (d) => d != null && d['id'].toString() == widget.doctorId.toString(),
          orElse: () => null,
        );
      } else if (result is Map) {
        if (result['id'] != null &&
            result['id'].toString() == widget.doctorId.toString()) {
          found = result;
        }
      }

      if (!mounted) return;

      setState(() {
        doctor = found;
        isLoading = false;
        notFound = found == null;
      });
    } catch (e) {
      debugPrint("ERROR: $e");
      if (!mounted) return;
      setState(() {
        isLoading = false;
        notFound = true;
        errorMessage = e.toString();
      });
    }
  }

  @override
  void initState() {
    getDoctorDetail();
    super.initState();
  }

  Widget doctorImage(String? url, {double size = 100}) {
    return ClipOval(
      child: url != null && url.trim().isNotEmpty
          ? Image.network(
              url,
              height: size,
              width: size,
              fit: BoxFit.cover,
              loadingBuilder: (context, child, progress) {
                if (progress == null) return child;
                return Container(
                  height: size,
                  width: size,
                  color: Colors.grey.shade100,
                  child: const Center(
                    child: SizedBox(
                      height: 24,
                      width: 24,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.5,
                        color: primary,
                      ),
                    ),
                  ),
                );
              },
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: size,
                  width: size,
                  color: Colors.grey.shade100,
                  child: Icon(
                    Icons.person_rounded,
                    size: size * 0.5,
                    color: Colors.grey.shade400,
                  ),
                );
              },
            )
          : Container(
              height: size,
              width: size,
              color: Colors.grey.shade100,
              child: Icon(
                Icons.person_rounded,
                size: size * 0.5,
                color: Colors.grey.shade400,
              ),
            ),
    );
  }

  Widget _buildIconButton(IconData icon, {Color? color, VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 44,
        width: 44,
        decoration: BoxDecoration(
          color: primaryLighter,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Icon(icon, color: color ?? primary, size: 20),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return Scaffold(
        backgroundColor: bg,
        body: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    _buildIconButton(
                      Icons.arrow_back_ios_new_rounded,
                      onTap: () => Navigator.pop(context),
                    ),
                  ],
                ),
              ),
              const Expanded(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        height: 48,
                        width: 48,
                        child: CircularProgressIndicator(
                          color: primary,
                          strokeWidth: 3,
                        ),
                      ),
                      SizedBox(height: 16),
                      Text(
                        'Loading doctor profile...',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    if (notFound || doctor == null) {
      return Scaffold(
        backgroundColor: bg,
        body: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    _buildIconButton(
                      Icons.arrow_back_ios_new_rounded,
                      onTap: () => Navigator.pop(context),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.all(32),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          height: 80,
                          width: 80,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade100,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.person_off_rounded,
                            size: 40,
                            color: Colors.grey.shade500,
                          ),
                        ),
                        const SizedBox(height: 20),
                        Text(
                          "Doctor Not Found",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: textPrimary,
                            letterSpacing: -0.3,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          "We couldn't find the doctor you're looking for",
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 14, color: textSecondary),
                        ),
                        if (errorMessage.isNotEmpty) ...[
                          const SizedBox(height: 16),
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.red.shade50,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              errorMessage,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.red.shade700,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    bool fav = doctor!['is_favorite'] == true || doctor!['is_favorite'] == 1;

    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(fav),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 100),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildProfileCard(),
                    const SizedBox(height: 20),
                    _buildInfoSection(
                      icon: Icons.medical_information_rounded,
                      title: "Focus Area",
                      content: doctor!['focus_description'],
                    ),
                    const SizedBox(height: 16),
                    _buildInfoSection(
                      icon: Icons.person_outline_rounded,
                      title: "About Doctor",
                      content: doctor!['profile_description'],
                    ),
                    const SizedBox(height: 16),
                    _buildInfoSection(
                      icon: Icons.timeline_rounded,
                      title: "Career Path",
                      content: doctor!['career_path'],
                    ),
                    const SizedBox(height: 16),
                    _buildInfoSection(
                      icon: Icons.emoji_events_rounded,
                      title: "Achievements",
                      content: doctor!['highlights'],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildScheduleButton(),
    );
  }

  Widget _buildAppBar(bool fav) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 20,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildIconButton(
            Icons.arrow_back_ios_new_rounded,
            onTap: () => Navigator.pop(context),
          ),
          Text(
            "Doctor Profile",
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w700,
              color: textPrimary,
              letterSpacing: -0.3,
            ),
          ),
          _buildIconButton(
            fav ? Icons.favorite_rounded : Icons.favorite_border_rounded,
            color: fav ? Colors.red : textSecondary,
            onTap: () => setState(() => doctor!['is_favorite'] = !fav),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 24,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: primary.withOpacity(0.2), width: 3),
            ),
            child: doctorImage(doctor!['image'], size: 110),
          ),
          const SizedBox(height: 16),
          Text(
            doctor!['name'] ?? '',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: textPrimary,
              letterSpacing: -0.3,
            ),
          ),
          const SizedBox(height: 4),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: primaryLighter,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              doctor!['specialization'] ?? '',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: primary,
                letterSpacing: -0.2,
              ),
            ),
          ),
          const SizedBox(height: 20),
          _buildStatsRow(),
          const SizedBox(height: 16),
          if ((doctor!['available_days'] ?? '').toString().isNotEmpty ||
              (doctor!['available_time'] ?? '').toString().isNotEmpty)
            _buildAvailabilityBadge(),
        ],
      ),
    );
  }

  Widget _buildStatsRow() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          _buildStatItem(
            icon: Icons.star_rounded,
            iconColor: Colors.amber,
            value: (doctor!['rating'] ?? 0).toString(),
            label: "Rating",
          ),
          _buildDivider(),
          _buildStatItem(
            icon: Icons.chat_bubble_rounded,
            iconColor: primary,
            value: (doctor!['reviews_count'] ?? 0).toString(),
            label: "Reviews",
          ),
          _buildDivider(),
          _buildStatItem(
            icon: Icons.workspace_premium_rounded,
            iconColor: primary,
            value: "${doctor!['experience_years'] ?? 0}",
            label: "Years",
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem({
    required IconData icon,
    required Color iconColor,
    required String value,
    required String label,
  }) {
    return Expanded(
      child: Column(
        children: [
          Icon(icon, color: iconColor, size: 20),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: textPrimary,
              letterSpacing: -0.2,
            ),
          ),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return Container(height: 30, width: 1, color: Colors.grey.shade200);
  }

  Widget _buildAvailabilityBadge() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [primary.withOpacity(0.08), primary.withOpacity(0.03)],
        ),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: primary.withOpacity(0.1)),
      ),
      child: Row(
        children: [
          Icon(Icons.access_time_rounded, color: primary, size: 18),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              "${doctor!['available_days'] ?? ''} · ${doctor!['available_time'] ?? ''}",
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: textPrimary,
                letterSpacing: -0.2,
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: successLight,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  height: 6,
                  width: 6,
                  decoration: BoxDecoration(
                    color: success,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 4),
                Text(
                  'Available',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: success,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoSection({
    required IconData icon,
    required String title,
    required dynamic content,
  }) {
    final text = (content == null || content.toString().trim().isEmpty)
        ? 'Information not available'
        : content.toString();

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                height: 36,
                width: 36,
                decoration: BoxDecoration(
                  color: primaryLighter,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: primary, size: 18),
              ),
              const SizedBox(width: 12),
              Text(
                title,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: textPrimary,
                  letterSpacing: -0.2,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            text,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: textSecondary,
              height: 1.7,
              letterSpacing: -0.1,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScheduleButton() {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
      decoration: BoxDecoration(
        color: bg,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 20,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SizedBox(
        width: double.infinity,
        height: 56,
        child: ElevatedButton.icon(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    AppointmentScreen1(doctor: DoctorModel.fromJson(doctor!)),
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
          icon: Icon(
            Icons.calendar_month_rounded,
            color: Colors.white,
            size: 22,
          ),
          label: const Text(
            "Schedule Appointment",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w700,
              fontSize: 16,
              letterSpacing: -0.2,
            ),
          ),
        ),
      ),
    );
  }
}
