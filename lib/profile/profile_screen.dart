import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:booking_app/support/help_screen.dart';
import '../home/favorite_screen.dart';
import 'settings_screen.dart';
import '../auth/logout_screen.dart';
import '../payments/payment_method_screen.dart';
import 'privacy_policy_screen.dart';
import 'edit_profile_screen.dart';
import '../data/user_session.dart';

class _Palette {
  static const primary = Color(0xff2563EB);
  static const primaryDark = Color(0xff1D4ED8);
  // static const primaryLight = Color(0xff60A5FA);
  static const primaryLighter = Color(0xffEFF6FF);
  static const bg = Color(0xffF8FAFC);
  static const surface = Color(0xffFFFFFF);
  // static const surfaceTint = Color(0xffF1F5F9);
  static const textDark = Color(0xff0F172A);
  static const textMuted = Color(0xff64748B);
  static const textLight = Color(0xff94A3B8);
  // static const danger = Color(0xffEF4444);
  // static const dangerLight = Color(0xffFEF2F2);
  static const success = Color(0xff10B981);
}

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String _fullName = "John Doe";
  String _email = "";
  // ignore: unused_field
  String? _profilePicture;
  // ignore: unused_field
  int? _userId;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadUser();
  }

  Future<void> _loadUser() async {
    final id = await UserSession.getUserId();
    if (id == null) {
      if (mounted) setState(() => _isLoading = false);
      return;
    }

    try {
      var res = await http.post(
        Uri.parse(
          'https://devtechnical.com/NewApp/medical%20booking%20app/getprofile.php',
        ),
        body: {"id": id.toString()},
      );
      var result = jsonDecode(res.body);

      if (result['error'] == null && mounted) {
        setState(() {
          _userId = id;
          _fullName = result['name'] ?? _fullName;
          _email = result['email'] ?? '';
          _profilePicture = result['picture'];
        });
      }
    } catch (e) {
      // Keep whatever was already shown if the call fails.
    }

    if (mounted) setState(() => _isLoading = false);
  }

  Future<void> _openEditProfile() async {
    final updated = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const EditProfileScreen()),
    );

    if (updated == true) {
      _loadUser();
    }
  }

  @override
  Widget build(BuildContext context) {
    List doctors = [];

    return Scaffold(
      backgroundColor: _Palette.bg,
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(color: _Palette.primary),
            )
          : SafeArea(
              bottom: false,
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _buildHeader(),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 32),
                          _sectionLabel("Account"),
                          const SizedBox(height: 12),
                          _groupCard([
                            _tile(
                              icon: Icons.person_outline_rounded,
                              title: "Edit Profile",
                              subtitle: "Name, photo & personal info",
                              onTap: _openEditProfile,
                            ),
                            _tile(
                              icon: Icons.favorite_border_rounded,
                              title: "Favorites",
                              subtitle: "Your saved doctors",
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        FavoriteScreen(doctors: doctors),
                                  ),
                                );
                              },
                            ),
                            _tile(
                              icon: Icons.account_balance_wallet_outlined,
                              title: "Payment Method",
                              subtitle: "Cards & billing details",
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const PaymentMethodScreen(),
                                  ),
                                );
                              },
                              isLast: true,
                            ),
                          ]),
                          const SizedBox(height: 28),
                          _sectionLabel("General"),
                          const SizedBox(height: 12),
                          _groupCard([
                            _tile(
                              icon: Icons.lock_outline_rounded,
                              title: "Privacy Policy",
                              subtitle: "How we protect your data",
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const PrivacyPolicyScreen(),
                                  ),
                                );
                              },
                            ),
                            _tile(
                              icon: Icons.settings_outlined,
                              title: "Settings",
                              subtitle: "App preferences",
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const SettingsScreen(),
                                  ),
                                );
                              },
                            ),
                            _tile(
                              icon: Icons.help_outline_rounded,
                              title: "Help Center",
                              subtitle: "FAQs & support",
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const HelpCenterScreen(),
                                  ),
                                );
                              },
                              isLast: true,
                            ),
                          ]),
                          const SizedBox(height: 28),
                          _buildLogoutButton(),
                          const SizedBox(height: 12),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 12, 24, 40),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [_Palette.primaryDark, _Palette.primary],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(32),
          bottomRight: Radius.circular(32),
        ),
        boxShadow: [
          BoxShadow(
            color: _Palette.primary.withOpacity(0.3),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Container(
                  height: 44,
                  width: 44,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Icon(
                    Icons.arrow_back_ios_new_rounded,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
              ),
              Text(
                "Profile",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 18,
                  letterSpacing: -0.3,
                ),
              ),
              GestureDetector(
                onTap: _openEditProfile,
                child: Container(
                  height: 44,
                  width: 44,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Icon(
                    Icons.edit_rounded,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 28),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _fullName,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  Icon(
                    Icons.email_rounded,
                    color: Colors.white.withOpacity(0.6),
                    size: 16,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    _email.isNotEmpty ? _email : "No email set",
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.8),
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      letterSpacing: -0.2,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: _Palette.success.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      height: 6,
                      width: 6,
                      decoration: const BoxDecoration(
                        color: _Palette.success,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      "Active",
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.9),
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _sectionLabel(String text) {
    return Text(
      text.toUpperCase(),
      style: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w700,
        color: _Palette.textMuted,
        letterSpacing: 0.8,
      ),
    );
  }

  Widget _groupCard(List<Widget> tiles) {
    return Container(
      decoration: BoxDecoration(
        color: _Palette.surface,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: _Palette.primary.withOpacity(0.04),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(children: tiles),
    );
  }

  Widget _tile({
    required IconData icon,
    required String title,
    required String subtitle,
    VoidCallback? onTap,
    bool isLast = false,
  }) {
    return Column(
      children: [
        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(20),
            splashColor: _Palette.primary.withOpacity(0.05),
            highlightColor: _Palette.primary.withOpacity(0.02),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  Container(
                    height: 46,
                    width: 46,
                    decoration: BoxDecoration(
                      color: _Palette.primaryLighter,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(icon, color: _Palette.primary, size: 22),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: _Palette.textDark,
                            letterSpacing: -0.2,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          subtitle,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: _Palette.textMuted,
                            letterSpacing: -0.1,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 16,
                    color: _Palette.textLight,
                  ),
                ],
              ),
            ),
          ),
        ),
        if (!isLast)
          Padding(
            padding: const EdgeInsets.only(left: 78),
            child: Divider(
              height: 1,
              thickness: 1,
              color: Colors.grey.shade100,
            ),
          ),
      ],
    );
  }

  Widget _buildLogoutButton() {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const LogoutScreen()),
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: _Palette.primaryLighter,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: _Palette.primary.withOpacity(0.15)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.logout_rounded, color: _Palette.primary, size: 20),
            const SizedBox(width: 10),
            Text(
              "Log Out",
              style: TextStyle(
                color: _Palette.primary,
                fontWeight: FontWeight.w700,
                fontSize: 15,
                letterSpacing: -0.2,
              ),
            ),
            const SizedBox(width: 4),
            Icon(
              Icons.arrow_forward_rounded,
              color: _Palette.primary,
              size: 16,
            ),
          ],
        ),
      ),
    );
  }
}
