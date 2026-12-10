import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SusurotationPage extends StatefulWidget {
  const SusurotationPage({super.key});

  @override
  State<SusurotationPage> createState() => _SusurotationPageState();
}

class _SusurotationPageState extends State<SusurotationPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Row(
          children: [
            IconButton(
              onPressed: () {},
              icon: Icon(Icons.arrow_back, color: Color(0xFF1A1C1C)),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Rotation Order',
                  style: GoogleFonts.hankenGrotesk(
                    color: Color(0xFF1A1C1C),
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),

                Text(
                  'NYC Summer Trip 2025 • 5 Rounds',
                  style: GoogleFonts.jetBrainsMono(
                    color: Color(0xFF3C4A3D),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ],
        ),
        leadingWidth: double.infinity,
        actionsPadding: EdgeInsets.symmetric(horizontal: 20),
        actions: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: Color(0xFF006D33),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(Icons.person_outline, color: Color(0xFFFFFFFF)),
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 24),
                decoration: BoxDecoration(
                  color: Color(0xFF2F3131),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,

                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 8),
                          decoration: BoxDecoration(
                            color: Color(0xFF006D33),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              //Icon(Icons.circle, color: Color(0xFF006D33), size: 10),
                              Text(
                                '🌴ROTATIONAL SUSU',
                                style: GoogleFonts.jetBrainsMono(
                                  color: Color(0xFFFFFFFF),
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 8),
                          decoration: BoxDecoration(
                            color: Color(0xFF989393),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Icon(
                                Icons.circle,
                                color: Color(0xFF00D66B),
                                size: 10,
                              ),
                              Text(
                                'Round 2 of 5',
                                style: GoogleFonts.hankenGrotesk(
                                  color: Color(0xFFFFFFFF),
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 6),
                    Text(
                      'HAND PAYOUT TOTAL',
                      style: GoogleFonts.jetBrainsMono(
                        color: Color(0xFFF0F1F1),
                        fontSize: 12,
                      ),
                    ),
                    SizedBox(height: 6),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          '\$2,500.00',
                          style: GoogleFonts.hankenGrotesk(
                            color: Color(0xFFFFFFFF),
                            fontSize: 24,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        Text(
                          'USD / hand',
                          style: GoogleFonts.jetBrainsMono(
                            color: Color(0xFFFFFFFF),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 8,vertical: 8),
                      decoration: BoxDecoration(
                        color: Color(0x4DE2E2E2),

                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Share per Member',
                            style: GoogleFonts.hankenGrotesk(
                              color: Color(0xFFF0F1F1),
                              fontSize: 12,
                              //fontWeight: FontWeight.w800,
                            ),
                          ),
                          Align(
                            alignment: Alignment.center,
                            child: Text(
                              'Next Receiver',
                              style: GoogleFonts.hankenGrotesk(
                                color: Color(0xFFF0F1F1),
                                fontSize: 12,
                                //fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(
                                '\$500.00',
                                style: GoogleFonts.hankenGrotesk(
                                  color: Color(0xFFF0F1F1),
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(width: 30,),
                              Align(
                                alignment: Alignment.center,
                                child: Row(

                                  children: [
                                    ClipOval(
                                      child: Image.asset(
                                        'images/border.png',
                                        width: 24,
                                        height: 24,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                    SizedBox(width: 3,),

                                    Text(
                                      'Sarah J. (#2)',
                                      style: GoogleFonts.hankenGrotesk(
                                        color: Color(0xFFF0F1F1),
                                        fontSize: 12,
                                        //fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          Text(
                            'Bi-weekly cadence',
                            style: GoogleFonts.hankenGrotesk(
                              color: Color(0xFFF0F1F1),
                              fontSize: 12,
                              //fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
