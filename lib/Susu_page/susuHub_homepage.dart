import 'dart:math';

import 'package:cashconnect_fanancial_suite/Susu_page/create_susuAccount.dart';
import 'package:cashconnect_fanancial_suite/Susu_page/shareLink.dart';
import 'package:cashconnect_fanancial_suite/Susu_page/susuContribution_page.dart';
import 'package:cashconnect_fanancial_suite/Susu_page/susuRotation_page.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SusuhubHomepage extends StatefulWidget {
  const SusuhubHomepage({super.key});

  @override
  State<SusuhubHomepage> createState() => _SusuhubHomepageState();
}

class _SusuhubHomepageState extends State<SusuhubHomepage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        toolbarHeight: 80,
        centerTitle: false,
        titleSpacing: 0,
        leadingWidth: 48,

        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back, color: Color(0xFF1A1C1C)),
        ),

        title: FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                'CashPay',
                style: GoogleFonts.hankenGrotesk(
                  color: const Color(0xFF006D33),
                  fontWeight: FontWeight.w900,
                  fontSize: 48,
                ),
              ),

              const SizedBox(width: 8),

              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFEEEEEE),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  'Susu Hub',
                  style: GoogleFonts.jetBrainsMono(
                    color: const Color(0xFF3C4A3D),
                    fontSize: 14,
                  ),
                ),
              ),
            ],
          ),
        ),

        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.notifications_outlined,
              size: 30,
              color: Color(0xFF1A1C1C),
            ),
          ),

          const SizedBox(width: 4),

          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              'images/Button.png',
              width: 36,
              height: 36,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(width: 16),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      ClipRRect(
                        child: Stack(
                          children: [
                            Image.asset('images/img.png'),
                            Positioned(
                              bottom: 0,
                              right: 0,
                              child: Container(
                                width: 16,
                                height: 16,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Color(0xFF00D66B),
                                ),
                                child: Center(
                                  child: Icon(
                                    Icons.check,
                                    color: Color(0xFF00210B),
                                    size: 15,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 5),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Hi, Elena',
                            style: GoogleFonts.hankenGrotesk(
                              color: Color(0xFF1A1C1C),
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Container(
                            child: Row(
                              children: [
                                Icon(
                                  Icons.circle,
                                  size: 10,
                                  color: Color(0xFF006D33),
                                ),
                                SizedBox(width: 3),
                                Text(
                                  'Escrow Shield Active',
                                  style: GoogleFonts.hankenGrotesk(
                                    color: Color(0xFF006D33),
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: Color(0xFFE8E8E8),
                        ),
                        child: IconButton(
                          onPressed: () {},
                          icon: Icon(Icons.qr_code),
                        ),
                      ),
                      SizedBox(width: 8),
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: Color(0xFFE8E8E8),
                        ),
                        child: Stack(
                          children: [
                            IconButton(
                              onPressed: () {},
                              icon: Icon(Icons.notifications_outlined),
                            ),
                            Positioned(
                              top: 5,
                              right: 6,
                              child: Icon(
                                Icons.circle,
                                size: 10,
                                color: Color(0xFF00D66B),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 24),
              Container(
                padding: EdgeInsets.symmetric(vertical: 24, horizontal: 24),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  gradient: RadialGradient(
                    radius: 1.2,
                    center: Alignment.bottomRight,
                    stops: [0.0, 1.0],
                    colors: [Color(0xFF006D33), Color(0xFF1A1C1C)],
                  ),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'TOTAL LIQUID BALANCE',
                          style: GoogleFonts.hankenGrotesk(
                            color: Color(0xFFFFFFFF),
                            fontSize: 12,
                          ),
                        ),
                        TextButton.icon(
                          onPressed: () {},
                          style: TextButton.styleFrom(
                            backgroundColor: Color(0xFF518060),
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            minimumSize: Size.zero,
                            padding: EdgeInsets.symmetric(
                              horizontal: 3,
                              vertical: 3,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          icon: Icon(
                            Icons.verified_user,
                            color: Color(0xFF63FF94),
                          ),
                          label: Text(
                            'Zero-Fee',
                            style: GoogleFonts.jetBrainsMono(
                              color: Color(0xFF63FF94),
                              fontSize: 12,
                            ),
                          ),
                        ),
                        IconButton(
                          onPressed: () {},
                          icon: Icon(Icons.info_outline),
                          color: Color(0xFFFFFFFF),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          r'$14,250.00',
                          style: GoogleFonts.hankenGrotesk(
                            color: Color(0xFFFFFFFF),
                            fontSize: 40,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        Container(
                          child: Row(
                            children: [
                              Icon(Icons.trending_up, color: Color(0xFF63FF94)),
                              Text(
                                r'+4.2%',
                                style: GoogleFonts.jetBrainsMono(
                                  color: Color(0xFF63FF94),
                                  fontSize: 14,
                                  //fontWeight: FontWeight.w900,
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
                          child: Row(
                            children: [
                              Icon(
                                Icons.lock_outline,
                                color: Color(0xFF63FF94),
                              ),
                              Text(
                                r'$3,700.00 locked in pools',
                                style: GoogleFonts.jetBrainsMono(
                                  color: Color(0xFFFFFFFF),
                                  fontSize: 12,
                                  //fontWeight: FontWeight.w900,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          child: Row(
                            children: [
                              Text(
                                r'Insights',
                                style: GoogleFonts.jetBrainsMono(
                                  color: Color(0xFF63FF94),
                                  fontSize: 12,
                                ),
                              ),
                              Icon(
                                Icons.arrow_forward_ios,
                                color: Color(0xFF63FF94),
                                size: 12,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const CreateSusuaccount(),
                        ),
                      );
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 7.5),
                      child: Column(
                        children: [
                          Stack(
                            clipBehavior: Clip.none,

                            children: [
                              Container(
                                width: 56,
                                height: 56,
                                decoration: BoxDecoration(
                                  color: Color(0xFFFAE500),
                                  borderRadius: BorderRadius.circular(8),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withValues(
                                        alpha: 0.15,
                                      ),
                                      blurRadius: 8,
                                      spreadRadius: 1,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: Center(
                                  child: Icon(
                                    Icons.group_add_sharp,
                                    color: Color(0xFF1F1C00),
                                    size: 28,
                                  ),
                                ),
                              ),
                              Positioned(
                                top: -18,
                                right: 0,
                                child: TextButton.icon(
                                  onPressed: () {},
                                  style: TextButton.styleFrom(
                                    backgroundColor: Color(0xFF006D33),
                                    tapTargetSize:
                                        MaterialTapTargetSize.shrinkWrap,
                                    minimumSize: Size.zero,
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 3,
                                      vertical: 3,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),

                                  label: Text(
                                    'ROSCA',
                                    style: GoogleFonts.jetBrainsMono(
                                      color: Color(0xFFFFFFFF),
                                      fontSize: 9,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 5),
                          Text(
                            r'Create Susu',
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
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SusucontributionPage(),
                        ),
                      );
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 7.5),
                      child: Column(
                        children: [
                          Container(
                            width: 56,
                            height: 56,
                            decoration: BoxDecoration(
                              color: const Color(0xFF006D33),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Center(
                              child: Container(
                                width: 24,
                                height: 24,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.white,
                                ),
                                child: const Icon(
                                  Icons.attach_money,
                                  color: Color(0xFF1F1C00),
                                  size: 20,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            r'Pay Susu',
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
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => SusurotationPage(),
                        ),
                      );
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 7.5),
                      child: Column(
                        children: [
                          Container(
                            width: 56,
                            height: 56,
                            decoration: BoxDecoration(
                              color: Color(0xFFE8E8E8),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Center(
                              child: Icon(
                                Icons.receipt_long_outlined,
                                color: Color(0xFF1F1C00),
                                size: 28,
                              ),
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            r'Susu Ledger',
                            style: GoogleFonts.hankenGrotesk(
                              color: Color(0xFF3C4A3D),
                              fontSize: 12,
                              // fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        clipBehavior: Clip.antiAlias,
                        backgroundColor: Colors.white,
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(24),
                          ),
                        ),
                        builder: (context) {
                          return FractionallySizedBox(
                            heightFactor: 0.7,
                            child: Sharelink(),
                          );
                        },
                      );
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 7.5),
                      child: Column(
                        children: [
                          Container(
                            width: 56,
                            height: 56,
                            decoration: BoxDecoration(
                              color: Color(0xFFE8E8E8),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Center(
                              child: Icon(
                                Icons.person_add_alt,
                                color: Color(0xFF1F1C00),
                                size: 28,
                              ),
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            r'Invite Circle',
                            style: GoogleFonts.hankenGrotesk(
                              color: Color(0xFF3C4A3D),
                              fontSize: 12,
                              //fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 24),
              Container(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      child: Text(
                        'Active Susu \nGroups',
                        style: GoogleFonts.hankenGrotesk(
                          color: Color(0xFF1A1C1C),
                          fontWeight: FontWeight.bold,
                          fontSize: 24,
                        ),
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 8),
                      decoration: BoxDecoration(
                        color: Color(0xFF7EDDBF),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        'LiveROCA',
                        style: GoogleFonts.jetBrainsMono(
                          color: Color(0xFF1A1C1C),
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ),
                    Container(
                      child: Text(
                        'All Rounds \n(5)',
                        style: GoogleFonts.hankenGrotesk(
                          color: Color(0xFF006D33),
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ),
                    Icon(
                      Icons.arrow_forward_ios_outlined,
                      color: Color(0xFF006D33),
                      size: 10,
                    ),
                  ],
                ),
              ),
              Text(
                '2 active rotational cycles • FDIC Smart Escrow',
                style: GoogleFonts.hankenGrotesk(
                  color: Color(0xFF3C4A3D),
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
              SizedBox(height: 24),
              Container(
                padding: EdgeInsets.symmetric(vertical: 24, horizontal: 20),
                decoration: BoxDecoration(
                  color: Color(0xFFFFFFFF),
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: [
                    BoxShadow(
                      color: Color(0xFF3C4A3D),
                      blurRadius: 12,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: Color(0xFFE8E8E8),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Icon(
                            Icons.flight_takeoff,
                            color: Color(0xFF006D33),
                          ),
                        ),
                        Column(
                          children: [
                            Text(
                              'NYC Summer \nTrip 2025',
                              style: GoogleFonts.hankenGrotesk(
                                color: Color(0xFF1A1C1C),
                                fontWeight: FontWeight.bold,
                                fontSize: 17,
                              ),
                            ),
                            Text(
                              'Bi-Weekly Rotational \nSusu • 10 Members',
                              style: GoogleFonts.hankenGrotesk(
                                color: Color(0xFF3C4A3D),
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                        Icon(Icons.sync, color: Color(0xFF006D33)),
                        TextButton(
                          onPressed: () {},
                          style: TextButton.styleFrom(
                            backgroundColor: Color(0xFFFAE500),

                            padding: EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),

                          child: Text(
                            'Round 2 Due: \n\$250.00',
                            style: GoogleFonts.jetBrainsMono(
                              color: Color(0xFF1F1C00),
                              fontSize: 11,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 12),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: Color(0xFFF3F3F4),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: IntrinsicHeight(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Text(
                                  'TOTAL POT POOL',
                                  style: GoogleFonts.hankenGrotesk(
                                    color: Color(0xFF3C4A3D),
                                    fontSize: 11,
                                  ),
                                ),
                                Text(
                                  r'$2,500.00',
                                  style: GoogleFonts.hankenGrotesk(
                                    color: Color(0xFF1A1C1C),
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Container(
                                  child: Row(
                                    children: [
                                      Icon(
                                        Icons.lock,
                                        color: Color(0xFF006D33),
                                        size: 15,
                                      ),
                                      Text(
                                        r'$2,000 in Escrow',
                                        style: GoogleFonts.jetBrainsMono(
                                          color: Color(0xFF006D33),
                                          fontSize: 12,
                                          //fontWeight: FontWeight.w900,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            VerticalDivider(
                              color: Color(0x4D817C7C),
                              thickness: 2,
                              width: 2,
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,

                              children: [
                                Text(
                                  'Round 2 Recipient',
                                  style: GoogleFonts.hankenGrotesk(
                                    color: Color(0xFF3C4A3D),
                                    fontSize: 11,
                                  ),
                                ),
                                Text(
                                  r'Sarah Jenkins',
                                  style: GoogleFonts.hankenGrotesk(
                                    color: Color(0xFF1A1C1C),
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  'Payout in 4 days\n(\$2,500)',
                                  style: GoogleFonts.jetBrainsMono(
                                    color: Color(0xFF006D33),
                                    fontSize: 12,
                                    //fontWeight: FontWeight.w900,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Cycle Progress (Cycle 2 of 5)',
                              style: GoogleFonts.hankenGrotesk(
                                fontSize: 11,
                                color: Color(0xFF3C4A3D),
                              ),
                            ),
                            Text(
                              'Your Turn: Round 3 🌟',
                              style: GoogleFonts.jetBrainsMono(
                                fontSize: 11,
                                color: Color(0xFF006D33),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 3),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [
                            Container(
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Container(
                                    width: 16,
                                    height: 16,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: Color(0xFF00D66B),
                                    ),
                                    child: Center(
                                      child: Icon(
                                        Icons.check,
                                        color: Color(0xFF00210B),
                                        size: 15,
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 3),

                                  Container(
                                    width: 16,
                                    height: 16,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: Color(0xFF00D66B),
                                    ),
                                  ),
                                  Icon(
                                    Icons.circle,
                                    size: 12,
                                    color: Color(0xFFE2E2E2),
                                  ),
                                  Icon(
                                    Icons.circle,
                                    size: 12,
                                    color: Color(0xFFE2E2E2),
                                  ),
                                  Icon(
                                    Icons.circle,
                                    size: 12,
                                    color: Color(0xFFE2E2E2),
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              "Elena's Payout: July 28",
                              style: GoogleFonts.jetBrainsMono(
                                fontSize: 11,
                                color: Color(0xFF006D33),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 12),
                        Center(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ElevatedButton.icon(
                                onPressed: () {},
                                style: ElevatedButton.styleFrom(
                                  fixedSize: Size(350, 56),
                                  backgroundColor: Color(0xFFFAE500),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                icon: Icon(
                                  Icons.bolt_outlined,
                                  color: Color(0xFF1F1C00),
                                ),
                                iconAlignment: IconAlignment.end,
                                label: FittedBox(
                                  child: Text(
                                    r'Pay $250 Susu Hand Now',
                                    style: GoogleFonts.hankenGrotesk(
                                      color: Color(0xFF1F1C00),
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                    maxLines: 1,
                                  ),
                                ),
                              ),
                              TextButton.icon(
                                onPressed: () {},
                                icon: Icon(
                                  Icons.verified,
                                  color: Color(0xFF006D33),
                                ),
                                label: Text(
                                  'Instant Auto-Escrow Settlement • Zero Network Fees',
                                  style: GoogleFonts.hankenGrotesk(
                                    fontSize: 11,
                                    color: Color(0xFF3C4A3D),
                                  ),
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
              SizedBox(height: 24),
              Container(
                padding: EdgeInsets.symmetric(vertical: 24, horizontal: 20),
                decoration: BoxDecoration(
                  color: Color(0xFFFFFFFF),
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: [
                    BoxShadow(
                      color: Color(0xFF3C4A3D),
                      blurRadius: 12,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            color: Color(0xFFE8E8E8),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Icon(
                            Icons.family_restroom,
                            color: Color(0xFF006D33),
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Family & Friends\nCircle',
                              style: GoogleFonts.hankenGrotesk(
                                color: Color(0xFF1A1C1C),
                                fontWeight: FontWeight.bold,
                                fontSize: 17,
                              ),
                            ),
                            Text(
                              'Monthly Rotational • Round 4\nof 6',
                              style: GoogleFonts.hankenGrotesk(
                                color: Color(0xFF3C4A3D),
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                        Icon(Icons.sync, color: Color(0xFF006D33)),
                        Expanded(
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: Color(0xFF7EDDBF),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  width: 16,
                                  height: 16,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Color(0xFF005627),
                                  ),
                                  child: Center(
                                    child: Icon(
                                      Icons.check,
                                      color: Color(0xFFFFFFFF),
                                      size: 15,
                                    ),
                                  ),
                                ),
                                //SizedBox(width: 8),
                                Text(
                                  'Hand\nPaid',
                                  style: GoogleFonts.jetBrainsMono(
                                    color: Color(0xFF1F1C00),
                                    fontSize: 11,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 12),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: Color(0xFFF3F3F4),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: IntrinsicHeight(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Text(
                                  'POT SIZE',
                                  style: GoogleFonts.hankenGrotesk(
                                    color: Color(0xFF3C4A3D),
                                    fontSize: 11,
                                  ),
                                ),
                                Text(
                                  r'$3,000.00',
                                  style: GoogleFonts.jetBrainsMono(
                                    color: Color(0xFF1A1C1C),
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                            VerticalDivider(
                              color: Color(0x4D817C7C),
                              thickness: 2,
                              width: 2,
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,

                              children: [
                                Text(
                                  'Last Payout Sent',
                                  style: GoogleFonts.hankenGrotesk(
                                    color: Color(0xFF3C4A3D),
                                    fontSize: 11,
                                  ),
                                ),
                                Text(
                                  r'$3,000 to Marcus V.',
                                  style: GoogleFonts.jetBrainsMono(
                                    color: Color(0xFF006D33),
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 12),
              Container(
                padding: EdgeInsets.symmetric(vertical: 24, horizontal: 16),
                decoration: BoxDecoration(
                  color: Color(0xFFF3F3F4),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            color: Color(0xFFE8E8E8),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Icon(
                            Icons.published_with_changes_outlined,
                            color: Color(0xFF006D33),
                          ),
                        ),
                        SizedBox(width: 5),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Start a\nRotational Susu',
                              style: GoogleFonts.hankenGrotesk(
                                color: Color(0xFF1A1C1C),
                                fontWeight: FontWeight.bold,
                                fontSize: 17,
                              ),
                            ),
                            Text(
                              'Set payout rounds, bi-weekly\nhands & automated escrow…',
                              style: GoogleFonts.hankenGrotesk(
                                color: Color(0xFF3C4A3D),
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                        //Icon(Icons.sync, color: Color(0xFF006D33)),
                        /* TextButton(
                          onPressed: null,
                          style: TextButton.styleFrom(
                            backgroundColor: Color(0xFFFAE500),
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            minimumSize: Size.zero,
                            padding: EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 3,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),


                        ),*/
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Color(0xFFFAE500),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            maxLines: 1,
                            'ESCROW',
                            style: GoogleFonts.jetBrainsMono(
                              color: Color(0xFF1F1C00),
                              fontSize: 11,
                            ),
                          ),
                        ),
                        Expanded(
                          child: IconButton(
                            onPressed: () {},
                            icon: Icon(
                              Icons.arrow_forward,
                              color: Color(0xFF006D33),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24),
              Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Live Contributions Feed',
                        style: GoogleFonts.hankenGrotesk(
                          color: Color(0xFF1A1C1C),
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Real-time',
                        style: GoogleFonts.hankenGrotesk(
                          color: Color(0xFF3C4A3D),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 12),
                  Container(
                    padding: EdgeInsets.symmetric(vertical: 12, horizontal: 0),
                    decoration: BoxDecoration(
                      color: Color(0xFFFFFFFF),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      children: [
                        ListTile(
                          leading: Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              color: Color(0xFF7EDDBF),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Icon(
                              Icons.payments_rounded,
                              color: Color(0xFF006D33),
                            ),
                          ),
                          title: Text.rich(
                            TextSpan(
                              children: [
                                TextSpan(
                                  text: 'Marcus Vance paid hand for ',
                                  style: GoogleFonts.hankenGrotesk(
                                    color: Color(0xFF1A1C1C),
                                    fontSize: 12,
                                  ),
                                ),
                                TextSpan(
                                  text: 'NYC Susu R2',
                                  style: GoogleFonts.hankenGrotesk(
                                    color: Color(0xFF006D33),
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '6m ago • Smart Escrow',
                                style: GoogleFonts.jetBrainsMono(
                                  color: Color(0xFF3C4A3D),
                                  fontSize: 11,
                                ),
                              ),
                              Text(
                                'Verified',
                                style: GoogleFonts.jetBrainsMono(
                                  color: Color(0xFF3C4A3D),
                                  fontSize: 11,
                                ),
                              ),
                            ],
                          ),
                          trailing: Text(
                            r'+$250.00',
                            style: GoogleFonts.hankenGrotesk(
                              color: Color(0xFF006D33),
                              fontSize: 12,
                            ),
                          ),
                        ),
                        SizedBox(height: 4),
                        ListTile(
                          leading: Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              color: Color(0xFFFAE500),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Icon(
                              Icons.savings,
                              color: Color(0xFF1F1C00),
                            ),
                          ),
                          title: Text.rich(
                            TextSpan(
                              children: [
                                TextSpan(
                                  text: 'Round 1 Payout disbursed to ',
                                  style: GoogleFonts.hankenGrotesk(
                                    color: Color(0xFF1A1C1C),
                                    fontSize: 12,
                                  ),
                                ),
                                TextSpan(
                                  text: 'Elena R',
                                  style: GoogleFonts.hankenGrotesk(
                                    color: Color(0xFF1A1C1C),
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          subtitle: Text(
                            '6Yesterday • Completed',
                            style: GoogleFonts.jetBrainsMono(
                              color: Color(0xFF3C4A3D),
                              fontSize: 11,
                            ),
                          ),
                          trailing: Text(
                            r'+$250.00',
                            style: GoogleFonts.hankenGrotesk(
                              color: Color(0xFF1A1C1C),
                              fontSize: 12,
                            ),
                          ),
                        ),
                        SizedBox(height: 4),
                        ListTile(
                          leading: Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              color: Color(0xFFE8E8E8),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Icon(Icons.email, color: Color(0xFF1F1C00)),
                          ),
                          title: Expanded(
                            child: Text(
                              'Sarah Jenkins invited you to Tahoe Susu Pool ⛷️',
                              style: GoogleFonts.hankenGrotesk(
                                color: Color(0xFF1A1C1C),
                                fontSize: 12,
                              ),
                            ),
                          ),

                          subtitle: Text(
                            r'$200/hand • 6 rounds',
                            style: GoogleFonts.jetBrainsMono(
                              color: Color(0xFF3C4A3D),
                              fontSize: 11,
                            ),
                          ),
                          trailing: TextButton.icon(
                            onPressed: () {},
                            style: TextButton.styleFrom(
                              backgroundColor: Color(0xFFE2E2E2),
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              minimumSize: Size.zero,
                              padding: EdgeInsets.symmetric(
                                horizontal: 3,
                                vertical: 3,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),

                            label: Text(
                              'Accept',
                              style: GoogleFonts.hankenGrotesk(
                                color: Color(0xFF1A1C1C),
                                fontSize: 11,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 24),
              Align(
                alignment: Alignment.center,
                child: TextButton.icon(
                  onPressed: () {},
                  style: TextButton.styleFrom(
                    //backgroundColor: Color(0xFFE2E2E2),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    minimumSize: Size.zero,
                    padding: EdgeInsets.symmetric(horizontal: 3, vertical: 3),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  icon: Icon(Icons.shield, color: Color(0xFF006D33)),
                  label: Text(
                    'FDIC-insured Escrow • 256-bit Bank-grade Encryption',
                    style: GoogleFonts.hankenGrotesk(
                      color: Color(0xFF1A1C1C),
                      fontSize: 11,
                    ),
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
