import 'package:booking_app/auth/sign_up_screen.dart';
import 'package:flutter/material.dart';
import 'login_screen.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,

        width: double.infinity,

        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topRight,

            end: Alignment.bottomLeft,

            colors: [Color(0xff2860F5), Color(0xffDCE6FF), Colors.white],
          ),
        ),

        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,

              children: [
                Image.asset(
                  "assets/logo.png",

                  height: 130,

                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(
                      Icons.image,

                      size: 130,

                      color: Color(0xff2860F5),
                    );
                  },
                ),

                const SizedBox(height: 20),

                const Text(
                  "Skin\nFirsts",

                  textAlign: TextAlign.center,

                  style: TextStyle(
                    color: Color(0xff2860F5),

                    fontSize: 45,

                    fontWeight: FontWeight.w300,

                    height: .8,
                  ),
                ),

                const SizedBox(height: 15),

                const Text(
                  "Dermatology Center",

                  style: TextStyle(
                    color: Color(0xff2860F5),

                    fontSize: 13,

                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 35),

                const Text(
                  "Healthy skin, healthy you.\n\n"
                  "We provide the best care for your skin\n"
                  "with advanced technology and\n"
                  "experienced dermatologists.",

                  textAlign: TextAlign.center,

                  style: TextStyle(
                    color: Colors.grey,

                    fontSize: 13,

                    height: 1.5,
                  ),
                ),

                const SizedBox(height: 45),

                SizedBox(
                  width: 280,

                  height: 55,

                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xff2860F5),

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),

                    onPressed: () {
                      Navigator.push(
                        context,

                        MaterialPageRoute(
                          builder: (context) => const LoginScreen(),
                        ),
                      );
                    },

                    child: const Text(
                      "Log In  →",

                      style: TextStyle(
                        color: Colors.white,

                        fontSize: 20,

                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                SizedBox(
                  width: 280,

                  height: 55,

                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(
                        color: Color(0xff2860F5),

                        width: 2,
                      ),

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),

                    onPressed: () {
                      Navigator.push(
                        context,

                        MaterialPageRoute(
                          builder: (context) => const SignUpScreen(),
                        ),
                      );
                    },

                    child: const Text(
                      "Sign Up  →",

                      style: TextStyle(
                        color: Color(0xff2860F5),

                        fontSize: 20,

                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
