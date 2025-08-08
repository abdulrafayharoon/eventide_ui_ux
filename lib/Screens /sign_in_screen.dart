import 'package:eventide_ui_ux/Screens%20/sign_up_screen.dart';
import 'package:flutter/material.dart';
import 'package:eventide_ui_ux/Screens/sign_in_screen.dart';

import 'forgot_password_screen.dart';

class SignInPage extends StatelessWidget {
  const SignInPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF031442),
      body: Stack(
        children: [
          // Main Title
          const Positioned(
            left: 24,
            top: 77,
            child: Text(
              "Sign In",
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 24,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),

          // Subtitle
          const Positioned(
            left: 24,
            top: 111,
            child: SizedBox(
              width: 332,
              child: Text(
                "Login to your Profile",
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: Colors.white,
                ),
              ),
            ),
          ),

          // Username Field
          Positioned(
            left: 33,
            top: 178,
            child: SizedBox(
              width: 312,
              height: 60,
              child: TextField(
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: "Email",
                  hintStyle: const TextStyle(color: Colors.white),
                  filled: true,
                  fillColor: const Color.fromRGBO(36, 49, 84, 0.55),
                  enabledBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: Colors.orange),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: Colors.red),
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ),
          ),


          // Password Field
          Positioned(
            left: 33,
            top: 258,
            child: SizedBox(
              width: 312,
              height: 60,
              child: TextField(
                obscureText: true,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: "Password",
                  hintStyle: const TextStyle(color: Colors.white),
                  filled: true,
                  fillColor: const Color.fromRGBO(36, 49, 84, 0.55),
                  enabledBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: Colors.orange),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: Colors.red),
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ),
          ),
          // forgetton password navigator
          Positioned(
            left: 222,
            top: 338,
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ForgotPasswordScreen()),
                );
              },
              child: RichText(
                text: const TextSpan(
                  text: "Forgot Password?",
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 14,
                    color: Colors.white,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ),
          ),



          // Sign In Button
          Positioned(
            left: 33,
            top: 378,
            child: Container(
              width: 312,
              height: 55,
              decoration: BoxDecoration(
                color: const Color(0xFF0431AA),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Center(
                child: Text(
                  "Sign In",
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 16,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),

          // OR divider
          const Positioned(
            top: 494,
            left: 139,
            child: Text(
              "OR Sign in with",
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 14,
                color: Color(0xFF9D94AF),
              ),
            ),
          ),
          const Positioned(
            top: 504,
            left: 33,
            child: SizedBox(
              width: 94,
              child: Divider(color: Color(0xFF9D94AF)),
            ),
          ),
          const Positioned(
            top: 504,
            left: 251,
            child: SizedBox(
              width: 94,
              child: Divider(color: Color(0xFF9D94AF)),
            ),
          ),

          // Social Icons
          for (final item in _socialButtons)
            Positioned(
              top: 542,
              left: item["left"],
              child: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  gradient: item["gradient"],
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: item["shadowColor"],
                      blurRadius: 40,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0), // Adjust spacing here
                  child: ClipOval(
                    child: Image.asset(
                      item["icon"],
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ),
            ),

            // Don't have an account
          Positioned(
            top: 737,
            left: 60,
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => SignUpScreen()),
                );
              },
              child: RichText(
                text: TextSpan(
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 14,
                    color: Colors.white,
                  ),
                  children: [
                    const TextSpan(text: "Don’t have an account? "),
                    TextSpan(
                      text: "Sign Up",
                      style: TextStyle(
                        color: const Color(0xFFFFD700), // Golden
                        decoration: TextDecoration.underline,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Social buttons data
final List<Map<String, dynamic>> _socialButtons = [
  {
    "left": 41.0,
    "gradient": const RadialGradient(
      center: Alignment(0.0, -0.5),
      radius: 0.8,
      colors: [Color(0xFF4363B8), Color(0xFF054AFF)],
    ),
    "shadowColor": Color.fromRGBO(25, 82, 233, 0.4),
    "icon": 'assets/icons/facebook.png',
  },
  {
    "left": 124.0,
    "gradient": const RadialGradient(
      center: Alignment(0.0, -0.5),
      radius: 0.8,
      colors: [Color(0xFFB94B39), Color(0xFFD21E00)],
    ),
    "shadowColor": Color.fromRGBO(199, 51, 27, 0.4),
    "icon": 'assets/icons/google.png',
  },
  {
    "left": 207.0,
    "gradient": const RadialGradient(
      center: Alignment(0.0, -0.5),
      radius: 0.8,
      colors: [Color(0xFF45A0E8), Color(0xFF008EFF)],
    ),
    "shadowColor": Color.fromRGBO(23, 148, 247, 0.4),
    "icon": 'assets/icons/twitter.png',
  },
  {
    "left": 290.0,
    "gradient": const RadialGradient(
      center: Alignment(0.0, -0.5),
      radius: 0.8,
      colors: [Color(0xFFDDE100), Color(0xFFE84610)],
    ),
    "shadowColor": Color.fromRGBO(199, 51, 27, 0.4),
    "icon": 'assets/icons/amazon.png',
  },
];
