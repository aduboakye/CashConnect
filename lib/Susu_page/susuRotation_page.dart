import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SusurotationPage extends StatefulWidget {
  const SusurotationPage({super.key});

  @override
  State<SusurotationPage> createState() => _SusurotationPageState();
}

class _SusurotationPageState extends State<SusurotationPage> {
  int Selectedindex = 0;
  List<String> option = ['All 5 Rounds (Active)', 'Upcoming Only', 'My Turn'];
  Widget decision() {
    return Wrap(
      spacing: 8, // Space between buttons.
      runSpacing: 8, // Space between lines.
      children: List.generate(option.length, (index) {
        final options = option[index];
        final bool isSelected = Selectedindex == index;

        return TextButton(
          onPressed: () {
            setState(() {
              Selectedindex = index;
            });
          },
          style: TextButton.styleFrom(
            backgroundColor: isSelected
                ? const Color(0xFF1A1C1C)
                : const Color(0xFFE8E8E8),
            foregroundColor: isSelected
                ? const Color(0xFFF9F9F9)
                : const Color(0xFF3C4A3D),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: Text(options, style: GoogleFonts.hankenGrotesk(fontSize: 12)),
        );
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Row(
          children: [
            IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 24),
                decoration: BoxDecoration(
                  color: Color(0xFF2F3131),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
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
                            mainAxisAlignment: MainAxisAlignment.start,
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
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                      decoration: BoxDecoration(color: Color(0x4DE2E2E2)),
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
                              SizedBox(width: 30),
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
                                    SizedBox(width: 3),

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
                    ),
                    SizedBox(height: 6),
                    TextButton.icon(
                      onPressed: () {},
                      style: TextButton.styleFrom(
                        minimumSize: Size.zero,
                        padding: EdgeInsets.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      icon: const Icon(
                        Icons.verified_user,
                        color: Color(0xFF63FF94),
                        size: 18,
                      ),
                      label: Text(
                        'Smart Escrow Locked • Partner Bank FDIC Insured',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.hankenGrotesk(
                          color: Color(0xFFF0F1F1),
                          fontSize: 11,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    child: Row(
                      children: [
                        Icon(
                          Icons.event_repeat_outlined,
                          color: Color(0xFF3C4A3D),
                          size: 15,
                        ),
                        SizedBox(width: 3),
                        Text(
                          'Every 2nd Friday Disbursal',
                          style: GoogleFonts.jetBrainsMono(
                            color: Color(0xFF3C4A3D),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),

                  Text(
                    '100% On-Track',
                    style: GoogleFonts.jetBrainsMono(
                      color: Color(0xFF006D33),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
              Center(child: decision()),
              SizedBox(height: 10),
              Column(
                children: [
                  // ---------------- ROUND 1 ----------------
                  IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,

                      children: [
                        Column(
                          children: [
                            Container(
                              width: 32,
                              height: 32,
                              decoration: BoxDecoration(
                                color: Color(0xFF006D33),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(
                                Icons.check,
                                color: Color(0xFFFFFFFF),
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
                        SizedBox(width: 5),
                        Expanded(
                          child: Padding(
                            padding: EdgeInsets.only(bottom: 8.0),
                            child: Container(
                              width: 320,
                              padding: EdgeInsets.symmetric(
                                vertical: 12,
                                horizontal: 12,
                              ),
                              decoration: BoxDecoration(
                                color: Color(0xFFF3F3F4),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Column(
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        'Nov 08, 2024',
                                        style: GoogleFonts.jetBrainsMono(
                                          color: Color(0xFF3C4A3D),
                                          fontSize: 12,
                                        ),
                                      ),
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 8,
                                        ),
                                        decoration: BoxDecoration(
                                          color: Color(0xABE2E2E2),
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                        child: Row(
                                          children: [
                                            Icon(
                                              Icons.circle,
                                              color: Color(0xFF006D33),
                                              size: 10,
                                            ),
                                            Text(
                                              'Disbursed',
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
                                  SizedBox(height: 4),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(12),
                                        child: Image.asset('images/border.png'),
                                      ),
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              Text(
                                                'Elena Rodriguez',
                                                style:
                                                    GoogleFonts.hankenGrotesk(
                                                      color: Color(0xFF1A1C1C),
                                                      fontSize: 12,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                              ),
                                              Icon(
                                                Icons.verified,
                                                color: Color(0xFF006D33),
                                                size: 10,
                                              ),
                                            ],
                                          ),
                                          Text(
                                            'Hand #1 • Round\nComplete',
                                            style: GoogleFonts.jetBrainsMono(
                                              color: Color(0xFF3C4A3D),
                                              fontSize: 12,
                                            ),
                                          ),
                                        ],
                                      ),
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            '\$2,500.00',
                                            style: GoogleFonts.hankenGrotesk(
                                              color: Color(0xFF1A1C1C),
                                              fontSize: 12,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          Text(
                                            'Settled 100%',
                                            style: GoogleFonts.jetBrainsMono(
                                              color: Color(0xFF006D33),
                                              fontSize: 12,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,

                      children: [
                        Column(
                          children: [
                            Container(
                              width: 32,
                              height: 32,
                              decoration: BoxDecoration(
                                color: Color(0xFF00D66B),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Center(
                                child: Text(
                                  '2',
                                  style: GoogleFonts.jetBrainsMono(
                                    color: Color(0xFF005627),
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                            ),
                            Expanded(
                              // 3. line under the "2" box
                              child: VerticalDivider(
                                width: 20,
                                thickness: 1,
                                color: Color(0xFF3C4A3D),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(width: 5),
                        Expanded(
                          child: Padding(
                            padding: EdgeInsets.only(bottom: 8.0),
                            child: Container(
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
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      TextButton.icon(
                                        onPressed: () {},
                                        style: TextButton.styleFrom(
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              12,
                                            ),
                                          ),
                                          backgroundColor: Color(0xFF63FF94),
                                        ),
                                        icon: Icon(
                                          Icons.circle,
                                          color: Color(0xFF006D33),
                                          size: 10,
                                        ),
                                        label: Text(
                                          'COLLECTING NOW',
                                          style: GoogleFonts.jetBrainsMono(
                                            color: Color(0xFF005225),
                                            fontSize: 12,
                                          ),
                                        ),
                                      ),
                                      Text(
                                        'Payout Nov 22,\n2024',
                                        style: GoogleFonts.jetBrainsMono(
                                          color: Color(0xFF3C4A3D),
                                          fontSize: 12,
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 4),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(12),
                                        child: Image.asset('images/border.png'),
                                      ),
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              Text(
                                                'Sarah Jenkins',
                                                style:
                                                    GoogleFonts.hankenGrotesk(
                                                      color: Color(0xFF1A1C1C),
                                                      fontSize: 12,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                              ),
                                              Icon(
                                                Icons.verified,
                                                color: Color(0xFF006D33),
                                                size: 10,
                                              ),
                                            ],
                                          ),
                                          Text(
                                            'Hand #1 • Round\nComplete',
                                            style: GoogleFonts.jetBrainsMono(
                                              color: Color(0xFF3C4A3D),
                                              fontSize: 12,
                                            ),
                                          ),
                                        ],
                                      ),
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            '\$2,500.00',
                                            style: GoogleFonts.hankenGrotesk(
                                              color: Color(0xFF1A1C1C),
                                              fontSize: 20,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          Text(
                                            'Ready in 4 days',
                                            style: GoogleFonts.jetBrainsMono(
                                              color: Color(0xFF006D33),
                                              fontSize: 12,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 4),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        'Escrow Vault: 4 of 5\nContributed',
                                        style: GoogleFonts.jetBrainsMono(
                                          color: Color(0xFF3C4A3D),
                                          fontSize: 14,
                                        ),
                                      ),
                                      Text(
                                        '\$2,000 /\n\$2,500',
                                        style: GoogleFonts.jetBrainsMono(
                                          color: Color(0xFF3C4A3D),
                                          fontSize: 14,
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 4),
                                  LinearProgressIndicator(
                                    value: 0.8,
                                    color: Color(0xFF006D33),
                                    backgroundColor: Color(0xFFE8E8E8),
                                    minHeight: 9,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  SizedBox(height: 4),
                                  Expanded(
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Expanded(
                                          child: Text(
                                            'Auto-debit locked',
                                            style: GoogleFonts.jetBrainsMono(
                                              color: Color(0xFF3C4A3D),
                                              fontSize: 11,
                                            ),
                                          ),
                                        ),
                                        SizedBox(width: 2),
                                        Expanded(
                                          child: Text(
                                            '1 member pending debit',
                                            style: GoogleFonts.jetBrainsMono(
                                              color: Color(0xFF3C4A3D),
                                              fontSize: 11,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  IntrinsicHeight(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Column(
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
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                            ),
                            Expanded(
                              // 3. line under the "2" box
                              child: VerticalDivider(
                                width: 20,
                                thickness: 1,
                                color: Color(0xFF3C4A3D),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(width: 5),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.only(bottom: 8.0),
                            child: Container(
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
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 8,
                                        ),
                                        decoration: BoxDecoration(
                                          color: Color(0xFFFAE500),
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          children: [
                                            Icon(Icons.stars_rounded, size: 14),
                                            Text(
                                              'Your Turn (Hand #3)',
                                              style: GoogleFonts.hankenGrotesk(
                                                color: Color(0xFF1F1C00),
                                                fontSize: 12,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 8,
                                        ),
                                        decoration: BoxDecoration(
                                          color: Color(0xFFC3BA6F),
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          children: [
                                            Icon(Icons.stars_rounded, size: 14),
                                            Text(
                                              'In 18 days',
                                              style: GoogleFonts.jetBrainsMono(
                                                color: Color(0xFF695F00),
                                                fontSize: 12,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 4),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(12),
                                        child: Image.asset('images/border.png'),
                                      ),
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              Text(
                                                'You (Alex M.)',
                                                style:
                                                    GoogleFonts.hankenGrotesk(
                                                      color: Color(0xFF1A1C1C),
                                                      fontSize: 12,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                              ),
                                              TextButton(
                                                onPressed: () {},
                                                style: TextButton.styleFrom(
                                                  shape:
                                                      RoundedRectangleBorder(),
                                                  backgroundColor: Color(
                                                    0xFFEEEEEE,
                                                  ),
                                                  tapTargetSize:
                                                      MaterialTapTargetSize
                                                          .shrinkWrap,
                                                  minimumSize: Size.zero,
                                                ),
                                                child: Text(
                                                  'OWNER',
                                                  style:
                                                      GoogleFonts.jetBrainsMono(
                                                        color: Color(
                                                          0xFF3C4A3D,
                                                        ),
                                                        fontSize: 10,
                                                      ),
                                                ),
                                              ),
                                            ],
                                          ),
                                          Text(
                                            'Scheduled: Dec\n06, 2024',
                                            style: GoogleFonts.jetBrainsMono(
                                              color: Color(0xFF3C4A3D),
                                              fontSize: 12,
                                            ),
                                          ),
                                        ],
                                      ),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              '\$2,500.00',
                                              style: GoogleFonts.hankenGrotesk(
                                                color: Color(0xFF1A1C1C),
                                                fontSize: 20,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            Text(
                                              'Direct Deposit',
                                              style: GoogleFonts.jetBrainsMono(
                                                color: Color(0xFF006D33),
                                                fontSize: 12,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 4),
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Color(0xFFF3F3F4),
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: Container(
                                            child: Row(
                                              children: [
                                                Icon(Icons.account_balance),
                                                SizedBox(width: 5),
                                                Expanded(
                                                  child: Text(
                                                    'Default: Wells Fargo Checking (..8821)',
                                                    style:
                                                        GoogleFonts.jetBrainsMono(
                                                          color: Color(
                                                            0xFF1A1C1C,
                                                          ),
                                                        ),
                                                  ),
                                                ),
                                                TextButton(
                                                  onPressed: () {},
                                                  child: Text(
                                                    'Change',
                                                    style:
                                                        GoogleFonts.jetBrainsMono(
                                                          color: Color(
                                                            0xFF00D66B,
                                                          ),
                                                        ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,

                      children: [
                        Column(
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
                                    color: Color(0xFF1F1C00),
                                    fontSize: 14,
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
                        SizedBox(width: 5),
                        Expanded(
                          child: Padding(
                            padding: EdgeInsets.only(bottom: 8.0),
                            child: Container(
                              width: 320,
                              padding: EdgeInsets.symmetric(
                                vertical: 12,
                                horizontal: 12,
                              ),
                              decoration: BoxDecoration(
                                color: Color(0xFFF3F3F4),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Column(
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        'Dec 20, 2024',
                                        style: GoogleFonts.jetBrainsMono(
                                          color: Color(0xFF3C4A3D),
                                          fontSize: 12,
                                        ),
                                      ),
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 8,
                                        ),
                                        decoration: BoxDecoration(
                                          color: Color(0xABE2E2E2),
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                        child: Row(
                                          children: [
                                            Text(
                                              'Scheduled',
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
                                  SizedBox(height: 4),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(12),
                                        child: Image.asset('images/border.png'),
                                      ),
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              Text(
                                                'Michael Chen',
                                                style:
                                                    GoogleFonts.hankenGrotesk(
                                                      color: Color(0xFF1A1C1C),
                                                      fontSize: 14,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                              ),
                                              Icon(
                                                Icons.verified,
                                                color: Color(0xFF006D33),
                                                size: 10,
                                              ),
                                            ],
                                          ),
                                          Text(
                                            'Hand #4 • Pre-\nauthorized Debit',
                                            style: GoogleFonts.jetBrainsMono(
                                              color: Color(0xFF3C4A3D),
                                              fontSize: 12,
                                            ),
                                          ),
                                        ],
                                      ),
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            '\$2,500.00',
                                            style: GoogleFonts.hankenGrotesk(
                                              color: Color(0xFF1A1C1C),
                                              fontSize: 12,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          Text(
                                            'In 32 days',
                                            style: GoogleFonts.jetBrainsMono(
                                              color: Color(0xFF3C4A3D),
                                              fontSize: 12,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,

                      children: [
                        Column(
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
                                  '5',
                                  style: GoogleFonts.jetBrainsMono(
                                    color: Color(0xFF1F1C00),
                                    fontSize: 14,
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
                        SizedBox(width: 5),
                        Expanded(
                          child: Padding(
                            padding: EdgeInsets.only(bottom: 8.0),
                            child: Container(
                              width: 320,
                              padding: EdgeInsets.symmetric(
                                vertical: 12,
                                horizontal: 12,
                              ),
                              decoration: BoxDecoration(
                                color: Color(0xFFF3F3F4),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Column(
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        'Jan 03, 2025',
                                        style: GoogleFonts.jetBrainsMono(
                                          color: Color(0xFF3C4A3D),
                                          fontSize: 12,
                                        ),
                                      ),
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 8,
                                        ),
                                        decoration: BoxDecoration(
                                          color: Color(0xABE2E2E2),
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                        child: Row(
                                          children: [
                                            Icon(
                                              Icons.flag_outlined,
                                              size: 12,
                                              color: Color(0xFF695F00),
                                            ),
                                            Text(
                                              'Final Cycle Pot',
                                              style: GoogleFonts.hankenGrotesk(
                                                color: Color(0xFF1A1C1C),
                                                fontSize: 12,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 4),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(12),
                                        child: Image.asset('images/border.png'),
                                      ),
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              Text(
                                                'David Kim',
                                                style:
                                                    GoogleFonts.hankenGrotesk(
                                                      color: Color(0xFF1A1C1C),
                                                      fontSize: 14,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                              ),
                                              Icon(
                                                Icons.verified,
                                                color: Color(0xFF006D33),
                                                size: 10,
                                              ),
                                            ],
                                          ),
                                          Text(
                                            'Hand #5 • Trip\nDeparture Date',
                                            style: GoogleFonts.jetBrainsMono(
                                              color: Color(0xFF3C4A3D),
                                              fontSize: 12,
                                            ),
                                          ),
                                        ],
                                      ),
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            '\$2,500.00',
                                            style: GoogleFonts.hankenGrotesk(
                                              color: Color(0xFF1A1C1C),
                                              fontSize: 12,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          Text(
                                            'Pool Final',
                                            style: GoogleFonts.jetBrainsMono(
                                              color: Color(0xFF3C4A3D),
                                              fontSize: 12,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 24),
                  Container(
                    padding: EdgeInsets.symmetric(vertical: 12, horizontal: 12),
                    decoration: BoxDecoration(
                      color: Color(0xFFEEEEEE),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,

                          children: [
                            Container(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Icon(
                                    Icons.lock_clock_rounded,
                                    color: Color(0xFF006D33),
                                    size: 15,
                                  ),
                                  SizedBox(width: 4),
                                  Text(
                                    'Escrow Disbursal Protocol',
                                    style: GoogleFonts.hankenGrotesk(
                                      color: Color(0xFF1A1C1C),
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            Text(
                              'Zero Fees',
                              style: GoogleFonts.jetBrainsMono(
                                color: Color(0xFF3C4A3D),
                                fontSize: 12,
                                //fontWeight: FontWeight.bold
                              ),
                            ),
                          ],
                        ),
                        Text(
                          'Contributions are automatically debited on Thursday atmidnight and disburse by 9:00 AM Friday. Payout orderwas randomly assigned via smart contract on poolcreation date.',
                          style: GoogleFonts.hankenGrotesk(
                            color: Color(0xFF3C4A3D),
                            fontSize: 12,
                          ),
                        ),
                        SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Icon(Icons.swap_horiz, color: Color(0xFF006D33)),
                            SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                textAlign: TextAlign.center,
                                'Request Slot Swap with Member',
                                style: GoogleFonts.hankenGrotesk(
                                  color: Color(0xFF006D33),
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Expanded(
                              child: Text(
                                'Both parties must approve',
                                style: GoogleFonts.jetBrainsMono(
                                  color: Color(0xFF3C4A3D),
                                  fontSize: 14,
                                  // fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 24),
                  ElevatedButton.icon(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      backgroundColor: Color(0XFFFAE500),
                      fixedSize: Size(350, 56),
                    ),
                    icon: Icon(Icons.swap_horiz, color: Color(0xFF1F1C00)),
                    iconAlignment: IconAlignment.end,
                    label: Text(
                      'Request Payout Slot Swap',
                      style: GoogleFonts.hankenGrotesk(
                        color: Color(0xFF1F1C00),
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () {},
                    icon: Icon(Icons.shield, color: Color(0xFF006D33)),
                    label: Text(
                      '256-Bit Smart Escrow • Bank-Grade Rotational Protocol',
                      style: GoogleFonts.hankenGrotesk(
                        color: Color(0xFF3C4A3D),
                        fontSize: 12,
                      ),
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
