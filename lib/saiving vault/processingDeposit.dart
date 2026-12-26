import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Processingdeposit extends StatelessWidget {
  const Processingdeposit({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,

          children: [
            Center(
              child: Center(
                  child: Container(
                    width: 140,
                    height: 140,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: const Color(0xFF00D66B),
                        width: 5,
                      ),
                      shape: BoxShape.circle,
                    ),
                    child: const Center(
                      child: Icon(
                        Icons.check,
                        size: 100,
                        color: Color(0xFF00D66B),
                      ),
                    ),
                  ),
                ),

            ),
            SizedBox(height: 24),
            Center(
              child: Text(
                textAlign: TextAlign.center,
                'Processing your deposit...',
                style: GoogleFonts.hankenGrotesk(
                  color: Color(0xFF1A1C1C),
                  fontSize: 32,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: 'This should only take a moment.',
                    style: GoogleFonts.hankenGrotesk(
                      color: Color(0xFF3C4A3D),
                      fontSize: 18,
                    ),
                  ),

                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
