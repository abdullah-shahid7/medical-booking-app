import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'login_screen.dart';
import '../profile/profile_image_picker.dart';
import '../data/medical_ui_kit.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  bool hidePassword = true;
  bool isLoading = false;
  File? pickedImage;

  TextEditingController nameController = TextEditingController();
  TextEditingController dobController = TextEditingController();
  TextEditingController mobileController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  Future _pickImage() async {
    final file = await showProfileImagePicker(context);
    if (file != null) {
      setState(() => pickedImage = file);
    }
  }

  // ---------------------------------------------------------------
  // Unchanged: same multipart endpoint, same fields, same
  // success/error handling as your original insertSignup(). Only the
  // screen around it was redesigned.
  // ---------------------------------------------------------------
  Future insertSignup() async {
    if (nameController.text.trim().isEmpty ||
        emailController.text.trim().isEmpty ||
        passwordController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Name, email and password are required")),
      );
      return;
    }

    setState(() => isLoading = true);

    try {
      // Multipart request so the profile picture (if picked) goes up
      // together with the rest of the signup fields in one call.
      var request = http.MultipartRequest(
        "POST",
        Uri.parse(
          "https://devtechnical.com/NewApp/medical%20booking%20app/insertsignup.php",
        ),
      );

      request.fields['name'] = nameController.text.trim();
      request.fields['dateofbirth'] = dobController.text.trim();
      request.fields['mobilenumber'] = mobileController.text.trim();
      request.fields['email'] = emailController.text.trim();
      request.fields['password'] = passwordController.text.trim();

      if (pickedImage != null) {
        request.files.add(
          await http.MultipartFile.fromPath('picture', pickedImage!.path),
        );
      }

      var streamedResponse = await request.send();
      var res = await http.Response.fromStream(streamedResponse);
      var result = jsonDecode(res.body);

      if (!mounted) return;

      if (result['success'] == true) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Account Created Successfully")),
        );

        Navigator.pushReplacement(
          context,
          FadeSlideRoute(page: const LoginScreen()),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(result['message'] ?? "Signup failed")),
        );
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Something went wrong. Try again.")),
      );
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  void _goToLogin() {
    Navigator.pushReplacement(
      context,
      FadeSlideRoute(page: const LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: EntranceAnimator(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  const MedicalCurvedHeader(
                    height: 220,
                    badgeIcon: Icons.medical_services_rounded,
                  ),
                  SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.only(left: 20, top: 10),
                      child: GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          height: 42,
                          width: 42,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.18),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.arrow_back_ios_new,
                            size: 18,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              Center(
                child: Transform.translate(
                  offset: const Offset(0, -46),
                  child: GestureDetector(
                    onTap: _pickImage,
                    child: Stack(
                      children: [
                        CircleAvatar(
                          radius: 46,
                          backgroundColor: AppColors.chipBg,
                          backgroundImage: pickedImage != null
                              ? FileImage(pickedImage!)
                              : null,
                          child: pickedImage == null
                              ? const Icon(
                                  Icons.person,
                                  size: 50,
                                  color: AppColors.primary,
                                )
                              : null,
                        ),
                        Positioned(
                          right: 0,
                          bottom: 0,
                          child: Container(
                            height: 30,
                            width: 30,
                            decoration: const BoxDecoration(
                              color: AppColors.primary,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.camera_alt,
                              size: 15,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: Transform.translate(
                  offset: const Offset(0, -30),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Create Your Account",
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textDark,
                        ),
                      ),

                      const SizedBox(height: 8),

                      const Text(
                        "Book doctors faster and smarter —\n"
                        "set up your profile to get started.",
                        style: TextStyle(
                          color: AppColors.textMuted,
                          fontSize: 13,
                          height: 1.5,
                        ),
                      ),

                      const SizedBox(height: 28),

                      LabeledField(
                        label: "Full Name",
                        hint: "Enter your name",
                        controller: nameController,
                        prefixIcon: const Icon(
                          Icons.person_outline_rounded,
                          color: AppColors.primary,
                          size: 20,
                        ),
                      ),

                      LabeledField(
                        label: "Date Of Birth",
                        hint: "DD / MM / YYYY",
                        controller: dobController,
                        prefixIcon: const Icon(
                          Icons.calendar_month_outlined,
                          color: AppColors.primary,
                          size: 20,
                        ),
                      ),

                      LabeledField(
                        label: "Mobile Number",
                        hint: "0300 0000000",
                        controller: mobileController,
                        keyboardType: TextInputType.phone,
                        prefixIcon: const Icon(
                          Icons.phone_outlined,
                          color: AppColors.primary,
                          size: 20,
                        ),
                      ),

                      LabeledField(
                        label: "Email Address",
                        hint: "example@gmail.com",
                        controller: emailController,
                        keyboardType: TextInputType.emailAddress,
                        prefixIcon: const Icon(
                          Icons.mail_outline_rounded,
                          color: AppColors.primary,
                          size: 20,
                        ),
                      ),

                      Text(
                        "Password",
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textLabel,
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: passwordController,
                        obscureText: hidePassword,
                        decoration: InputDecoration(
                          hintText: "************",
                          hintStyle: const TextStyle(
                            color: AppColors.textMuted,
                            fontSize: 14,
                          ),
                          filled: true,
                          fillColor: AppColors.fieldFill,
                          prefixIcon: const Icon(
                            Icons.lock_outline_rounded,
                            color: AppColors.primary,
                            size: 20,
                          ),
                          suffixIcon: IconButton(
                            icon: Icon(
                              hidePassword
                                  ? Icons.visibility_off_outlined
                                  : Icons.visibility_outlined,
                              color: AppColors.textMuted,
                            ),
                            onPressed: () {
                              setState(() {
                                hidePassword = !hidePassword;
                              });
                            },
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: BorderSide.none,
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            vertical: 16,
                          ),
                        ),
                      ),

                      const SizedBox(height: 30),

                      AnimatedPrimaryButton(
                        label: "Sign Up",
                        isLoading: isLoading,
                        onPressed: isLoading ? null : insertSignup,
                      ),

                      const SizedBox(height: 25),

                      Center(
                        child: GestureDetector(
                          onTap: _goToLogin,
                          child: const Text(
                            "Already have an account? Log In",
                            style: TextStyle(
                              color: AppColors.primary,
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 35),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
