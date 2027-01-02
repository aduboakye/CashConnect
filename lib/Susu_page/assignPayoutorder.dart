import 'dart:math';

import 'package:cashconnect_fanancial_suite/Susu_page/assignPayoutOrderUserDetails.dart';
import 'package:cashconnect_fanancial_suite/Susu_page/customSusu_Schedule.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Assignpayoutorder extends StatefulWidget {
  const Assignpayoutorder({super.key});

  @override
  State<Assignpayoutorder> createState() => _AssignpayoutorderState();
}

class _AssignpayoutorderState extends State<Assignpayoutorder> {
  Widget susumember({
    required String name,
    String? image,
    String? profilename,
    String? subtext,
    IconData? icon,
    Color? color,
    Color? profilenamecolor,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Badge(
          alignment: Alignment.bottomRight,
          backgroundColor: Color(0xFF006D33),
          padding: EdgeInsets.zero,
          isLabelVisible: subtext != null || icon != null,

          label: subtext != null
              ? Text(
                  subtext,
                  style: GoogleFonts.hankenGrotesk(
                    color: profilenamecolor,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                )
              : icon != null
              ? Icon(icon, size: 12, color: const Color(0xFFEEEEEE))
              : null,

          child: Container(
            width: 40,
            height: 40,
            alignment: Alignment.center,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(12),
            ),
            child: image != null
                ? Image.asset(image, width: 40, height: 40, fit: BoxFit.cover)
                : profilename != null
                ? Text(
                    profilename,
                    style: GoogleFonts.hankenGrotesk(
                      color: profilenamecolor,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  )
                : const Icon(Icons.person, color: Color(0xFF006D33)),
          ),
        ),

        const SizedBox(height: 8),

        Text(
          name,
          style: GoogleFonts.hankenGrotesk(
            color: const Color(0xFFF0F1F1),
            fontSize: 12,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }

  List<String> orderSchedule = ['Organizer Direct', 'Fair Draw'];
  List<IconData> orderScheduleIcon = [
    Icons.edit_calendar,
    Icons.casino_outlined,
  ];
  int selectedorderSchedule = 0;
  Widget scheduleoption() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(orderSchedule.length, (index) {
        final text = orderSchedule[index];
        bool isSelected = selectedorderSchedule == index;
        return TextButton.icon(
          onPressed: () {
            setState(() {
              selectedorderSchedule = index;
            });
          },
          style: TextButton.styleFrom(
            backgroundColor: isSelected
                ? Color(0xFFFFFFFF)
                : Colors.transparent,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          icon: Icon(
            orderScheduleIcon[index],
            color: isSelected ? Color(0xFF006D33) : Color(0xFFF0F1F1),
          ),
          label: Text(
            text,
            style: GoogleFonts.hankenGrotesk(
              color: isSelected ? Color(0xFF1A1C1C) : Color(0xFFF0F1F1),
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
                //fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        actionsPadding: EdgeInsets.symmetric(horizontal: 20),
        actions: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Color(0xFF006D33),
            ),
            child: Icon(
              Icons.person_outline,
              color: Color(0xFFFFFFFF),
              size: 15,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 258.7,
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: Color(0xFFEEEEEE),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Icon(Icons.circle, color: Color(0xFF00D66B), size: 12),
                    SizedBox(width: 4),
                    Text(
                      'STEP 3 OF 4 · SUSU ROTATION SETUP',
                      style: GoogleFonts.hankenGrotesk(
                        color: Color(0xFF3C4A3D),
                        fontSize: 12,
                        //fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10),

              Container(
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 24),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  gradient: RadialGradient(
                    center: Alignment.topRight,
                    stops: [0.0, 1.0],
                    radius: 0.5,

                    colors: [Color(0xFF006D33), Color(0xFF2F3131)],
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.beach_access,
                          color: Color(0xFF63FF94),
                          size: 24,
                        ),

                        const SizedBox(width: 6),

                        Expanded(
                          child: Text(
                            'NYC Summer Trip 2025',
                            style: GoogleFonts.hankenGrotesk(
                              color: const Color(0xFFFFFFFF),
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),

                        const SizedBox(width: 8),

                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF006D33),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            'Susu Pool',
                            style: GoogleFonts.hankenGrotesk(
                              color: const Color(0xFF63FF94),
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 3),
                    Text(
                      r'Target Pot: $2,500.00 • 5 Members',
                      style: GoogleFonts.hankenGrotesk(
                        color: const Color(0xFFDADADA),
                        fontSize: 12,
                        //fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          width: 145,
                          padding: EdgeInsets.symmetric(
                            vertical: 12,
                            horizontal: 12,
                          ),
                          decoration: BoxDecoration(
                            color: Color(0x4DE2E2E2),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Cycle Payout',
                                style: GoogleFonts.hankenGrotesk(
                                  color: const Color(0xFFDADADA),
                                  fontSize: 12,
                                  //fontWeight: FontWeight.w700,
                                ),
                              ),
                              Text(
                                r'$500.00',
                                style: GoogleFonts.hankenGrotesk(
                                  color: const Color(0xFFFFFFFF),
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                'Bi-Weekly',
                                style: GoogleFonts.hankenGrotesk(
                                  color: const Color(0xFF63FF94),
                                  fontSize: 12,
                                  //fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          width: 145,
                          height: 88,
                          padding: EdgeInsets.symmetric(
                            vertical: 12,
                            horizontal: 12,
                          ),
                          decoration: BoxDecoration(
                            color: Color(0x4DE2E2E2),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Slots Assigned',
                                style: GoogleFonts.hankenGrotesk(
                                  color: const Color(0xFFDADADA),
                                  fontSize: 12,
                                  //fontWeight: FontWeight.w700,
                                ),
                              ),
                              Row(
                                children: [
                                  Text(
                                    '2',
                                    style: GoogleFonts.hankenGrotesk(
                                      color: const Color(0xFFFFFFFF),
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    '/ 5 ready',
                                    style: GoogleFonts.hankenGrotesk(
                                      color: const Color(0xFFDADADA),
                                      fontSize: 12,
                                      //fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(
                                width: 100,
                                child: LinearProgressIndicator(
                                  value: 0.6,
                                  color: const Color(0xFF63FF94),
                                  backgroundColor: const Color(0xFFFFFFFF),
                                  borderRadius: BorderRadius.circular(12),
                                  minHeight: 6,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 24),
                    //
                    //
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                      decoration: BoxDecoration(
                        color: Color(0x4DE2E2E2),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: scheduleoption(),
                    ),
                    SizedBox(height: 5),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Member Roster (5)',
                          style: GoogleFonts.hankenGrotesk(
                            color: const Color(0xFFDADADA),
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          '3 Unassigned',
                          style: GoogleFonts.hankenGrotesk(
                            color: const Color(0xFFFAE500),
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 5),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        spacing: 10,
                        children: [
                          susumember(
                            name: 'Alex (You)',
                            image: 'images/border.png',
                            subtext: '1',
                          ),

                          susumember(
                            name: 'Sarah',
                            image: 'images/border.png',
                            subtext: '1',
                          ),
                          susumember(
                            name: 'Elena',
                            image: 'images/border.png',
                            subtext: '2',
                          ),
                          susumember(
                            name: 'Michael',
                            profilename: 'MC',
                            color: Color(0x4DE2E2E2),
                            icon: Icons.help,
                          ),
                          susumember(
                            name: 'David',
                            profilename: 'DK',
                            color: Color(0xFFEEEEEE),
                            icon: Icons.help,
                          ),

                          //susumember(name: 'Alex (You)', t),
                        ],
                      ),
                    ),

                    //susumember(name: 'Sarah', image: 'images/border.png'),
                  ],
                ),
              ),
              SizedBox(height: 24),
              Text(
                'Payout Schedule',
                style: GoogleFonts.hankenGrotesk(
                  color: const Color(0xFF1A1C1C),
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      'Each member receives the full \$500.00 \nlump-sum pot.',
                      style: GoogleFonts.hankenGrotesk(
                        color: const Color(0xFF3C4A3D),
                        fontSize: 16,
                      ),
                    ),
                  ),
                  Icon(Icons.view_day_outlined, color: Color(0xFF006D33)),
                ],
              ),
              SizedBox(height: 12),
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [
                    Expanded(
                      child: Column(
                        children: [
                          Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              color: Color(0xFF006D33),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Center(
                              child: Text(
                                '1',
                                style: GoogleFonts.jetBrainsMono(
                                  color: Color(0xFFFFFFFF),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: VerticalDivider(
                              width: 20,
                              thickness: 1,
                              color: Color(0xFF3C4A3D),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 8),
                    Container(
                      width: 320,
                      padding: EdgeInsets.symmetric(
                        vertical: 12,
                        horizontal: 12,
                      ),
                      decoration: BoxDecoration(
                        color: Color(0xFFFFFFFF),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                child: Row(
                                  children: [
                                    Text(
                                      'Nov 08, 2024',
                                      style: GoogleFonts.jetBrainsMono(
                                        color: Color(0xFF3C4A3D),
                                        fontSize: 12,
                                      ),
                                    ),
                                    SizedBox(width: 3),
                                    Container(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 8,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Color(0xABE2E2E2),
                                        //borderRadius: BorderRadius.circular(12),
                                        shape: BoxShape.rectangle,
                                      ),
                                      child: Text(
                                        'CYCLE 1',
                                        style: GoogleFonts.hankenGrotesk(
                                          color: Color(0xFF3C4A3D),
                                          fontSize: 10,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 8),
                                decoration: BoxDecoration(
                                  color: Color(0xFFA3B6A8),
                                  //borderRadius: BorderRadius.circular(12),
                                  shape: BoxShape.rectangle,
                                ),
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.check_circle_outline,
                                      color: Color(0xFF006D33),
                                      size: 12,
                                    ),
                                    SizedBox(width: 2),
                                    Text(
                                      'Locked',
                                      style: GoogleFonts.hankenGrotesk(
                                        color: Color(0xFF006D33),
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 4),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.asset('images/border.png'),
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Text(
                                        'Alex M.',
                                        style: GoogleFonts.hankenGrotesk(
                                          color: Color(0xFF1A1C1C),
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 8,
                                        ),
                                        decoration: BoxDecoration(
                                          color: Color(0xABE2E2E2),
                                          //borderRadius: BorderRadius.circular(12),
                                          shape: BoxShape.rectangle,
                                        ),
                                        child: Text(
                                          'Host',
                                          style: GoogleFonts.hankenGrotesk(
                                            color: Color(0xFF3C4A3D),
                                            fontSize: 10,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Text(
                                    'Chase •••• 4921',
                                    style: GoogleFonts.jetBrainsMono(
                                      color: Color(0xFF3C4A3D),
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '+\$500.00',
                                    style: GoogleFonts.hankenGrotesk(
                                      color: Color(0xFF1A1C1C),
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    'Auto-Disburse',
                                    style: GoogleFonts.jetBrainsMono(
                                      color: Color(0xFF3C4A3D),
                                      fontSize: 11,
                                    ),
                                  ),
                                ],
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
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          const Assignpayoutorderuserdetails(),
                    ),
                  );
                },
                child: IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,

                    children: [
                      Expanded(
                        child: Column(
                          children: [
                            Container(
                              width: 32,
                              height: 32,
                              decoration: BoxDecoration(
                                color: Color(0xFF006D33),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Center(
                                child: Text(
                                  '2',
                                  style: GoogleFonts.jetBrainsMono(
                                    color: Color(0xFFFFFFFF),
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ),
                            Expanded(
                              child: VerticalDivider(
                                width: 20,
                                thickness: 1,
                                color: Color(0xFF3C4A3D),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 8),
                      Container(
                        width: 320,
                        padding: EdgeInsets.symmetric(
                          vertical: 12,
                          horizontal: 12,
                        ),
                        decoration: BoxDecoration(
                          color: Color(0xFFFFFFFF),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  child: Row(
                                    children: [
                                      Text(
                                        'Nov 08, 2024',
                                        style: GoogleFonts.jetBrainsMono(
                                          color: Color(0xFF3C4A3D),
                                          fontSize: 12,
                                        ),
                                      ),
                                      SizedBox(width: 3),
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 8,
                                        ),
                                        decoration: BoxDecoration(
                                          color: Color(0xABE2E2E2),
                                          //borderRadius: BorderRadius.circular(12),
                                          shape: BoxShape.rectangle,
                                        ),
                                        child: Text(
                                          'CYCLE 2',
                                          style: GoogleFonts.hankenGrotesk(
                                            color: Color(0xFF3C4A3D),
                                            fontSize: 10,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            CustomsusuSchedule(),
                                      ),
                                    );
                                  },
                                  child: Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 8,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Color(0xFFEEEEEE),
                                      borderRadius: BorderRadius.circular(4),
                                      shape: BoxShape.rectangle,
                                    ),
                                    child: Row(
                                      children: [
                                        Icon(
                                          Icons.swap_vert,
                                          color: Color(0xFF1A1C1C),
                                          size: 12,
                                        ),
                                        SizedBox(width: 2),
                                        Text(
                                          'Reorder',
                                          style: GoogleFonts.hankenGrotesk(
                                            color: Color(0xFF1A1C1C),
                                            fontSize: 12,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 4),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: Image.asset('images/border.png'),
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Text(
                                          'Sarah Jenkins',
                                          style: GoogleFonts.hankenGrotesk(
                                            color: Color(0xFF1A1C1C),
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        Icon(
                                          Icons.verified,
                                          color: Color(0xFF006D33),
                                          size: 14,
                                        ),
                                      ],
                                    ),
                                    Text(
                                      '@sarahj',
                                      style: GoogleFonts.jetBrainsMono(
                                        color: Color(0xFF3C4A3D),
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ],
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      '+\$500.00',
                                      style: GoogleFonts.hankenGrotesk(
                                        color: Color(0xFF1A1C1C),
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(
                                      'Wells Fargo ••••\n1102',
                                      style: GoogleFonts.jetBrainsMono(
                                        color: Color(0xFF3C4A3D),
                                        fontSize: 11,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 24),
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [
                    Expanded(
                      child: Column(
                        children: [
                          Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              color: Color(0xFFFAE500),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Center(
                              child: Text(
                                '3',
                                style: GoogleFonts.jetBrainsMono(
                                  color: Color(0xFF1F1C00),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: VerticalDivider(
                              width: 20,
                              thickness: 1,
                              color: Color(0xFF3C4A3D),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 8),
                    Container(
                      width: 320,
                      padding: EdgeInsets.symmetric(
                        vertical: 12,
                        horizontal: 12,
                      ),
                      decoration: BoxDecoration(
                        color: Color(0xFFFFFFFF),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                child: Row(
                                  children: [
                                    Text(
                                      'Nov 08, 2024',
                                      style: GoogleFonts.jetBrainsMono(
                                        color: Color(0xFF3C4A3D),
                                        fontSize: 12,
                                      ),
                                    ),
                                    SizedBox(width: 3),
                                    Container(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 8,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Color(0xFFCDBC00),

                                        //borderRadius: BorderRadius.circular(12),
                                        shape: BoxShape.rectangle,
                                      ),
                                      child: Text(
                                        'HOLIDAY PREP',
                                        style: GoogleFonts.hankenGrotesk(
                                          color: Color(0xFF524B00),
                                          fontSize: 10,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              /* Container(
                                padding: EdgeInsets.symmetric(horizontal: 8),
                                decoration: BoxDecoration(
                                  color: Color(0xFFEEEEEE),
                                  borderRadius: BorderRadius.circular(4),
                                  shape: BoxShape.rectangle,
                                ),
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.swap_vert,
                                      color: Color(0xFF1A1C1C),
                                      size: 12,
                                    ),
                                    SizedBox(width: 2),
                                    Text(
                                      'Reorder',
                                      style: GoogleFonts.hankenGrotesk(
                                        color: Color(0xFF1A1C1C),
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),*/
                              Text(
                                'Hand #3',
                                style: GoogleFonts.hankenGrotesk(
                                  color: Color(0xFF695F00),
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 4),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.asset('images/border.png'),
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Slot Available',
                                    style: GoogleFonts.hankenGrotesk(
                                      color: Color(0xFF1A1C1C),
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    'Elena, Michael, or\nDavid',
                                    style: GoogleFonts.jetBrainsMono(
                                      color: Color(0xFF3C4A3D),
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '+\$500.00',
                                    style: GoogleFonts.hankenGrotesk(
                                      color: Color(0xFF1A1C1C),
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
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
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [
                    Expanded(
                      child: Column(
                        children: [
                          Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              color: Color(0xFFE2E2E2),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Center(
                              child: Text(
                                '4',
                                style: GoogleFonts.jetBrainsMono(
                                  color: Color(0xFF3C4A3D),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: VerticalDivider(
                              width: 20,
                              thickness: 1,
                              color: Color(0xFF3C4A3D),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 8),
                    Container(
                      width: 320,
                      padding: EdgeInsets.symmetric(
                        vertical: 12,
                        horizontal: 12,
                      ),
                      decoration: BoxDecoration(
                        color: Color(0xFFFFFFFF),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                child: Row(
                                  children: [
                                    Text(
                                      'Nov 08, 2024',
                                      style: GoogleFonts.jetBrainsMono(
                                        color: Color(0xFF3C4A3D),
                                        fontSize: 12,
                                      ),
                                    ),
                                    SizedBox(width: 3),
                                    Container(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 8,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Color(0xABE2E2E2),
                                        //borderRadius: BorderRadius.circular(12),
                                        shape: BoxShape.rectangle,
                                      ),
                                      child: Text(
                                        'CYCLE 4',
                                        style: GoogleFonts.hankenGrotesk(
                                          color: Color(0xFF3C4A3D),
                                          fontSize: 10,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                'Hand #4',
                                style: GoogleFonts.jetBrainsMono(
                                  color: Color(0xFF3C4A3D),
                                  fontSize: 12,
                                  //fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 4),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.asset('images/border.png'),
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Slot Unassigned',
                                    style: GoogleFonts.hankenGrotesk(
                                      color: Color(0xFF3C4A3D),
                                      fontSize: 16,
                                      //fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    'Estimated Disbursal: Dec 27',
                                    style: GoogleFonts.hankenGrotesk(
                                      color: Color(0xFF3C4A3D),
                                      fontSize: 11,
                                    ),
                                  ),
                                ],
                              ),
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 8),
                                decoration: BoxDecoration(
                                  color: Color(0xFFEEEEEE),
                                  borderRadius: BorderRadius.circular(4),
                                  shape: BoxShape.rectangle,
                                ),
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.add,
                                      color: Color(0xFF1A1C1C),
                                      size: 12,
                                      fontWeight: FontWeight.bold,
                                    ),
                                    SizedBox(width: 2),
                                    Text(
                                      'Assign',
                                      style: GoogleFonts.hankenGrotesk(
                                        color: Color(0xFF1A1C1C),
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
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
                  ],
                ),
              ),
              SizedBox(height: 24),
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [
                    Flexible(
                      child: Column(
                        children: [
                          Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              color: Color(0xFFE2E2E2),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Center(
                              child: Icon(
                                Icons.emoji_events_outlined,
                                size: 16,
                                color: Color(0xFF695F00),
                              ),
                            ),
                          ),
                          Expanded(
                            child: VerticalDivider(
                              width: 20,
                              thickness: 1,
                              color: Color(0xFF3C4A3D),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 8),
                    Container(
                      width: 320,
                      padding: EdgeInsets.symmetric(
                        vertical: 12,
                        horizontal: 12,
                      ),
                      decoration: BoxDecoration(
                        color: Color(0xFFFFFFFF),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                child: Row(
                                  children: [
                                    Text(
                                      'Nov 08, 2024',
                                      style: GoogleFonts.jetBrainsMono(
                                        color: Color(0xFF3C4A3D),
                                        fontSize: 12,
                                      ),
                                    ),
                                    SizedBox(width: 3),
                                    Container(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 8,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Color(0xFFCDBC00),
                                        //borderRadius: BorderRadius.circular(12),
                                        shape: BoxShape.rectangle,
                                      ),
                                      child: Text(
                                        'FINAL HAND',
                                        style: GoogleFonts.hankenGrotesk(
                                          color: Color(0xFF524B00),
                                          fontSize: 10,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                'Hand #5',
                                style: GoogleFonts.jetBrainsMono(
                                  color: Color(0xFF3C4A3D),
                                  fontSize: 12,
                                  //fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 4),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.asset('images/border.png'),
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Slot Unassigned',
                                    style: GoogleFonts.hankenGrotesk(
                                      color: Color(0xFF3C4A3D),
                                      fontSize: 16,
                                      //fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    'Complete pool cycle',
                                    style: GoogleFonts.hankenGrotesk(
                                      color: Color(0xFF3C4A3D),
                                      fontSize: 11,
                                    ),
                                  ),
                                ],
                              ),
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 8),
                                decoration: BoxDecoration(
                                  color: Color(0xFFEEEEEE),
                                  borderRadius: BorderRadius.circular(4),
                                  shape: BoxShape.rectangle,
                                ),
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.add,
                                      color: Color(0xFF1A1C1C),
                                      size: 12,
                                      fontWeight: FontWeight.bold,
                                    ),
                                    SizedBox(width: 2),
                                    Text(
                                      'Assign',
                                      style: GoogleFonts.hankenGrotesk(
                                        color: Color(0xFF1A1C1C),
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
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
                  ],
                ),
              ),
              SizedBox(height: 24),
              Container(
                padding: EdgeInsets.symmetric(vertical: 24, horizontal: 25),
                decoration: BoxDecoration(
                  color: Color(0xFFEEEEEE),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Container(
                    width: 32,
                    height: 34,
                    decoration: BoxDecoration(
                      color: Color(0xFF85A68D),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      Icons.verified_user_outlined,
                      color: Color(0xFF006D33),
                      size: 18,
                    ),
                  ),
                  title: Text(
                    'ROTATION LOCK GUARANTEE',
                    style: GoogleFonts.hankenGrotesk(
                      color: Color(0xFF1A1C1C),
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  subtitle: Text(
                    r'Once confirmed, dates are secured  in smart escrow. Funds auto- disburse at 9:00 AM on scheduled Fridays without delays or disputes.',
                    style: GoogleFonts.hankenGrotesk(
                      color: Color(0xFF3C4A3D),
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: () {},
                icon: Icon(Icons.arrow_forward, color: Colors.black),
                iconAlignment: IconAlignment.end,
                style: ElevatedButton.styleFrom(
                  fixedSize: Size(350, 60),
                  backgroundColor: Color(0xFFFAE500),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                label: Text(
                  'Confirm Schedule',
                  style: TextStyle(color: Colors.black, fontSize: 20),
                ),
              ),
              SizedBox(height: 12),
              GestureDetector(
                onTap: () {},
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.auto_awesome,
                      color: Color(0xFF006D33),
                      size: 16,
                    ),
                    SizedBox(width: 3),
                    Text(
                      'Auto-Assign Remaining 3 Slots',
                      style: GoogleFonts.hankenGrotesk(
                        color: Color(0xFF006D33),
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 12),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.lock_outline_rounded,
                    color: Color(0xFF3C4A3D),
                    size: 12,
                  ),
                  Text(
                    '256-Bit Bank-Grade Escrow • FDIC Insured Partner Bank',
                    style: GoogleFonts.hankenGrotesk(
                      color: Color(0xFF3C4A3D),
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
