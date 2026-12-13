import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Confirmsplitpayment extends StatefulWidget {
  const Confirmsplitpayment({super.key});

  @override
  State<Confirmsplitpayment> createState() => _ConfirmcustompaymentState();
}

class _ConfirmcustompaymentState extends State<Confirmsplitpayment> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leadingWidth: double.infinity,
        leading: Row(
          children: [
            IconButton(
              onPressed: () {},
              icon: Icon(Icons.arrow_back, color: Color(0xFF1A1C1C)),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      'Batch Execution Summary',
                      style: GoogleFonts.hankenGrotesk(
                        color: Color(0xFF1A1C1C),
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    TextButton(
                      onPressed: () {},
                      style: TextButton.styleFrom(
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        backgroundColor: Color(0xFF63FF94),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        minimumSize: Size.zero,
                        padding: EdgeInsets.symmetric(horizontal: 5),
                      ),
                      child: Text(
                        'ZERO\nFEE',
                        style: GoogleFonts.jetBrainsMono(
                          color: Color(0xFF1A1C1C),
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
                Text(
                  'Final Step 3 of 3',
                  style: GoogleFonts.jetBrainsMono(
                    color: Color(0xFF5E5E5E),
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ],
        ),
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
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: Color(0xFFE8E8E8),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.circle, color: Color(0xFF006D33), size: 10),
                        SizedBox(width: 4),
                        Text(
                          'READY FOR DISPATCH',
                          style: GoogleFonts.jetBrainsMono(
                            color: Color(0xFF1A1C1C),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    child: Row(
                      children: [
                        Icon(
                          Icons.folder_delete_outlined,
                          color: Color(0xFF1A1C1C),
                          size: 10,
                        ),
                        SizedBox(width: 4),
                        Text(
                          'Shared Trip & Rent',
                          style: GoogleFonts.jetBrainsMono(
                            color: Color(0xFF1A1C1C),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 24),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 24),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  gradient: RadialGradient(
                    radius: 1.2,
                    stops: [0.1, 1.0],
                    center: Alignment.topRight,
                    colors: [Color(0xFF29E376), Color(0xFF2F3131)],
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
