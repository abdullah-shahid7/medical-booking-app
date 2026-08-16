import 'package:flutter/material.dart';
import '../doctor/doctor_model.dart';
import 'appointment_screen_2.dart';

class AppointmentScreen1 extends StatefulWidget {
  final DoctorModel doctor;

  const AppointmentScreen1({super.key, required this.doctor});

  @override
  State<AppointmentScreen1> createState() => _AppointmentScreen1State();
}

class _AppointmentScreen1State extends State<AppointmentScreen1> {
  static const Color primary = Color(0xff2158E8);
  static const Color primaryDark = Color(0xff123B9E);
  static const Color primaryLight = Color(0xff5C8DFF);
  static const Color bg = Color(0xffF3F6FD);
  static const Color surfaceTint = Color(0xffEDF2FE);
  static const Color textDark = Color(0xff10192E);
  static const Color textMuted = Color(0xff6B7A99);
  static const Color danger = Color(0xffFF5A6E);

  late DateTime displayedMonth;
  late DateTime selectedDate;
  late bool isFavorite;

  static const List<String> weekdayLabels = [
    'MON',
    'TUE',
    'WED',
    'THU',
    'FRI',
    'SAT',
    'SUN',
  ];

  static const List<String> monthNames = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];

  @override
  void initState() {
    super.initState();
    displayedMonth = DateTime(2026, 7, 1);
    selectedDate = DateTime(2026, 7, 1);
    isFavorite = widget.doctor.isFavorite;
  }

  void goToPreviousMonth() {
    setState(() {
      displayedMonth = DateTime(
        displayedMonth.year,
        displayedMonth.month - 1,
        1,
      );
    });
  }

  void goToNextMonth() {
    setState(() {
      displayedMonth = DateTime(
        displayedMonth.year,
        displayedMonth.month + 1,
        1,
      );
    });
  }

  void selectDate(DateTime date) {
    setState(() {
      selectedDate = date;
    });
  }

  int daysInMonth(DateTime month) {
    return DateTime(month.year, month.month + 1, 0).day;
  }

  int leadingBlanks(DateTime month) {
    return DateTime(month.year, month.month, 1).weekday - 1;
  }

  void goToNextScreen() {
    Navigator.push(
      context,
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 350),
        pageBuilder: (context, animation, secondaryAnimation) =>
            AppointmentScreen2(
              doctor: widget.doctor,
              selectedDate: selectedDate,
            ),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return SlideTransition(
            position: Tween<Offset>(begin: const Offset(1, 0), end: Offset.zero)
                .animate(
                  CurvedAnimation(
                    parent: animation,
                    curve: Curves.easeOutCubic,
                  ),
                ),
            child: child,
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final total = daysInMonth(displayedMonth);
    final blanks = leadingBlanks(displayedMonth);

    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _roundIconButton(
                    Icons.arrow_back_ios_new_rounded,
                    onTap: () => Navigator.pop(context),
                  ),
                  Column(
                    children: [
                      Text(
                        'Schedule Appointment',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: textDark,
                          letterSpacing: -0.2,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Step 1 of 2',
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w600,
                          color: textMuted,
                        ),
                      ),
                    ],
                  ),
                  _roundIconButton(
                    isFavorite
                        ? Icons.favorite_rounded
                        : Icons.favorite_border_rounded,
                    color: isFavorite ? danger : primary,
                    onTap: () => setState(() => isFavorite = !isFavorite),
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _doctorSummaryCard(),
                    const SizedBox(height: 22),
                    const Text(
                      "Select a Date",
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: textDark,
                        letterSpacing: -0.2,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      "Pick a day that works best for your visit",
                      style: TextStyle(fontSize: 12.5, color: textMuted),
                    ),
                    const SizedBox(height: 14),
                    _calendarCard(total, blanks),
                    const SizedBox(height: 26),
                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(17),
                          gradient: const LinearGradient(
                            colors: [primaryDark, primary],
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: primary.withOpacity(0.32),
                              blurRadius: 18,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: ElevatedButton(
                          onPressed: goToNextScreen,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.transparent,
                            shadowColor: Colors.transparent,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(17),
                            ),
                          ),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'Continue',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 15.5,
                                  letterSpacing: 0.2,
                                ),
                              ),
                              SizedBox(width: 8),
                              Icon(
                                Icons.arrow_forward_rounded,
                                color: Colors.white,
                                size: 18,
                              ),
                            ],
                          ),
                        ),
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

  Widget _roundIconButton(IconData icon, {Color? color, VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 42,
        width: 42,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: primary.withOpacity(0.08),
              blurRadius: 14,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Icon(icon, color: color ?? primary, size: 18),
      ),
    );
  }

  Widget _doctorSummaryCard() {
    final doctor = widget.doctor;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(26),
        boxShadow: [
          BoxShadow(
            color: primary.withOpacity(0.08),
            blurRadius: 24,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(3.5),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(colors: [primary, primaryLight]),
            ),
            child: ClipOval(
              child: doctor.image != null && doctor.image!.trim().isNotEmpty
                  ? Image.network(
                      doctor.image!,
                      height: 92,
                      width: 92,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Container(
                        height: 92,
                        width: 92,
                        color: surfaceTint,
                        child: const Icon(
                          Icons.person,
                          color: primary,
                          size: 32,
                        ),
                      ),
                    )
                  : Container(
                      height: 92,
                      width: 92,
                      color: surfaceTint,
                      child: const Icon(Icons.person, color: primary, size: 32),
                    ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            doctor.name,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: textDark,
              letterSpacing: -0.2,
            ),
          ),
          const SizedBox(height: 6),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
            decoration: BoxDecoration(
              color: surfaceTint,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              doctor.specialization,
              style: const TextStyle(
                fontSize: 12.5,
                color: primary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: _stat(
                  Icons.star_rounded,
                  const Color(0xffFFC94A),
                  doctor.rating.toString(),
                  'Rating',
                ),
              ),
              _divider(),
              Expanded(
                child: _stat(
                  Icons.chat_bubble_rounded,
                  primary,
                  doctor.reviewsCount.toString(),
                  'Reviews',
                ),
              ),
              _divider(),
              Expanded(
                child: _stat(
                  Icons.workspace_premium_rounded,
                  primary,
                  doctor.experienceYears.toString(),
                  'Years',
                ),
              ),
            ],
          ),
          if ((doctor.hospital ?? '').isNotEmpty ||
              (doctor.fee ?? '').isNotEmpty) ...[
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 13),
              decoration: BoxDecoration(
                color: surfaceTint,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  if ((doctor.hospital ?? '').isNotEmpty)
                    Expanded(
                      child: Row(
                        children: [
                          const Icon(
                            Icons.local_hospital_rounded,
                            color: primary,
                            size: 16,
                          ),
                          const SizedBox(width: 7),
                          Expanded(
                            child: Text(
                              doctor.hospital!,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: textDark,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  if ((doctor.fee ?? '').isNotEmpty)
                    Row(
                      children: [
                        const Icon(
                          Icons.payments_rounded,
                          color: primary,
                          size: 16,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          doctor.fee!,
                          style: const TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w800,
                            color: textDark,
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ],
          if ((doctor.focusDescription ?? '').isNotEmpty) ...[
            const SizedBox(height: 14),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [primaryDark, primary],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(17),
                boxShadow: [
                  BoxShadow(
                    color: primary.withOpacity(0.25),
                    blurRadius: 14,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: RichText(
                text: TextSpan(
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12.5,
                    height: 1.55,
                  ),
                  children: [
                    const TextSpan(
                      text: 'Focus: ',
                      style: TextStyle(fontWeight: FontWeight.w800),
                    ),
                    TextSpan(text: doctor.focusDescription),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _divider() {
    return Container(height: 34, width: 1, color: surfaceTint);
  }

  Widget _stat(IconData icon, Color color, String value, String label) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(7),
          decoration: BoxDecoration(
            color: color.withOpacity(0.12),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: color, size: 17),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(
            fontSize: 13.5,
            fontWeight: FontWeight.w800,
            color: textDark,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: TextStyle(
            fontSize: 10.5,
            color: textMuted,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _calendarCard(int total, int blanks) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(26),
        boxShadow: [
          BoxShadow(
            color: primary.withOpacity(0.08),
            blurRadius: 24,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: goToPreviousMonth,
                child: Container(
                  height: 36,
                  width: 36,
                  decoration: BoxDecoration(
                    color: surfaceTint,
                    borderRadius: BorderRadius.circular(11),
                  ),
                  child: const Icon(
                    Icons.chevron_left_rounded,
                    color: primary,
                    size: 22,
                  ),
                ),
              ),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 250),
                child: Text(
                  '${monthNames[displayedMonth.month - 1]} ${displayedMonth.year}',
                  key: ValueKey(
                    '${displayedMonth.month}-${displayedMonth.year}',
                  ),
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: textDark,
                    letterSpacing: -0.2,
                  ),
                ),
              ),
              GestureDetector(
                onTap: goToNextMonth,
                child: Container(
                  height: 36,
                  width: 36,
                  decoration: BoxDecoration(
                    color: surfaceTint,
                    borderRadius: BorderRadius.circular(11),
                  ),
                  child: const Icon(
                    Icons.chevron_right_rounded,
                    color: primary,
                    size: 22,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: weekdayLabels
                .map(
                  (d) => Expanded(
                    child: Center(
                      child: Text(
                        d,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: textMuted,
                          letterSpacing: 0.3,
                        ),
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 12),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 250),
            child: GridView.builder(
              key: ValueKey(
                '${displayedMonth.month}-${displayedMonth.year}-grid',
              ),
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 7,
                childAspectRatio: 1,
              ),
              itemCount: blanks + total,
              itemBuilder: (context, index) {
                if (index < blanks) return const SizedBox();

                final day = index - blanks + 1;
                final date = DateTime(
                  displayedMonth.year,
                  displayedMonth.month,
                  day,
                );
                final isSelected =
                    date.year == selectedDate.year &&
                    date.month == selectedDate.month &&
                    date.day == selectedDate.day;

                return Padding(
                  padding: const EdgeInsets.all(3),
                  child: GestureDetector(
                    onTap: () => selectDate(date),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        gradient: isSelected
                            ? const LinearGradient(
                                colors: [primaryDark, primary],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              )
                            : null,
                        color: isSelected ? null : Colors.transparent,
                        shape: BoxShape.circle,
                        boxShadow: isSelected
                            ? [
                                BoxShadow(
                                  color: primary.withOpacity(0.35),
                                  blurRadius: 10,
                                  offset: const Offset(0, 4),
                                ),
                              ]
                            : [],
                      ),
                      child: Text(
                        '$day',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: isSelected
                              ? FontWeight.w800
                              : FontWeight.w500,
                          color: isSelected ? Colors.white : textDark,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
