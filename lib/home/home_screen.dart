import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../profile/profile_screen.dart';
import 'favorite_screen.dart';
import '../profile/settings_screen.dart';
import '../doctor/doctor_profile_screen.dart';
import '../support/chat_bot_screen.dart';
import '../data/user_session.dart';

class _Palette {
  static const primary = Color(0xff2158E8);
  static const primaryDark = Color(0xff123B9E);
  static const primaryLight = Color(0xff5C8DFF);
  // static const accent = Color(0xff00C2A8);
  static const bg = Color(0xffF3F6FD);
  static const surface = Color(0xffFFFFFF);
  static const surfaceTint = Color(0xffEDF2FE);
  static const textDark = Color(0xff10192E);
  static const textMuted = Color(0xff6B7A99);
  static const danger = Color(0xffFF5A6E);
  static const star = Color(0xffFFC94A);
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String userName = "Welcome";
  String? userPicture;
  int? userId;

  int selectedDate = 9;

  List doctors = [];
  bool isLoading = true;

  Future getDoctors() async {
    try {
      var res = await http.post(
        Uri.parse(
          'https://devtechnical.com/NewApp/medical%20booking%20app/getdoctor.php',
        ),
      );
      var result = jsonDecode(res.body);
      setState(() {
        doctors = result;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
      });
    }
  }

  // Fetches the logged-in user's current name/picture from the server so
  // Home always reflects the latest Edit Profile changes.
  Future loadUserProfile() async {
    final id = await UserSession.getUserId();
    if (id == null) return;

    try {
      var res = await http.post(
        Uri.parse(
          'https://devtechnical.com/NewApp/medical%20booking%20app/getprofile.php',
        ),
        body: {"id": id.toString()},
      );
      var result = jsonDecode(res.body);

      if (result['error'] == null) {
        setState(() {
          userId = id;
          userName = result['name'] ?? userName;
          userPicture = result['picture'];
        });
      }
    } catch (e) {
      // Keep whatever was already showing if this call fails.
    }
  }

  @override
  void initState() {
    getDoctors();
    loadUserProfile();
    super.initState();
  }

  void toggleFavorite(int index) {
    setState(() {
      doctors[index]['is_favorite'] =
          !(doctors[index]['is_favorite'] == true ||
              doctors[index]['is_favorite'] == 1);
    });
  }

