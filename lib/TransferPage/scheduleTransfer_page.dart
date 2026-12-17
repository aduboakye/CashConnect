import 'dart:math';

import 'package:cashconnect_fanancial_suite/TransferPage/customSchedulepayment.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class ScheduletransferPage extends StatefulWidget {
  const ScheduletransferPage({super.key});

  @override
  State<ScheduletransferPage> createState() => _ScheduletransferPageState();
}

class _ScheduletransferPageState extends State<ScheduletransferPage> {
  bool isEnabled = true;
  bool isTrue = true;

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

          //const SizedBox(height: 12),

          CalendarDatePicker(
            initialDate: selectedDate,
            firstDate: DateTime(2026),
            lastDate: DateTime(2050, 12, 31),
            onDateChanged: (date) {
              setState(() {
                selectedDate = date;
              });
            },
          ),
          // SizedBox(height: 12,),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            decoration: BoxDecoration(
              color: Color(0xFFF3F3F4),
              borderRadius: BorderRadius.circular(8),
            ),
            child: ListTile(
              leading: Icon(
                Icons.event_repeat_outlined,
                color: Color(0xFF006D33),
              ),
              title: Text(
                'First debit on Friday, Nov 15, 2024',
                style: GoogleFonts.hankenGrotesk(
                  color: Color(0xFF1A1C1C),
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
              subtitle: Text(
                'Repeats monthly on the 15th • Estimated arrival instant',
                style: GoogleFonts.hankenGrotesk(
                  color: Color(0xFF5E5E5E),
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 12,
          ),
          child: Center(
            heightFactor: 1,
            child: ElevatedButton.icon(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFAE500),
                fixedSize: const Size(350, 56),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              icon: const Icon(
                Icons.check_circle_outline,
                color: Color(0xFF1F1C00),
              ),
              label: Text(
                'Save Schedule',
                style: GoogleFonts.hankenGrotesk(
                  fontSize: 16,
                  color: const Color(0xFF1F1C00),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.only(left: 20,top:65,right: 20 ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      IconButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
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
                      Row(
                        children: [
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
                      )
                    ],
                  ),
                ],
              ),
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
                  GestureDetector(
                    onTap: (){
                      setState(() {
                        showModalBottomSheet(
                          context: context,
                          isScrollControlled: true,
                          clipBehavior: Clip.antiAlias,
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.vertical(
                              top: Radius.circular(24),
                            ),
                          ),
                          builder: (context) {
                            return const Customschedulepayment();
                          },
                        );
                      });
                    },
                    child: Container(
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
                  ),
                ],
              ),
              SizedBox(height: 5),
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
              calendar(),
              SizedBox(height: 24),

              SizedBox(
                width: double.infinity,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextButton.icon(
                      onPressed: null,
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.zero,
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        alignment: Alignment.centerLeft,
                      ),
                      icon: Icon(
                        Icons.shield,
                        color: Color(0xFF006D33),
                      ),
                      label: Text(
                        'CashPay Smart Guardrails',
                        style: GoogleFonts.hankenGrotesk(
                          color: Color(0xFF1A1C1C),
                          fontSize: 20,
                        ),
                      ),
                    ),
                    SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFFFFF),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: ListTile(
                        contentPadding: EdgeInsets.zero,
                        horizontalTitleGap: 8,

                        leading: Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: const Color(0xFF6AF3AF),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.shield_outlined,
                            color: Color(0xFF006D33),
                          ),
                        ),

                        title: Row(
                          children: [
                            Flexible(
                              child: Text(
                                r'Skip if balance < $500',
                                style: GoogleFonts.hankenGrotesk(
                                  color: const Color(0xFF1A1C1C),
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),

                            const SizedBox(width: 4),

                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 4,
                                vertical: 2,
                              ),
                              color: const Color(0xFF8DAF9D),
                              child: Text(
                                'PRO',
                                style: GoogleFonts.jetBrainsMono(
                                  color: const Color(0xFF006D33),
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),

                        subtitle: Text(
                          'Repeats monthly on the 15th • Estimated arrival instant',
                          style: GoogleFonts.hankenGrotesk(
                            color: const Color(0xFF5E5E5E),
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),

                        trailing: Switch(
                          value: isEnabled,
                          activeThumbColor: Colors.white,
                          activeTrackColor: const Color(0xFF006D33),
                          inactiveThumbColor: Colors.white,
                          inactiveTrackColor: const Color(0xFFE8E8E8),
                          onChanged: (value) {
                            setState(() {
                              isEnabled = value;
                            });
                          },
                        ),
                      ),
                    ),
                    Divider(
                      height: 1,
                      thickness: 1,
                      color: Color(0xFF5E5E5E),
                    ),
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFFFFF),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: ListTile(
                        contentPadding: EdgeInsets.zero,
                        horizontalTitleGap: 8,

                        leading: Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: const Color(0xFFEEEEEE),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.notifications_active_outlined,
                            color: Color(0xFF1A1C1C),
                          ),
                        ),

                        title: Text(
                          'Notify 24 hours prior',
                          style: GoogleFonts.hankenGrotesk(
                            color: const Color(0xFF1A1C1C),
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),

                        subtitle: Text(
                          'Sends a push alert with 1-tap snooze before funds transfer.',
                          style: GoogleFonts.hankenGrotesk(
                            color: const Color(0xFF5E5E5E),
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),

                        trailing: Switch(
                          value: isTrue,
                          activeThumbColor: Colors.white,
                          activeTrackColor: const Color(0xFF006D33),
                          inactiveThumbColor: Colors.white,
                          inactiveTrackColor: const Color(0xFFE8E8E8),
                          onChanged: (value) {
                            setState(() {
                              isTrue = value;
                            });
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24,),
              TextButton.icon(
                onPressed: () {},
                icon: Icon(
                  Icons.lock_clock_outlined,
                  color: Color(0xFF5E5E5E),
                  size: 15,
                ),

                label: Text(
                  textAlign: TextAlign.center,
                  'FDIC-insured partner deposits • Cancel or pause anytime',
                  style: GoogleFonts.jetBrainsMono(
                    color: Color(0xFF5E5E5E),
                    fontSize: 12,

                  ),
                ),
              ),
              SizedBox(height: 24,),
              TextButton(
                onPressed: () {},

                child: Text(
                  textAlign: TextAlign.center,
                  'DISMISS AND DISCARD CHANGES',
                  style: GoogleFonts.hankenGrotesk(
                    color: Color(0xFF5E5E5E),
                    fontSize: 14,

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
