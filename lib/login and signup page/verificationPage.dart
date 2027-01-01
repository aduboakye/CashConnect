import 'package:cashconnect_fanancial_suite/Bank/linkBank.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/services.dart';
class Verificationpage extends StatefulWidget {
  const Verificationpage({super.key});

  @override
  State<Verificationpage> createState() => _VerificationpageState();
}

class _VerificationpageState extends State<Verificationpage> {
  Widget verificationCode() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(6, (index) {
        return Flexible(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: SizedBox(
              width: 48,
              height: 56,
              child: TextField(
                textAlign: TextAlign.center,
                textAlignVertical: TextAlignVertical.center,
                keyboardType: TextInputType.number,
                maxLength: 1,

                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                ],

                style: GoogleFonts.hankenGrotesk(
                  color: const Color(0xFF1A1C1C),
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),

                decoration: InputDecoration(
                  counterText: '',
                  filled: true,
                  fillColor: const Color(0xFFF3F3F4),
                  contentPadding: EdgeInsets.zero,

                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(
                      color: Color(0xFFE2E2E2),
                    ),
                  ),

                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(
                      color: Color(0xFF00D66B),
                      width: 2,
                    ),
                  ),
                ),

                onChanged: (value) {
                  if (value.isNotEmpty && index < 5) {
                    FocusScope.of(context).nextFocus();
                  }
                },
              ),
            ),
          ),
        );
      }),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: (){
          Navigator.pop(context);
        }, icon: Icon(Icons.arrow_back)),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(20),
        child: ElevatedButton.icon(
          onPressed: () {
            //TODDO Navigate to Link Bank or card Page
            Navigator.push(context, MaterialPageRoute(builder: (context)=> const Linkbank()));


          },
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFFAE500),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          icon: const Icon(
            Icons.check_circle,
            color: Color(0xFF1F1C00),
          ),
          iconAlignment: IconAlignment.end,
          label: Text(
            'Verify & Proceed',
            style: GoogleFonts.hankenGrotesk(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF1F1C00),
            ),
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Verify Your Number',
              style: GoogleFonts.hankenGrotesk(
                color: Color(0xFF1A1C1C),
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: 'We have sent a 6-digit verification code to\n',
                    style: GoogleFonts.hankenGrotesk(color: Color(0xFF3C4A3D),fontSize: 16)
                  ),
                  TextSpan(
                    text: '+1 (555) 000-0000',
                    style: GoogleFonts.hankenGrotesk(color: Color(0xFF1A1C1C),fontSize: 16,fontWeight: FontWeight.bold)
                  )
                ]
              )
            ),
            SizedBox(height: 64,),
            verificationCode(),
          ],
        ),
      ),
    );
  }
}
