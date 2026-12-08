import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Susutransfer extends StatefulWidget {
  const Susutransfer({super.key});

  @override
  State<Susutransfer> createState() => _SusuContributionpageState();
}

class _SusuContributionpageState extends State<Susutransfer> {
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
                  'Enter Contribution',
                  style: GoogleFonts.hankenGrotesk(
                    color: Color(0xFF1A1C1C),
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),

                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8),
                  decoration: BoxDecoration(
                    color: Color(0xFFEEEEEE),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Icon(Icons.circle, color: Color(0xFF006D33), size: 10),
                      Text(
                        'Roommates Suite 402',
                        style: GoogleFonts.hankenGrotesk(
                          color: Color(0xFF3C4A3D),
                          fontSize: 12,
                        ),
                      ),
                    ],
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
        padding: EdgeInsetsGeometry.symmetric(horizontal: 20),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.only(top: 8, bottom: 12),
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF3F3F4),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.asset(
                              'images/group.png',
                              width: 40,
                              height: 40,
                              fit: BoxFit.cover,
                            ),
                          ),

                          const SizedBox(width: 8),
                          Expanded(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: FittedBox(
                                        fit: BoxFit.scaleDown,
                                        alignment: Alignment.centerLeft,
                                        child: Text(
                                          'Roommates Suite 402',
                                          maxLines: 1,
                                          style: GoogleFonts.hankenGrotesk(
                                            color: const Color(0xFF1A1C1C),
                                            fontSize: 20,
                                          ),
                                        ),
                                      ),
                                    ),

                                    const SizedBox(width: 8),

                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 2,
                                      ),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFF95BDAC),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Text(
                                        'Active',
                                        style: GoogleFonts.hankenGrotesk(
                                          color: const Color(0xFF006D33),
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),

                                    const SizedBox(width: 8),

                                    Text(
                                      r'$1,200.00',
                                      maxLines: 1,
                                      style: GoogleFonts.jetBrainsMono(
                                        color: const Color(0xFF006D33),
                                        fontSize: 14,
                                      ),
                                    ),
                                  ],
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      r'Target $1,800.00 • $600.00 left',
                                      style: GoogleFonts.hankenGrotesk(
                                        color: Color(0xFF3C4A3D),
                                        fontSize: 12,
                                      ),
                                    ),
                                    Text(
                                      'collected',
                                      style: GoogleFonts.hankenGrotesk(
                                        color: Color(0xFF3C4A3D),
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 7,),
                      LinearProgressIndicator(
                        value: 0.6,
                        color: Color(0xFF00D66B),
                        backgroundColor: Color(0xFFE2E2E2),
                        minHeight: 5,
                        borderRadius: BorderRadiusGeometry.circular(12),
                      ),
                      SizedBox(height: 7,),
                     Row(
                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                       children: [
                         Container(
                           padding: EdgeInsets.symmetric(horizontal: 8),
                           decoration: BoxDecoration(
                             color: Color(0xFFE1E0E0),
                             borderRadius: BorderRadius.circular(12),
                           ),
                           child: Row(
                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
                             children: [
                               Icon(Icons.star_border_purple500_outlined,size: 16, color: Color(0xFF695F00), ),
                               const SizedBox(width: 4),

                               Text(
                                 r'Suggested: $200.00',
                                 style: GoogleFonts.hankenGrotesk(
                                   color: Color(0xFF3C4A3D),
                                   fontSize: 12,
                                 ),
                               ),
                             ],
                           ),
                         ),
                         Container(
                           padding: EdgeInsets.symmetric(horizontal: 8),
                           decoration: BoxDecoration(
                             color: Color(0xFFE1E0E0),
                             borderRadius: BorderRadius.circular(12),
                           ),
                           child: Row(
                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
                             children: [
                               Icon(Icons.account_balance_wallet, color: Color(0xFF006D33), size: 16),
                               const SizedBox(width: 4),

                               Text(
                                 r'Available: $4,250.00',
                                 style: GoogleFonts.hankenGrotesk(
                                   color: Color(0xFF3C4A3D),
                                   fontSize: 12,
                                 ),
                               ),
                             ],
                           ),
                         ),
                       ],
                     )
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
