import 'package:cashconnect_fanancial_suite/saiving%20vault/saving_vault.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Confirmgoal extends StatefulWidget {
  const Confirmgoal({super.key});

  @override
  State<Confirmgoal> createState() => _ConfirmgoalState();
}

class _ConfirmgoalState extends State<Confirmgoal> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: SafeArea(child:
      Padding(padding: EdgeInsetsGeometry.symmetric(horizontal: 20,vertical: 20),
        child:  ElevatedButton(
          onPressed: () {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(
                builder: (context) => const SavingVault(),
              ),
                  (route) => route.isFirst,
            );

          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Color(0xFFFAE500),
            fixedSize: Size(350, 56),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),

          child: Text(
            "Done",
            style: GoogleFonts.hankenGrotesk(
              fontSize: 16,
              color: Color(0xFF1F1C00),
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      )),
      body: Column(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,

        children: [
          Center(
            child: Container(
              width: 256,
              height: 256,
              decoration: BoxDecoration(
                color: const Color(0xFF00D66B).withValues(alpha: 0.30),
                borderRadius: BorderRadius.circular(12),
              ),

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
          ),
          SizedBox(height: 24),
          Text(
            'New Goal Set!',
            style: GoogleFonts.hankenGrotesk(
              color: Color(0xFF1A1C1C),
              fontSize: 48,
              fontWeight: FontWeight.w900,
            ),
          ),
          Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: 'You are on your way to saving',
                  style: GoogleFonts.hankenGrotesk(
                    color: Color(0xFF3C4A3D),
                    fontSize: 18,
                  ),
                ),
                TextSpan(
                  text: '\n\$15,000',
                  style: GoogleFonts.hankenGrotesk(
                    color: Color(0xFF1A1C1C),
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                TextSpan(
                    text: '. Keep up the great work!',
                    style: GoogleFonts.hankenGrotesk(color: Color(0xFF3C4A3D),fontSize: 18)
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