  @override
  Widget build(BuildContext context) {
    List favorites = doctors
        .where((e) => e['is_favorite'] == true || e['is_favorite'] == 1)
        .toList();

    return Scaffold(
      backgroundColor: _Palette.bg,
      body: SafeArea(
        bottom: false,
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(child: _buildHeader(context)),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20),
                    _buildAskAiBar(context),
                    const SizedBox(height: 30),
                    _buildSectionHeader(
                      title: "Book a Doctor",
                      subtitle: "Choose a day that works for you",
                      trailing: _buildFavoritePill(context, favorites),
                    ),
                    const SizedBox(height: 16),
                    _buildDateSelector(),
                    const SizedBox(height: 30),
                    const Text(
                      "Available Doctors",
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.w800,
                        color: _Palette.textDark,
                        letterSpacing: -0.2,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      doctors.isEmpty
                          ? "Finding specialists near you"
                          : "${doctors.length} specialists ready to help",
                      style: const TextStyle(
                        fontSize: 13,
                        color: _Palette.textMuted,
                      ),
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),
            _buildDoctorList(),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------
  // Header — gradient hero banner with rounded base, avatar + greeting.
  // ---------------------------------------------------------------------
  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [_Palette.primaryDark, _Palette.primary],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(32),
          bottomRight: Radius.circular(32),
        ),
        boxShadow: [
          BoxShadow(
            color: Color(0x332158E8),
            blurRadius: 24,
            offset: Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ProfileScreen(),
                    ),
                  ).then((_) => loadUserProfile());
                },
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(2.5),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.white.withOpacity(0.85),
                          width: 1.6,
                        ),
                      ),
                      child: CircleAvatar(
                        radius: 24,
                        backgroundColor: Colors.white,
                        backgroundImage:
                            (userPicture != null && userPicture!.isNotEmpty)
                            ? NetworkImage(userPicture!)
                            : null,
                        child: (userPicture == null || userPicture!.isEmpty)
                            ? const Icon(
                                Icons.person,
                                size: 26,
                                color: _Palette.primary,
                              )
                            : null,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Hi, Welcome Back 👋",
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.75),
                            fontSize: 12.5,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          userName,
                          style: const TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                            letterSpacing: -0.2,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Row(
                children: [
                  _headerIconButton(
                    icon: Icons.notifications_none_rounded,
                    onTap: () {},
                  ),
                  const SizedBox(width: 10),
                  _headerIconButton(
                    icon: Icons.settings_outlined,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SettingsScreen(),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 22),
          Row(
            children: [
              _heroStat(
                icon: Icons.local_hospital_rounded,
                label: "Trusted Care",
              ),
              const SizedBox(width: 10),
              _heroStat(
                icon: Icons.verified_rounded,
                label: "Verified Doctors",
              ),
              const SizedBox(width: 10),
              _heroStat(icon: Icons.bolt_rounded, label: "Fast Booking"),
            ],
          ),
        ],
      ),
    );
  }

  Widget _headerIconButton({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 42,
        width: 42,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.16),
          borderRadius: BorderRadius.circular(13),
          border: Border.all(color: Colors.white.withOpacity(0.18)),
        ),
        child: Icon(icon, size: 21, color: Colors.white),
      ),
    );
  }

  Widget _heroStat({required IconData icon, required String label}) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 9, horizontal: 8),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.12),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          children: [
            Icon(icon, size: 16, color: Colors.white),
            const SizedBox(height: 4),
            Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 10.5,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------
  // Ask AI search bar — sits comfortably below the header, no clipping.
  // ---------------------------------------------------------------------
  Widget _buildAskAiBar(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const ChatBotScreen()),
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          color: _Palette.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: _Palette.surfaceTint, width: 1),
          boxShadow: [
            BoxShadow(
              color: _Palette.primary.withOpacity(0.12),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              height: 40,
              width: 40,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [_Palette.primary, _Palette.primaryLight],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(13),
                boxShadow: [
                  BoxShadow(
                    color: _Palette.primary.withOpacity(0.3),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Icon(
                Icons.auto_awesome_rounded,
                color: Colors.white,
                size: 19,
              ),
            ),
            const SizedBox(width: 13),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Ask AI about your health",
                    style: TextStyle(
                      color: _Palette.textDark,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    "Get instant, personalized answers",
                    style: TextStyle(
                      color: _Palette.textMuted,
                      fontSize: 11.5,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: _Palette.surfaceTint,
                borderRadius: BorderRadius.circular(11),
              ),
              child: const Icon(
                Icons.arrow_forward_ios_rounded,
                size: 12,
                color: _Palette.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader({
    required String title,
    String? subtitle,
    Widget? trailing,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.w800,
                color: _Palette.textDark,
                letterSpacing: -0.2,
              ),
            ),
            if (subtitle != null) ...[
              const SizedBox(height: 3),
              Text(
                subtitle,
                style: const TextStyle(
                  fontSize: 12.5,
                  color: _Palette.textMuted,
                ),
              ),
            ],
          ],
        ),
        ?trailing,
      ],
    );
  }

  Widget _buildFavoritePill(BuildContext context, List favorites) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => FavoriteScreen(doctors: favorites),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [_Palette.primary, _Palette.primaryLight],
          ),
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: _Palette.primary.withOpacity(0.28),
              blurRadius: 12,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.favorite_rounded, color: Colors.white, size: 15),
            SizedBox(width: 6),
            Text(
              "Favorites",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
                fontSize: 12.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------
  // Date selector — day names only, evenly distributed, balanced padding.
  // ---------------------------------------------------------------------
  Widget _buildDateSelector() {
    const labels = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat"];

    return Row(
      children: List.generate(labels.length, (index) {
        int date = 9 + index;
        bool active = selectedDate == date;

        return Expanded(
          child: Padding(
            padding: EdgeInsets.only(right: index == labels.length - 1 ? 0 : 8),
            child: GestureDetector(
              onTap: () => setState(() => selectedDate = date),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                height: 64,
                decoration: BoxDecoration(
                  gradient: active
                      ? const LinearGradient(
                          colors: [_Palette.primary, _Palette.primaryLight],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        )
                      : null,
                  color: active ? null : _Palette.surface,
                  borderRadius: BorderRadius.circular(16),
                  border: active
                      ? null
                      : Border.all(color: _Palette.surfaceTint, width: 1),
                  boxShadow: [
                    BoxShadow(
                      color: active
                          ? _Palette.primary.withOpacity(0.32)
                          : Colors.black.withOpacity(0.03),
                      blurRadius: active ? 16 : 8,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      labels[index],
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: active ? Colors.white : _Palette.textDark,
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Container(
                      height: 4,
                      width: 4,
                      decoration: BoxDecoration(
                        color: active ? Colors.white : Colors.transparent,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      }),
    );
  }

  // ---------------------------------------------------------------------
  // Doctor list — premium blue-themed cards.
  // ---------------------------------------------------------------------
  Widget _buildDoctorList() {
    if (isLoading) {
      return const SliverFillRemaining(
        hasScrollBody: false,
        child: Center(
          child: CircularProgressIndicator(color: _Palette.primary),
        ),
      );
    }

    if (doctors.isEmpty) {
      return const SliverFillRemaining(
        hasScrollBody: false,
        child: Center(
          child: Text(
            "No doctors found",
            style: TextStyle(color: _Palette.textMuted, fontSize: 14),
          ),
        ),
      );
    }

    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      sliver: SliverList(
        delegate: SliverChildBuilderDelegate((context, index) {
          var doctor = doctors[index];
          bool fav =
              doctor['is_favorite'] == true || doctor['is_favorite'] == 1;

          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DoctorProfileScreen(
                    doctorId: int.parse(doctor['id'].toString()),
                  ),
                ),
              ).then((_) => setState(() {}));
            },
            child: Container(
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [_Palette.primaryDark, _Palette.primary],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: _Palette.primary.withOpacity(0.28),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(3),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withOpacity(0.9),
                        ),
                        child: CircleAvatar(
                          radius: 32,
                          backgroundColor: Colors.white,
                          backgroundImage: doctor['image'] != null
                              ? NetworkImage(doctor['image'])
                              : null,
                          child: doctor['image'] == null
                              ? const Icon(
                                  Icons.person,
                                  color: _Palette.primary,
                                  size: 30,
                                )
                              : null,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              doctor['name'] ?? '',
                              style: const TextStyle(
                                fontWeight: FontWeight.w800,
                                fontSize: 16,
                                color: Colors.white,
                                letterSpacing: -0.2,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 6),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.16),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                doctor['specialization'] ?? '',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            const SizedBox(height: 10),
                            Row(
                              children: [
                                const Icon(
                                  Icons.star_rounded,
                                  size: 17,
                                  color: _Palette.star,
                                ),
                                const SizedBox(width: 3),
                                Text(
                                  doctor['rating'].toString(),
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w800,
                                    fontSize: 12.5,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  "rating",
                                  style: TextStyle(
                                    fontSize: 11.5,
                                    color: Colors.white.withOpacity(0.7),
                                  ),
                                ),
                                if (doctor['experience'] != null) ...[
                                  const SizedBox(width: 12),
                                  Container(
                                    height: 3,
                                    width: 3,
                                    decoration: BoxDecoration(
                                      color: Colors.white.withOpacity(0.5),
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Icon(
                                    Icons.work_history_rounded,
                                    size: 14,
                                    color: Colors.white.withOpacity(0.85),
                                  ),
                                  const SizedBox(width: 3),
                                  Text(
                                    "${doctor['experience']} yrs",
                                    style: TextStyle(
                                      fontSize: 11.5,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.white.withOpacity(0.85),
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ],
                        ),
                      ),
                      GestureDetector(
                        onTap: () => toggleFavorite(index),
                        child: Container(
                          padding: const EdgeInsets.all(9),
                          decoration: BoxDecoration(
                            color: fav
                                ? Colors.white
                                : Colors.white.withOpacity(0.16),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            fav
                                ? Icons.favorite_rounded
                                : Icons.favorite_border_rounded,
                            color: fav ? _Palette.danger : Colors.white,
                            size: 19,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Container(height: 1, color: Colors.white.withOpacity(0.14)),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Icon(
                        Icons.event_available_rounded,
                        size: 15,
                        color: Colors.white.withOpacity(0.85),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        doctor['availability'] ?? "Available today",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Colors.white.withOpacity(0.9),
                        ),
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 9,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              "Book Now",
                              style: TextStyle(
                                color: _Palette.primary,
                                fontWeight: FontWeight.w800,
                                fontSize: 12,
                              ),
                            ),
                            SizedBox(width: 5),
                            Icon(
                              Icons.arrow_forward_rounded,
                              size: 14,
                              color: _Palette.primary,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        }, childCount: doctors.length),
      ),
    );
  }
}
