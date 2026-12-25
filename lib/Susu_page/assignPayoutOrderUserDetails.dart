import 'dart:math';

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';

class Assignpayoutorderuserdetails extends StatefulWidget {
  const Assignpayoutorderuserdetails({super.key});

  @override
  State<Assignpayoutorderuserdetails> createState() =>
      _AssignpayoutorderuserdetailsState();
}

class _AssignpayoutorderuserdetailsState
    extends State<Assignpayoutorderuserdetails> {
  Widget susuMembers({
    required String name,
    String? image,
    String? Profilename,
    Color? color,
    required String due
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 48,
          height: 48,
          alignment: Alignment.center,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(12),
          ),
          child: image != null
              ? Image.asset(
            image,
            width: 48,
            height: 48,
            fit: BoxFit.cover,
          )
              : Text(
            Profilename ?? '',
            style: GoogleFonts.hankenGrotesk(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        const SizedBox(height: 4),

        Text(
          name,
          style: GoogleFonts.hankenGrotesk(
            color: const Color(0xFF1A1C1C),
            fontSize: 12,
            fontWeight: FontWeight.w700,
          ),
        ),
        SizedBox(height: 5,),
        Text(
          due,
          style: GoogleFonts.hankenGrotesk(
            color: const Color(0xFF3C4A3D),
            fontSize: 12,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
  List<String> options = [
    'All Events',
    'Contributions (2)',
    'Payout Round (1)',
    'Upcoming (2)',
  ];
  int selectedInt = 0;
  Widget Displaydashboard() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      spacing: 10,
      children: List.generate(options.length, (index) {
        final bool isSelected = selectedInt == index;
        return TextButton(
          onPressed: () {
            setState(() {
              selectedInt = index;
            });
          },
          style: TextButton.styleFrom(
            foregroundColor: isSelected ? Color(0xFFF0F1F1) : Color(0xFF5E5E5E),
            backgroundColor: isSelected ? Color(0xFF2F3131) : Color(0xFFF3F3F4),
          ),
          child: Text(
            options[index],
            style: GoogleFonts.hankenGrotesk(
              fontSize: 12,
              fontWeight: FontWeight.w700,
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
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back, color: Color(0xFF1A1C1C)),
        ),
        centerTitle: false,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Assign Payout Order',
              style: GoogleFonts.hankenGrotesk(
                color: Color(0xFF1A1C1C),
                fontSize: 20,
                fontWeight: FontWeight.w700,
              ),
            ),
            Text(
              'Step 3 of 4 · Susu Rotation',
              style: GoogleFonts.hankenGrotesk(
                color: Color(0xFF3C4A3D),
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        actionsPadding: EdgeInsets.symmetric(horizontal: 20),
        actions: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: const Color(0xFF006D33),
            ),
            child: const Icon(Icons.person_outline, color: Colors.white),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsetsGeometry.symmetric(horizontal: 20),
          child: Column(
            children: [
              Container(
                padding: EdgeInsetsGeometry.symmetric(
                  vertical: 8,
                  horizontal: 8,
                ),
                decoration: BoxDecoration(
                  color: Color(0xFFFFFFFF),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadiusGeometry.circular(12),
                          child: Image.asset('images/border.png'),
                        ),
                        SizedBox(width: 5),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  'Sarah Jenkins',
                                  style: GoogleFonts.hankenGrotesk(
                                    color: Color(0xFF1A1C1C),
                                    fontWeight: FontWeight.w700,
                                    fontSize: 20,
                                  ),
                                ),
                                TextButton(
                                  onPressed: null,
                                  style: TextButton.styleFrom(
                                    tapTargetSize:
                                        MaterialTapTargetSize.shrinkWrap,
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 4,
                                      vertical: 2,
                                    ),
                                    minimumSize: Size.zero,
                                    shape: RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadiusGeometry.circular(2),
                                    ),
                                    backgroundColor: Color(0xFF7EDDBF),
                                  ),
                                  child: Text(
                                    'PRO',
                                    style: GoogleFonts.hankenGrotesk(
                                      color: Color(0xFF006D33),
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Text(
                              '@sarahj · Joined Oct 2022',
                              style: GoogleFonts.jetBrainsMono(
                                color: Color(0xFF3C4A3D),
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                        TextButton.icon(
                          onPressed: null,
                          style: TextButton.styleFrom(
                            backgroundColor: Color(
                              0xFF006D33,
                            ).withValues(alpha: 0.2),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadiusGeometry.circular(12),
                            ),
                          ),
                          label: Text(
                            '100%\nScore',
                            style: GoogleFonts.hankenGrotesk(
                              fontSize: 12,
                              color: Color(0xFF006D33),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 12),
                    Container(
                      padding: EdgeInsets.symmetric(
                        vertical: 12,
                        horizontal: 12,
                      ),
                      decoration: BoxDecoration(
                        color: Color(0xFFF3F3F4),
                        borderRadius: BorderRadiusGeometry.circular(4),
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.groups_outlined,
                                      color: Color(0xFF006D33),
                                    ),
                                    SizedBox(width: 5),
                                    Text(
                                      'NYC Summer Trip 2025',
                                      style: GoogleFonts.hankenGrotesk(
                                        color: Color(0xFF3C4A3D),
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              TextButton(
                                onPressed: null,
                                style: TextButton.styleFrom(
                                  tapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 4,
                                    vertical: 2,
                                  ),
                                  minimumSize: Size.zero,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadiusGeometry.circular(
                                      2,
                                    ),
                                  ),
                                  backgroundColor: Color(0xFFE2E2E2),
                                ),
                                child: Text(
                                  'Hand 2 of 5',
                                  style: GoogleFonts.hankenGrotesk(
                                    color: Color(0xFF1A1C1C),
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 4),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                '\$2,500.00',
                                style: GoogleFonts.hankenGrotesk(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF1A1C1C),
                                ),
                              ),
                              Text(
                                'Nov 22, 2024',
                                style: GoogleFonts.jetBrainsMono(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF006D33),
                                ),
                              ),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Target Lump Sum Payout',
                                style: GoogleFonts.hankenGrotesk(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF3C4A3D),
                                ),
                              ),
                              Text(
                                'Scheduled Date',
                                style: GoogleFonts.hankenGrotesk(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF3C4A3D),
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
              SizedBox(height: 12),
              Container(
                padding: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                decoration: BoxDecoration(
                  color: Color(0xFFFFFFFF),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Pool Rotation\nTracker',
                          style: GoogleFonts.hankenGrotesk(
                            color: Color(0xFF1A1C1C),
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          'Cycle 2 of 5\nActive',
                          style: GoogleFonts.hankenGrotesk(
                            color: Color(0xFF3C4A3D),
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            children: [
                              Divider(
                                color: Color(0xFF006D33),
                                height: 8,
                                thickness: 8,
                                radius: BorderRadius.circular(12),
                              ),
                              Text(
                                '#1 Paid',
                                style: GoogleFonts.jetBrainsMono(
                                  color: Color(0xFF006D33),
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 5),
                        Expanded(
                          child: Column(
                            children: [
                              Divider(
                                color: Color(0xFFFAE500),
                                height: 8,
                                thickness: 8,
                                radius: BorderRadius.circular(12),
                              ),
                              Text(
                                '#2 Due',
                                style: GoogleFonts.jetBrainsMono(
                                  color: Color(0xFF1A1C1C),
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 5),
                        Expanded(
                          child: Column(
                            children: [
                              Divider(
                                color: Color(0xFFE8E8E8),
                                height: 8,
                                thickness: 8,
                                radius: BorderRadius.circular(12),
                              ),
                              Text(
                                '#3 Payout',
                                style: GoogleFonts.jetBrainsMono(
                                  color: Color(0xFF3C4A3D),
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 5),
                        Expanded(
                          child: Column(
                            children: [
                              Divider(
                                color: Color(0xFFE8E8E8),
                                height: 8,
                                thickness: 8,
                                radius: BorderRadius.circular(12),
                              ),
                              Text(
                                '#4',
                                style: GoogleFonts.jetBrainsMono(
                                  color: Color(0xFF3C4A3D),
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 5),
                        Expanded(
                          child: Column(
                            children: [
                              Divider(
                                color: Color(0xFFE8E8E8),
                                height: 8,
                                thickness: 8,
                                radius: BorderRadius.circular(12),
                              ),
                              Text(
                                '#5',
                                style: GoogleFonts.jetBrainsMono(
                                  color: Color(0xFF3C4A3D),
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          width: 157,
                          height: 109.5,

                          padding: EdgeInsets.symmetric(
                            vertical: 12,
                            horizontal: 12,
                          ),
                          decoration: BoxDecoration(
                            color: Color(0xFFF3F3F4),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Contributed So Far',
                                style: GoogleFonts.hankenGrotesk(
                                  color: Color(0xFF3C4A3D),
                                  fontWeight: FontWeight.w700,
                                  fontSize: 12,
                                ),
                              ),
                              Text(
                                '\$1,000.00',
                                style: GoogleFonts.hankenGrotesk(
                                  color: Color(0xFF1A1C1C),
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20,
                                ),
                              ),
                              Text(
                                '40% of share\ncomplete',
                                style: GoogleFonts.jetBrainsMono(
                                  color: Color(0xFF006D33),
                                  // fontWeight: FontWeight.w700,
                                  fontSize: 11,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          width: 157,
                          height: 109.5,
                          padding: EdgeInsets.symmetric(
                            vertical: 12,
                            horizontal: 12,
                          ),
                          decoration: BoxDecoration(
                            color: Color(0xFFF3F3F4),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Next Hand Payout',
                                style: GoogleFonts.hankenGrotesk(
                                  color: Color(0xFF3C4A3D),
                                  fontWeight: FontWeight.w700,
                                  fontSize: 12,
                                ),
                              ),
                              Text(
                                '+\$2,500.00',
                                style: GoogleFonts.hankenGrotesk(
                                  color: Color(0xFF1A1C1C),
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20,
                                ),
                              ),
                              Text(
                                'Due in 12 days',
                                style: GoogleFonts.jetBrainsMono(
                                  color: Color(0xFF3C4A3D),
                                  // fontWeight: FontWeight.w700,
                                  fontSize: 11,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 12),
              Container(
                padding: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                decoration: BoxDecoration(
                  color: Color(0xFF2F3131),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: const Color(0xFF006D33),
                          ),
                          child: Center(
                            child: FaIcon(
                              FontAwesomeIcons.shieldHeart,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        SizedBox(width: 5),
                        Row(
                          children: [
                            Text(
                              'SMART ESCROW GUARD',
                              style: GoogleFonts.hankenGrotesk(
                                color: Color(0xFF63FF94),
                                fontWeight: FontWeight.w700,
                                fontSize: 20,
                              ),
                            ),
                            SizedBox(width: 4),
                            TextButton(
                              onPressed: null,
                              style: TextButton.styleFrom(
                                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                padding: EdgeInsets.symmetric(
                                  horizontal: 4,
                                  vertical: 2,
                                ),
                                minimumSize: Size.zero,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadiusGeometry.circular(
                                    2,
                                  ),
                                ),
                                backgroundColor: Color(
                                  0xFFEEEEEE,
                                ).withValues(alpha: 0.2),
                              ),
                              child: Text(
                                'Locked',
                                style: GoogleFonts.hankenGrotesk(
                                  color: Color(0xFFFFFFFF),
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text:
                                'Hand #2 disbursement is fully guaranteed and backed by collateral vault. Funds will route directly to  ',
                            style: GoogleFonts.hankenGrotesk(
                              color: Color(0xFFE8E8E8),
                              fontSize: 13,
                            ),
                          ),
                          TextSpan(
                            text: 'Chase Checking (•••• 4921)',
                            style: GoogleFonts.hankenGrotesk(
                              color: Color(0xFFFFFFFF),
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          TextSpan(
                            text: ' upon Cycle 2 close.',
                            style: GoogleFonts.hankenGrotesk(
                              color: Color(0xFFE8E8E8),
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 12),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Color(0xFFEEEEEE).withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(2),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Auto-Debit (\$500.00 / Nov 15)',
                            style: GoogleFonts.hankenGrotesk(
                              color: Color(0xFFF0F1F1),
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Icon(
                            Icons.circle,
                            color: Color(0xFF63FF94),
                            size: 17,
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
                    'Timeline & Ledger',
                    style: GoogleFonts.hankenGrotesk(
                      color: Color(0xFF1A1C1C),
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    '5 Events Total',
                    style: GoogleFonts.jetBrainsMono(
                      color: Color(0xFF3C4A3D),
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Displaydashboard(),
              ),
              SizedBox(height: 12),
              Container(
                padding: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                decoration: BoxDecoration(
                  color: Color(0xFFFFFFFF),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  contentPadding: EdgeInsets.zero,
                  horizontalTitleGap: 8,
                  minLeadingWidth: 36,
                  isThreeLine: true,
                  leading: Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: Color(0xFF006D33).withValues(alpha: 0.20),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: Container(
                        width: 20,
                        height: 20,
                        decoration: BoxDecoration(
                          color: Color(0xFF006D33),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Center(
                          child: Icon(
                            Icons.check,
                            color: Color(0xFFFFFFFF),
                            size: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                  title: Text(
                    'Cycle 1 Contribution',
                    style: GoogleFonts.hankenGrotesk(
                      color: Color(0xFF1A1C1C),
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  subtitle: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Cleared · Instant ACH Transfer',
                        style: GoogleFonts.hankenGrotesk(
                          color: const Color(0xFF3C4A3D),
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),

                      const SizedBox(height: 4),

                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 4,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFE2E2E2),
                              borderRadius: BorderRadius.circular(2),
                            ),
                            child: Text(
                              'TX-90412',
                              style: GoogleFonts.hankenGrotesk(
                                color: const Color(0xFF3C4A3D),
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),

                          const SizedBox(width: 4),

                          const Icon(
                            Icons.receipt_long_outlined,
                            color: Color(0xFF006D33),
                            size: 15,
                          ),

                          const SizedBox(width: 2),

                          Flexible(
                            child: Text(
                              'Receipt Verified',
                              style: GoogleFonts.hankenGrotesk(
                                color: const Color(0xFF006D33),
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  trailing: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        r'-$500.00',
                        style: GoogleFonts.jetBrainsMono(
                          color: const Color(0xFF1A1C1C),
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Nov 08, 2024',
                        style: GoogleFonts.jetBrainsMono(
                          color: const Color(0xFF3C4A3D),
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 12),
              Container(
                padding: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                decoration: BoxDecoration(
                  color: Color(0xFFFFFFFF),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  contentPadding: EdgeInsets.zero,
                  horizontalTitleGap: 8,
                  minLeadingWidth: 36,
                  isThreeLine: true,
                  leading: Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: Color(0xFFFAE500),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      Icons.pending_actions,
                      color: Color(0xFF1F1C00),
                    ),
                  ),
                  title: Text(
                    'Cycle 1 Contribution',
                    style: GoogleFonts.hankenGrotesk(
                      color: Color(0xFF1A1C1C),
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  subtitle: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Debits in 2 days (Auto-Debit)',
                        style: GoogleFonts.hankenGrotesk(
                          color: const Color(0xFF695F00),
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),

                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 4,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFE2E2E2),
                          borderRadius: BorderRadius.circular(2),
                        ),
                        child: Text(
                          'Pre-authorized via Chase',
                          style: GoogleFonts.hankenGrotesk(
                            color: const Color(0xFF3C4A3D),
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                  trailing: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        r'-$500.00',
                        style: GoogleFonts.jetBrainsMono(
                          color: const Color(0xFF1A1C1C),
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Nov 08, 2024',
                        style: GoogleFonts.jetBrainsMono(
                          color: const Color(0xFF3C4A3D),
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 12),
              Container(
                padding: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xFF006D33).withValues(alpha: 0.2),
                      Color(0xFFFFFFFF),
                      Color(0xFFFFFFFF),
                    ],
                  ),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: const Color(0xFF00D66B),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.card_giftcard_outlined,
                            color: Color(0xFF005627),
                            size: 18,
                          ),
                        ),

                        const SizedBox(width: 8),

                        Expanded(
                          child: Text(
                            'Target Payout Round (Hand #2)',
                            style: GoogleFonts.hankenGrotesk(
                              color: const Color(0xFF006D33),
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),

                        const SizedBox(width: 8),

                        Text(
                          r'+$2,500.00',
                          style: GoogleFonts.jetBrainsMono(
                            color: const Color(0xFF006D33),
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 12),
                    Container(
                      padding: EdgeInsets.symmetric(
                        vertical: 12,
                        horizontal: 12,
                      ),
                      decoration: BoxDecoration(
                        color: Color(0xFFFFFFFF),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Recipient',
                                style: GoogleFonts.hankenGrotesk(
                                  color: const Color(0xFF1A1C1C),
                                  fontSize: 12,
                                ),
                              ),
                              Text(
                                'Sarah Jenkins (Hand Owner)',
                                style: GoogleFonts.hankenGrotesk(
                                  color: const Color(0xFF1A1C1C),
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Disbursement\nWindow',
                                style: GoogleFonts.hankenGrotesk(
                                  color: const Color(0xFF3C4A3D),
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                'Nov 22, 2024 · 09:00 AM\nEST',
                                style: GoogleFonts.jetBrainsMono(
                                  color: const Color(0xFF3C4A3D),
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Target Account',
                                style: GoogleFonts.hankenGrotesk(
                                  color: const Color(0xFF3C4A3D),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              Text(
                                'Chase Checking (...4921)',
                                style: GoogleFonts.jetBrainsMono(
                                  color: const Color(0xFF3C4A3D),
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 12),
                    Row(
                      children: [
                        Icon(Icons.lock, color: Color(0xFF006D33), size: 14),
                        Text(
                          'Funds secured in Susu smart pool reserve',
                          style: GoogleFonts.jetBrainsMono(
                            color: Color(0xFF006D33),
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 12),
              Container(
                padding: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                decoration: BoxDecoration(
                  color: Color(0xFFFFFFFF),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  contentPadding: EdgeInsets.zero,
                  horizontalTitleGap: 8,
                  minLeadingWidth: 36,
                  isThreeLine: true,
                  leading: Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: Color(0xFFE8E8E8),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      Icons.event_repeat_outlined,
                      color: Color(0xFF3C4A3D),
                    ),
                  ),
                  title: Text(
                    'Cycle 1 Contribution',
                    style: GoogleFonts.hankenGrotesk(
                      color: Color(0xFF1A1C1C),
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  subtitle: Text(
                    'Scheduled Automatic Debit',
                    style: GoogleFonts.hankenGrotesk(
                      color: const Color(0xFF3C4A3D),
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  trailing: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        r'-$500.00',
                        style: GoogleFonts.jetBrainsMono(
                          color: const Color(0xFF1A1C1C),
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Nov 08, 2024',
                        style: GoogleFonts.jetBrainsMono(
                          color: const Color(0xFF3C4A3D),
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 12),
              Container(
                padding: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                decoration: BoxDecoration(
                  color: Color(0xFFFFFFFF),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  contentPadding: EdgeInsets.zero,
                  horizontalTitleGap: 8,
                  minLeadingWidth: 36,
                  isThreeLine: true,
                  leading: Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: Color(0xFFE8E8E8),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(Icons.flag_outlined, color: Color(0xFF3C4A3D)),
                  ),
                  title: Text(
                    'Final Rotation Close',
                    style: GoogleFonts.hankenGrotesk(
                      color: Color(0xFF1A1C1C),
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  subtitle: Text(
                    'Cycle 5 of 5 · Pool Complete',
                    style: GoogleFonts.hankenGrotesk(
                      color: const Color(0xFF3C4A3D),
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  trailing: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        r'-$500.00',
                        style: GoogleFonts.jetBrainsMono(
                          color: const Color(0xFF3C4A3D),
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Jan 03, 2025',
                        style: GoogleFonts.jetBrainsMono(
                          color: const Color(0xFF3C4A3D),
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 24),
              Container(
                padding: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                decoration: BoxDecoration(
                  color: Color(0xFFFFFFFF),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment:  MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Rotation Circle Hand Mates',
                          style: GoogleFonts.hankenGrotesk(
                            fontWeight: FontWeight.w700,
                            fontSize: 20,
                            color: Color(0xFF1A1C1C),
                          ),
                        ),
                        Text(
                          '5 Members',
                          style: GoogleFonts.hankenGrotesk(
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                            color: Color(0xFF006D33),
                          ),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        susuMembers(
                          name: 'Sarah',
                          image: 'images/border.png',
                          due: 'Hand #1'
                        ),
                        SizedBox(width: 4,),
                        susuMembers(
                          name: 'Michael',
                          Profilename: 'MJ',
                          color: Colors.purple,
                          due: 'Hand #2'
                        ),
                        SizedBox(width: 4,),
                        susuMembers(
                          name: 'Michael',
                          Profilename: 'MJ',
                          color: Colors.purple,
                          due: 'Hand #3'
                        ),
                        SizedBox(width: 4,),

                        susuMembers(
                          name: 'Sarah',
                          image: 'images/border.png',
                          due: 'Hand #4'
                        ),
                        SizedBox(width: 4,),
                        susuMembers(
                          name: 'Michael',
                          Profilename: 'MJ',
                          color: Colors.purple,
                          due: 'Hand #5'
                        ),
                      ],
                    ),

                  ],
                ),
              ),
              SizedBox(height: 48,),
              Center(
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFFFAE500),
                    fixedSize: Size(350, 56),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Download Member Statement",
                          style: GoogleFonts.hankenGrotesk(
                            fontSize: 20,
                            color: Color(0xFF1F1C00),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(width: 8),

                        Icon(
                          Icons.file_download,
                          size: 16,
                          color: Color(0xFF1F1C00),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: 12),
              Center(
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFFEEEEEE),
                    fixedSize: Size(350, 56),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.gavel_outlined,
                          size: 16,
                          color: Color(0xFF1F1C00),
                        ),
                        Text(
                          "View Susu Pool Agreement & Rules",
                          style: GoogleFonts.hankenGrotesk(
                            fontSize: 16,
                            color: Color(0xFF1F1C00),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(width: 8),


                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: 12,),
              TextButton.icon(
                onPressed: null,
                icon: Icon(Icons.lock_outline,color: Color(0xFF6C7B6C),),
                label: Text(
                  textAlign: TextAlign.center,
                  '256-Bit FDIC Insured Escrow Custody',
                  style: GoogleFonts.hankenGrotesk(
                    color: Color(0xFF6C7B6C),
                    fontSize: 11,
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
