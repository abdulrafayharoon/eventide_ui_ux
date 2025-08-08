
import 'package:eventide_ui_ux/Screens%20/sign_in_screen.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:iconify_flutter/icons/teenyicons.dart';
import 'package:iconify_flutter/iconify_flutter.dart';

void main() => runApp(const MaterialApp(home: SignUpScreen()));

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  static const Color bgColor = Color(0xFF031442);
  static const Color fieldColor = Color.fromRGBO(36, 49, 84, 0.55);
  static const Color borderColor = Colors.orange;
  static const Color textColor = Colors.white;


  InputDecoration _inputDecoration(String hint, dynamic icon, {bool isPassword = false}) {
    return InputDecoration(
      filled: true,
      fillColor: fieldColor,
      prefixIcon: icon is IconData
          ? Icon(icon, color: Colors.white)
          : Padding(
        padding: const EdgeInsets.all(12.0),
        child: icon,
      ),
      hintText: hint,
      hintStyle: const TextStyle(color: Colors.white),
      suffixIcon: isPassword
          ? const Icon(Icons.visibility_outlined, color: Colors.white70)
          : null,
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(color: borderColor),
        borderRadius: BorderRadius.circular(14),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(color: borderColor),
        borderRadius: BorderRadius.circular(13.803),
      ),
    );
  }


  Widget _buildSocialIcon({required String iconPath, required Gradient gradient, required Color shadowColor}) {
    return Container(
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: gradient,
        boxShadow: [
          BoxShadow(
            color: shadowColor,
            blurRadius: 20,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Image.asset(iconPath),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> _socialButtons = [
      {
        "gradient": const RadialGradient(
          center: Alignment(0.0, -0.5),
          radius: 0.8,
          colors: [Color(0xFF4363B8), Color(0xFF054AFF)],
        ),
        "shadowColor": Color.fromRGBO(25, 82, 233, 0.4),
        "icon": 'assets/icons/facebook.png',
      },
      {
        "gradient": const RadialGradient(
          center: Alignment(0.0, -0.5),
          radius: 0.8,
          colors: [Color(0xFFB94B39), Color(0xFFD21E00)],
        ),
        "shadowColor": Color.fromRGBO(199, 51, 27, 0.4),
        "icon": 'assets/icons/google.png',
      },
      {
        "gradient": const RadialGradient(
          center: Alignment(0.0, -0.5),
          radius: 0.8,
          colors: [Color(0xFF45A0E8), Color(0xFF008EFF)],
        ),
        "shadowColor": Color.fromRGBO(23, 148, 247, 0.4),
        "icon": 'assets/icons/twitter.png',
      },
      {
        "gradient": const RadialGradient(
          center: Alignment(0.0, -0.5),
          radius: 0.8,
          colors: [Color(0xFFDDE100), Color(0xFFE84610)],
        ),
        "shadowColor": Color.fromRGBO(199, 51, 27, 0.4),
        "icon": 'assets/icons/amazon.png',
      },
    ];

    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Sign Up",
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.w600, color: Colors.white)),
              const SizedBox(height: 6),
              const Text(
                "Register to Get Started.",
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.white,
                  fontWeight: FontWeight.normal,
                ),
              ),
              const SizedBox(height: 30),

              TextField(decoration: _inputDecoration("Name", Icons.person_outline)),
              const SizedBox(height: 16),
              TextField(decoration: _inputDecoration("Username Handle", Icons.star_border)),
              const SizedBox(height: 16),
              TextField(decoration: _inputDecoration("Email", Icons.email_outlined)),
              const SizedBox(height: 16),
              TextField(decoration: _inputDecoration("Confirm Email", Icons.mark_email_read_outlined)),
              const SizedBox(height: 16),
              TextField(
                decoration: _inputDecoration(
                  "Age        MM/DD/YYYY",
                  const Iconify(Teenyicons.plant_solid, color: Colors.white70, size: 20),
                ),
              ),

              const SizedBox(height: 16),
              TextField(decoration: _inputDecoration("Gender", Icons.person)),
              const SizedBox(height: 16),
              TextField(decoration: _inputDecoration("Country", Icons.flag_outlined)),
              const SizedBox(height: 16),
              TextField(decoration: _inputDecoration("Password", Icons.lock, isPassword: true), obscureText: true),
              const SizedBox(height: 16),
              TextField(decoration: _inputDecoration("Confirm Password", Icons.lock, isPassword: true), obscureText: true),

              const SizedBox(height: 32),
              Padding(
                padding: const EdgeInsets.only(top: 24),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          "OR",
                          style: TextStyle(color: Colors.white70),
                        ),
                        SizedBox(height: 4),
                        Text(
                          "Sign up with",
                          style: TextStyle(color: Colors.white54),
                        ),
                      ],
                    ),
                    const SizedBox(width: 12),
                    // Icon row
                    ..._socialButtons.map((button) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 6.0),
                        child: _buildSocialIcon(
                          iconPath: button['icon'],
                          gradient: button['gradient'],
                          shadowColor: button['shadowColor'],
                        ),
                      );
                    }).toList(),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () {
                    // Handle sign-up logic
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0431AA), // Use your Figma's orange color
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20), // Same as other fields
                    ),
                    elevation: 4, // Optional: for subtle shadow effect
                  ),
                  child: const Center(
                    child: Text(
                      "Sign Up",
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 16,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),



              const SizedBox(height: 40),

        Center(
        child: RichText(
        text: TextSpan(
          text: "Already have an account? ",
          style: const TextStyle(color: Colors.white70),
          children: [
            TextSpan(
              text: "Sign In",
              style: const TextStyle(
                color: Colors.amberAccent,
                decoration: TextDecoration.underline,
              ),
              recognizer: TapGestureRecognizer()
                ..onTap = () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => SignInPage()),
                  );
                },
            ),
          ],
        ),
      ),
    ),


    const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}