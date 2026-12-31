import 'package:cashconnect_fanancial_suite/login%20and%20signup%20page/signup_page.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool obscurePassword = true;
  bool rememberMe = false;

  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void dispose() {
    usernameController.dispose();
    passwordController.dispose();
    super.dispose();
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
    required TextEditingController controller,
    Widget? suffixIcon,
    bool obscureText = false,
  }) {
    return TextField(
      controller: controller,
      obscureText: obscureText,
      style: GoogleFonts.hankenGrotesk(
        color: const Color(0xFF0F172A),
        fontSize: 14,
      ),
      decoration: InputDecoration(
        hintText: hintText,
        fillColor: const Color(0xFFF8FAFC),
        filled: true,
        prefixIcon: Icon(
          icon,
          color: const Color(0xFF64748B),
        ),
        suffixIcon: suffixIcon,
        hintStyle: GoogleFonts.hankenGrotesk(
          color: const Color(0xFF64748B),
          fontSize: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: Color(0xFFE2E8F0),
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: Color(0xFFE2E8F0),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: Color(0xFF006633),
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: Colors.red,
          ),
        ),
      ),
    );
  }

  // Remember me and forgot password
  Widget rememberMeSection() {
    return SizedBox(
      width: double.infinity,
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 8,
        runSpacing: 4,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Checkbox(
                value: rememberMe,
                activeColor: const Color(0xFF006633),
                checkColor: Colors.white,
                visualDensity: VisualDensity.compact,
                materialTapTargetSize:
                MaterialTapTargetSize.shrinkWrap,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4),
                ),
                side: const BorderSide(
                  color: Color(0xFFCBD5E1),
                ),
                onChanged: (bool? value) {
                  setState(() {
                    rememberMe = value ?? false;
                  });
                },
              ),

              const SizedBox(width: 4),

              GestureDetector(
                onTap: () {
                  setState(() {
                    rememberMe = !rememberMe;
                  });
                },
                child: Text(
                  'Remember me',
                  style: GoogleFonts.hankenGrotesk(
                    color: const Color(0xFF64748B),
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),

          // Forgot password
          TextButton(
            onPressed: () {
              // Navigate to Forgot Password page.
            },
            style: TextButton.styleFrom(
              padding: EdgeInsets.zero,
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              foregroundColor: const Color(0xFF006633),
            ),
            child: Text(
              'Forgot Password?',
              style: GoogleFonts.hankenGrotesk(
                color: const Color(0xFF006633),
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Create account section
  Widget createAccountSection() {
    return Center(
      child: Text.rich(
        TextSpan(
          children: [
            TextSpan(
              text: "Don't have an account? ",
              style: GoogleFonts.hankenGrotesk(
                color: const Color(0xFF64748B),
                fontSize: 12,
              ),
            ),

            WidgetSpan(
              alignment: PlaceholderAlignment.middle,
              child: TextButton(
                onPressed: () {
                  // Navigate to SignupPage.
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> const SignupPage()));

                },
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  foregroundColor: const Color(0xFF006633),
                ),
                child: Text(
                  'Create Account',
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
        textAlign: TextAlign.center,
      ),
    );
  }

  // Login button
  Widget loginButton() {
    return SizedBox(
      width: double.infinity,
      height: 60,
      child: ElevatedButton.icon(
        onPressed: () {
          // Connect your login API here.
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFFAE500),
          foregroundColor: const Color(0xFF1F1C00),
          elevation: 0,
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
          'Log In',
          style: GoogleFonts.hankenGrotesk(
            color: const Color(0xFF1F1C00),
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: Column(
              children: [
                Stack(
                  children: [
                    // Full-screen gradient background
                    Positioned.fill(
                      child: ShaderMask(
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
                              colors: [
                                Color(0xFFD1FAE5),
                                Color(0xFFFFFFFF),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),

                    // Background CashPay logo
                    Positioned.fill(
                      child: Align(
                        alignment: const Alignment(0, -0.6),
                        child: Opacity(
                          opacity: 0.25,
                          child: RotatedBox(
                            quarterTurns: 2,
                            child: Image.asset(
                              'images/cashpay.png',
                              width: 250,
                              height: 250,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                      ),
                    ),

                    // Login form
                    ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: constraints.maxHeight,
                      ),
                      child: Center(
                        child: SafeArea(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 20,
                            ),
                            child: ConstrainedBox(
                              constraints: const BoxConstraints(
                                maxWidth: 420,
                              ),
                              child: Column(
                                crossAxisAlignment:
                                CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  // CashPay title
                                  Row(
                                    mainAxisAlignment:
                                    MainAxisAlignment.start,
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

                                  // Login title
                                  Text(
                                    'Log In',
                                    style: GoogleFonts.hankenGrotesk(
                                      color: const Color(0xFF0F172A),
                                      fontSize: 24,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),

                                  const SizedBox(height: 24),

                                  // Username
                                  fieldLabel('Username'),

                                  const SizedBox(height: 4),

                                  inputField(
                                    hintText: 'Enter your username',
                                    icon: Icons.person_outline,
                                    controller: usernameController,
                                  ),

                                  const SizedBox(height: 14),

                                  // Password
                                  fieldLabel('Password'),

                                  const SizedBox(height: 4),

                                  inputField(
                                    hintText: 'Enter your password',
                                    icon: Icons.lock_outline,
                                    controller: passwordController,
                                    obscureText: obscurePassword,
                                    suffixIcon: IconButton(
                                      onPressed: () {
                                        setState(() {
                                          obscurePassword =
                                          !obscurePassword;
                                        });
                                      },
                                      icon: Icon(
                                        obscurePassword
                                            ? Icons.visibility_off_outlined
                                            : Icons.visibility_outlined,
                                        color: const Color(0xFF64748B),
                                      ),
                                    ),
                                  ),

                                  const SizedBox(height: 8),

                                  // Remember me and forgot password
                                  rememberMeSection(),

                                  const SizedBox(height: 20),

                                  // Login button
                                  loginButton(),

                                  const SizedBox(height: 20),

                                  // Create account
                                  createAccountSection(),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}