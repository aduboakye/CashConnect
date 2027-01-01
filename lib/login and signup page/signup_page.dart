import 'package:cashconnect_fanancial_suite/Bank/linkBank.dart';
import 'package:cashconnect_fanancial_suite/cashpay%20Dashboard/cashpay_dashboard.dart';
import 'package:cashconnect_fanancial_suite/login%20and%20signup%20page/login_page.dart';
import 'package:cashconnect_fanancial_suite/login%20and%20signup%20page/verificationPage.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  bool? rememberMe = false;
  bool obscurePassword = true;

  List<String> passwordStrength = [
    '✓ 8+ chars',
    '✓ Number & symbol',
    '✓ Mixed case',
  ];

  // Password requirements
  Widget Password() {
    return Wrap(
      spacing: 10,
      runSpacing: 6,
      children: List.generate(passwordStrength.length, (index) {
        return TextButton(
          style: TextButton.styleFrom(
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 3),
            backgroundColor: const Color(0xFFA7F3D0),
            shape: const RoundedRectangleBorder(),
          ),
          onPressed: () {},
          child: Text(
            passwordStrength[index],
            style: GoogleFonts.hankenGrotesk(
              color: const Color(0xFF065F46),
              fontSize: 10,
            ),
          ),
        );
      }),
    );
  }

  // Input field label
  Widget fieldLabel(String title) {
    return Text(
      title,
      style: GoogleFonts.hankenGrotesk(
        color: const Color(0xFF475569),
        fontSize: 12,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  // Reusable input field
  Widget inputField({
    required String hintText,
    required IconData icon,
    Widget? suffixIcon,
    bool obscureText = false,
    TextInputType? keyboardType,
  }) {
    return TextField(
      obscureText: obscureText,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        hintText: hintText,
        fillColor: const Color(0xFFF8FAFC),
        filled: true,
        prefixIcon: Icon(icon),
        suffixIcon: suffixIcon,
        hintStyle: GoogleFonts.hankenGrotesk(
          color: const Color(0xFF0F172A),
          fontSize: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.red),
        ),
      ),
    );
  }

  // Identity verification container
  Widget verificationCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required String buttonText,
    required VoidCallback onTap,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: const Color(0xFFECFDF5),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: const Color(0xFFD1FAE5)),
            ),
            child: Icon(icon, color: const Color(0xFF006633)),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title,
                  style: GoogleFonts.hankenGrotesk(
                    color: const Color(0xFF1E293B),
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    subtitle,
                    maxLines: 1,
                    style: GoogleFonts.hankenGrotesk(
                      color: const Color(0xFF64748B),
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 8),

          Material(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            child: InkWell(
              onTap: onTap,
              borderRadius: BorderRadius.circular(8),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  vertical: 6,
                  horizontal: 12,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                child: Text(
                  buttonText,
                  style: GoogleFonts.hankenGrotesk(
                    color: const Color(0xFF334155),
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Terms and privacy buttons
  WidgetSpan agreementButton({
    required String title,
    required VoidCallback onPressed,
  }) {
    return WidgetSpan(
      alignment: PlaceholderAlignment.middle,
      child: TextButton(
        onPressed: onPressed,
        style: TextButton.styleFrom(
          padding: EdgeInsets.zero,
          minimumSize: Size.zero,
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          foregroundColor: const Color(0xFF64748B),
        ),
        child: Text(
          title,
          style: GoogleFonts.hankenGrotesk(
            fontSize: 11,
            decoration: TextDecoration.underline,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                // Background gradient and logo
                SizedBox(
                  height: 300,
                  width: double.infinity,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      ShaderMask(
                        blendMode: BlendMode.dstIn,
                        shaderCallback: (bounds) {
                          return const LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.white,
                              Colors.white,
                              Colors.transparent,
                            ],
                            stops: [0.0, 0.7, 1.0],
                          ).createShader(bounds);
                        },
                        child: Container(
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [Color(0xFFD1FAE5), Color(0xFFFFFFFF)],
                            ),
                          ),
                        ),
                      ),

                      Center(
                        child: Opacity(
                          opacity: 0.25,
                          child: RotatedBox(
                            quarterTurns: 2,
                            child: Image.asset('images/cashpay.png'),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Registration form
                Padding(
                  padding: const EdgeInsets.only(top: 150, left: 20, right: 20,bottom: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // CashPay title
                      Row(
                        children: [
                          Text(
                            'CashPay',
                            style: GoogleFonts.hankenGrotesk(
                              color: const Color(0xFF006633),
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(width: 4),

                          const Icon(
                            Icons.circle,
                            color: Color(0xFFFFD700),
                            size: 12,
                          ),
                        ],
                      ),

                      Text(
                        'Create Account',
                        style: GoogleFonts.hankenGrotesk(
                          color: const Color(0xFF0F172A),
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Text(
                        'Start managing your finances with precision and security.',
                        style: GoogleFonts.hankenGrotesk(
                          color: const Color(0xFF64748B),
                          fontSize: 12,
                        ),
                      ),

                      const SizedBox(height: 20),

                      // Full name
                      fieldLabel('Full Name'),

                      const SizedBox(height: 4),

                      inputField(
                        hintText: 'Elena Rodriguez',
                        icon: Icons.person_outline,
                      ),

                      const SizedBox(height: 14),

                      // Email
                      fieldLabel('Email Address'),

                      const SizedBox(height: 4),

                      inputField(
                        hintText: 'elena.rodriguez@example.com',
                        icon: Icons.email_outlined,
                        keyboardType: TextInputType.emailAddress,
                      ),

                      const SizedBox(height: 14),

                      // Phone number
                      fieldLabel('Phone Number'),

                      const SizedBox(height: 4),

                      inputField(
                        hintText: '+1 (555) 234-5678',
                        icon: Icons.phone,
                        keyboardType: TextInputType.phone,
                      ),

                      const SizedBox(height: 14),

                      // Password
                      fieldLabel('Create Password'),

                      const SizedBox(height: 4),

                      inputField(
                        hintText: 'Enter your password',
                        icon: Icons.lock_outline,
                        obscureText: obscurePassword,
                        suffixIcon: IconButton(
                          onPressed: () {
                            setState(() {
                              obscurePassword = !obscurePassword;
                            });
                          },
                          icon: Icon(
                            obscurePassword
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                          ),
                        ),
                      ),

                      const SizedBox(height: 14),

                      // Password strength
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Password strength',
                            style: GoogleFonts.hankenGrotesk(
                              color: const Color(0xFF64748B),
                              fontSize: 11,
                            ),
                          ),

                          Text(
                            'Strong',
                            style: GoogleFonts.hankenGrotesk(
                              color: const Color(0xFF047857),
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 6),

                      Row(
                        children: List.generate(4, (index) {
                          return Expanded(
                            child: Container(
                              height: 8,
                              margin: EdgeInsets.only(
                                right: index == 3 ? 0 : 6,
                              ),
                              decoration: BoxDecoration(
                                color: index < 3
                                    ? const Color(0xFF059669)
                                    : const Color(0xFFE2E8F0),
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          );
                        }),
                      ),

                      const SizedBox(height: 6),

                      Password(),

                      const SizedBox(height: 14),

                      // Identity verification
                      fieldLabel('Identity Verification'),

                      const SizedBox(height: 14),

                      verificationCard(
                        icon: Icons.camera_alt_outlined,
                        title: 'Take a Selfie',
                        subtitle: 'Live photo for identity verification',
                        buttonText: 'Open Camera',
                        onTap: () {
                          debugPrint('Open Camera');
                        },
                      ),

                      const SizedBox(height: 8),

                      verificationCard(
                        icon: Icons.badge_outlined,
                        title: 'Upload ID Picture',
                        subtitle: "Passport, Driver's License, or National ID",
                        buttonText: 'Upload File',
                        onTap: () {
                          debugPrint('Upload File');
                        },
                      ),

                      const SizedBox(height: 14),

                      // Terms of service and privacy policy
                      Row(
                        children: [
                          Checkbox(
                            activeColor: const Color(0xFF006633),
                            value: rememberMe,
                            onChanged: (bool? newValue) {
                              setState(() {
                                rememberMe = newValue;
                              });
                            },
                          ),

                          Expanded(
                            child: Text.rich(
                              TextSpan(
                                style: GoogleFonts.hankenGrotesk(
                                  color: const Color(0xFF64748B),
                                  fontSize: 11,
                                ),
                                children: [
                                  const TextSpan(text: "I agree to CashPay's "),

                                  agreementButton(
                                    title: 'Terms of Service',
                                    onPressed: () {
                                      debugPrint('Terms of Service');
                                    },
                                  ),

                                  const TextSpan(text: ' & '),

                                  agreementButton(
                                    title: 'Privacy Policy.',
                                    onPressed: () {
                                      debugPrint('Privacy Policy');
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 14),

                      // Create account button
                      SizedBox(
                        width: double.infinity,
                        height: 60,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            //TODDO Navigate to Verificationg
                            Navigator.push(context, MaterialPageRoute(builder: (context)=> const Verificationpage()));


                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFFAE500),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          icon: const Icon(
                            Icons.arrow_forward,
                            color: Color(0xFF1F1C00),
                          ),
                          iconAlignment: IconAlignment.end,
                          label: Text(
                            'Create Account',
                            style: GoogleFonts.hankenGrotesk(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFF1F1C00),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Center(
              child: Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: 'Already have an account? ',
                      style: GoogleFonts.hankenGrotesk(
                        color: const Color(0xFF64748B),
                        fontSize: 12,
                      ),
                    ),

                    WidgetSpan(
                      alignment: PlaceholderAlignment.middle,
                      child: TextButton(
                        onPressed: () {
                          //TODDO Navigate to Login
                          Navigator.push(context, MaterialPageRoute(builder: (context)=> const LoginPage()));
                        },
                        style: TextButton.styleFrom(
                          padding: EdgeInsets.zero,
                          minimumSize: Size.zero,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          foregroundColor: const Color(0xFF006633),
                        ),
                        child: Text(
                          'Log In',
                          style: GoogleFonts.hankenGrotesk(
                            color: const Color(0xFF006633),
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const Divider(color: Color(0xFFE2E8F0)),

          ],
        ),
      ),
    );
  }
}
