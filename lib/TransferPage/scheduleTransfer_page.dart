import 'dart:math';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class ScheduletransferPage extends StatefulWidget {
  const ScheduletransferPage({super.key});

  @override
  State<ScheduletransferPage> createState() => _ScheduletransferPageState();
}

class _ScheduletransferPageState extends State<ScheduletransferPage> {
  DateTime selectedDate = DateTime.now();
  Widget calendar() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.calendar_month_outlined,
                color: Color(0xFF006D33),
                size: 22,
              ),

              const SizedBox(width: 8),

              Text(
                DateFormat('MMMM yyyy').format(DateTime.now()),
                style: GoogleFonts.hankenGrotesk(
                  color: const Color(0xFF1A1C1C),
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          CalendarDatePicker(
            initialDate: selectedDate,
            firstDate: DateTime(2020),
            lastDate: DateTime(2050, 12, 31),
            onDateChanged: (date) {
              setState(() {
                selectedDate = date;
              });
            },
          ),
        ],
      ),
    );
  }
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
            Text(
              'Set Transfer\nSchedule',
              style: GoogleFonts.hankenGrotesk(
                color: Color(0xFF1A1C1C),
                fontSize: 20,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        actionsPadding: EdgeInsets.symmetric(horizontal: 20),
        actions: [
          TextButton.icon(
            onPressed: () {},
            icon: Icon(Icons.lock_outline, color: Color(0xFF006D33)),
            style: TextButton.styleFrom(
              minimumSize: Size.zero,
              backgroundColor: Color(0xFFF3F3F4),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            label: Text(
              '256-BIT SSL',
              style: GoogleFonts.jetBrainsMono(
                color: Color(0xFF1A1C1C),
                fontSize: 14,
              ),
            ),
          ),
          SizedBox(width: 4),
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
                children: [
                  TextButton.icon(
                    onPressed: () {},
                    icon: Icon(
                      Icons.circle,
                      color: Color(0xFF006D33),
                      size: 13,
                    ),
                    style: TextButton.styleFrom(
                      minimumSize: Size.zero,
                      backgroundColor: Color(0xFFF3F3F4),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    label: Text(
                      'AUTOMATED PAYMENTS',
                      style: GoogleFonts.jetBrainsMono(
                        color: Color(0xFF006D33),
                        fontSize: 12,
                      ),
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () {},
                    icon: Icon(
                      Icons.verified_user_outlined,
                      color: Color(0xFF006D33),
                      size: 13,
                    ),

                    label: Text(
                      'Zero-fee transfers',
                      style: GoogleFonts.hankenGrotesk(
                        color: Color(0xFF5E5E5E),
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
              Text(
                'Automate transfers with customizable cadences and smart execution dates.',
                style: GoogleFonts.hankenGrotesk(
                  color: Color(0xFF5E5E5E),
                  fontSize: 12,
                ),
              ),
              SizedBox(height: 24),
              Container(
                width: double.infinity,
                // height: 200,
                decoration: BoxDecoration(
                  color: const Color(0xFF2F3131),
                  borderRadius: BorderRadius.circular(12),
                ),
                clipBehavior: Clip.antiAlias,

                child: Stack(
                  children: [
                    // Top-right gradient
                    Positioned.fill(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: RadialGradient(
                            center: Alignment.topRight,
                            radius: 0.5,
                            stops: const [0.0, 1.0],
                            colors: [
                              const Color(0xFF00D66B).withValues(alpha: 0.5),
                              const Color(0x0000D66B),
                            ],
                          ),
                        ),
                      ),
                    ),

                    // Bottom-left gradient
                    Positioned.fill(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: RadialGradient(
                            center: Alignment.bottomLeft,
                            radius: 0.5,
                            stops: const [0.0, 1.0],
                            colors: [
                              const Color(0xFF00D66B).withValues(alpha: 0.5),
                              const Color(0x0000D66B),
                            ],
                          ),
                        ),
                      ),
                    ),

                    // Padding for content only
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          SizedBox(height: 12),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Stack(
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(12),
                                    child: Image.asset(
                                      'images/border.png',
                                      width: 48,
                                      height: 48,
                                      fit: BoxFit.cover,
                                    ),
                                  ),

                                  Positioned(
                                    bottom: 0,
                                    right: 0,
                                    child: Icon(
                                      Icons.circle,
                                      color: Color(0xFF00D66B),
                                      size: 13,
                                    ),
                                  ),
                                ],
                              ),
                              //SizedBox(width: 3,),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Text(
                                        'Sarah Jenkins',
                                        style: GoogleFonts.hankenGrotesk(
                                          color: Color(0xFFF0F1F1),
                                          fontSize: 20,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      Icon(
                                        Icons.verified,
                                        color: Color(0xFF63FF94),
                                        size: 14,
                                      ),
                                    ],
                                  ),
                                  Text(
                                    '@sarahj • Personal',
                                    style: GoogleFonts.jetBrainsMono(
                                      color: Color(0xFFC6C6C6),
                                      fontSize: 14,
                                      //fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                              TextButton.icon(
                                onPressed: () {},
                                icon: Icon(
                                  Icons.circle,
                                  color: Color(0xFF63FF94),
                                  size: 13,
                                ),
                                style: TextButton.styleFrom(
                                  minimumSize: Size.zero,
                                  tapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
                                  backgroundColor: Color(0x4DE2E2E2),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                label: Text(
                                  'ACTIVE\nSETUP',
                                  style: GoogleFonts.jetBrainsMono(
                                    color: Color(0xFF63FF94),
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 15),
                          Divider(height: 2, color: Color(0xFFC6C6C6)),
                          SizedBox(height: 15),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                child: Column(
                                  children: [
                                    Text(
                                      'AMOUNT / CYCLE',
                                      style: GoogleFonts.hankenGrotesk(
                                        color: Color(0xFFC6C6C6),
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.baseline,
                                      textBaseline: TextBaseline.alphabetic,
                                      children: [
                                        Text(
                                          '\$250.00',
                                          style: GoogleFonts.hankenGrotesk(
                                            color: Color(0xFFF0F1F1),
                                            fontSize: 24,
                                            fontWeight: FontWeight.w900,
                                          ),
                                        ),
                                        SizedBox(width: 3),
                                        Text(
                                          'USD',
                                          style: GoogleFonts.jetBrainsMono(
                                            color: Color(0xFF29E376),
                                            fontSize: 14,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Container(
                                      width: 24,
                                      height: 24,
                                      decoration: BoxDecoration(
                                        color: Color(0x4DE2E2E2),
                                        borderRadius: BorderRadius.circular(2),
                                      ),
                                      child: Icon(
                                        Icons.account_balance,
                                        color: Color(0xFFF0F1F1),
                                        size: 15,
                                      ),
                                    ),
                                    SizedBox(width: 3),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        Text(
                                          'Main Checking',
                                          style: GoogleFonts.jetBrainsMono(
                                            color: Color(0xFFF0F1F1),
                                            fontSize: 14,
                                          ),
                                        ),
                                        Text(
                                          '•••• 4921',
                                          style: GoogleFonts.jetBrainsMono(
                                            color: Color(0xFFF0F1F1),
                                            fontSize: 14,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Recurrence Cadence',
                    style: GoogleFonts.hankenGrotesk(
                      color: Color(0xFF1A1C1C),
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    'Autopilot active',
                    style: GoogleFonts.jetBrainsMono(
                      color: Color(0xFF006D33),
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                    decoration: BoxDecoration(
                      color: Color(0xFFF3F3F4),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start, // left-align all lines
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Weekly',
                          style: GoogleFonts.hankenGrotesk(
                            fontWeight: FontWeight.w700,
                            color: const Color(0xFF1A1C1C),
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Every Monday',
                          style: GoogleFonts.hankenGrotesk(
                            fontWeight: FontWeight.w700,
                            color: const Color(0xFF5E5E5E),
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '4x per month',
                          style: GoogleFonts.jetBrainsMono(
                            fontWeight: FontWeight.w700,
                            color: const Color(0xFF006D33),
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                    decoration: BoxDecoration(
                      color: Color(0xFFF3F3F4),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start, // left-align all lines
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          children: [
                            Text(
                              'Bi-Weekly',
                              style: GoogleFonts.hankenGrotesk(
                                fontWeight: FontWeight.w700,
                                color: const Color(0xFF1A1C1C),
                                fontSize: 16,
                              ),
                            ),
                            TextButton(
                              onPressed: () {},

                              style: TextButton.styleFrom(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 6,
                                  vertical: 2,
                                ),
                                minimumSize: Size.zero,
                                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                backgroundColor: Color(0xFF63FF94),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),

                              child: Text(
                                'POPULAR',
                                style: GoogleFonts.jetBrainsMono(
                                  color: Color(0xFF005627),
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Every 2nd Friday',
                          style: GoogleFonts.hankenGrotesk(
                            fontWeight: FontWeight.w700,
                            color: const Color(0xFF5E5E5E),
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Payday cadence',
                          style: GoogleFonts.jetBrainsMono(
                            fontWeight: FontWeight.w700,
                            color: const Color(0xFF5E5E5E),
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                    decoration: BoxDecoration(
                      color: Color(0xFFF3F3F4),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start, // left-align all lines
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          children: [
                            Text(
                              'Monthly',
                              style: GoogleFonts.hankenGrotesk(
                                fontWeight: FontWeight.w700,
                                color: const Color(0xFF006D33),
                                fontSize: 16,
                              ),
                            ),
                            Icon(
                              Icons.check_circle_outline_outlined,
                              size: 15,
                              color: const Color(0xFF006D33),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '15th of month',
                          style: GoogleFonts.hankenGrotesk(
                            fontWeight: FontWeight.w700,
                            color: const Color(0xFF3C4A3D),
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '12 cycles / yr',
                          style: GoogleFonts.jetBrainsMono(
                            fontWeight: FontWeight.w700,
                            color: const Color(0xFF006D33),
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                    decoration: BoxDecoration(
                      color: Color(0xFFF3F3F4),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start, // left-align all lines
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          children: [
                            Text(
                              'Custom',
                              style: GoogleFonts.hankenGrotesk(
                                fontWeight: FontWeight.w700,
                                color: const Color(0xFF1A1C1C),
                                fontSize: 16,
                              ),
                            ),
                            Icon(Icons.tune_outlined, size: 15),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Quarterly / Bespoke',
                          style: GoogleFonts.hankenGrotesk(
                            fontWeight: FontWeight.w700,
                            color: const Color(0xFF5E5E5E),
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Configure rules',
                          style: GoogleFonts.jetBrainsMono(
                            fontWeight: FontWeight.w700,
                            color: const Color(0xFF5E5E5E),
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 5,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Execution Calendar',
                    style: GoogleFonts.hankenGrotesk(
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF5E5E5E),
                      fontSize: 20,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () {},
                    icon: Icon(
                      Icons.circle,
                      color: Color(0xFF63FF94),
                      size: 10,
                    ),

                    label: Text(
                      'Projected Debits',
                      style: GoogleFonts.jetBrainsMono(
                        color: Color(0xFF5E5E5E),
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
              calendar()
            ],
          ),
        ),
      ),
    );
  }
}
