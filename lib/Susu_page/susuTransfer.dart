import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Susutransfer extends StatefulWidget {
  const Susutransfer({super.key});

  @override
  State<Susutransfer> createState() => _SusuContributionpageState();
}

class _SusuContributionpageState extends State<Susutransfer> {
  List<String> keypadkeys = [
    '1',
    '2',
    '3',
    '4',
    '5',
    '6',
    '7',
    '9',
    '0',
    '.',
    '⌫',
  ];
  Widget keypad() {
    return GridView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: keypadkeys.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        mainAxisExtent: 60,
      ),
      itemBuilder: (context, index) {
        final key = keypadkeys[index];
        return TextButton(
          onPressed: () {
            debugPrint('key is press : $key');
          },
          style: TextButton.styleFrom(
            backgroundColor: const Color(0xFFFFFFFF),
            foregroundColor: const Color(0xFF1A1C1C),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: Text(
            key,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
          ),
        );
      },
    );
  }

  List<String> subamount = [
    r'$50',
    r'$100',
    '\$200•\nFair\nShare',
    '\$600•\nPool\nRemainder',
  ];
  Widget amount() {
    return Row(
      children: List.generate(subamount.length, (index) {
        final number = subamount[index];

        return Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 3),
            child: TextButton(
              onPressed: () {},
              style: TextButton.styleFrom(
                minimumSize: Size.zero,
                padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                backgroundColor: index == 2
                    ? const Color(0xFF63FF94)
                    : const Color(0xFFEEEEEE),
              ),
              child: Text(
                number,
                textAlign: TextAlign.center,
                style: GoogleFonts.jetBrainsMono(
                  color: const Color(0xFF1A1C1C),
                  fontSize: 14,
                ),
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
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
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
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 7),
                      LinearProgressIndicator(
                        value: 0.6,
                        color: Color(0xFF00D66B),
                        backgroundColor: Color(0xFFE2E2E2),
                        minHeight: 5,
                        borderRadius: BorderRadiusGeometry.circular(12),
                      ),
                      SizedBox(height: 7),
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
                                Icon(
                                  Icons.star_border_purple500_outlined,
                                  size: 16,
                                  color: Color(0xFF695F00),
                                ),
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
                                Icon(
                                  Icons.account_balance_wallet,
                                  color: Color(0xFF006D33),
                                  size: 16,
                                ),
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
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                child: Column(
                  children: [
                    Text(
                      'YOU ARE SENDING',
                      style: GoogleFonts.hankenGrotesk(
                        color: Color(0xFF3C4A3D),
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Center(
                      child: SizedBox(
                        width: 180,
                        child: TextField(
                          textAlign: TextAlign.start,
                          textAlignVertical: TextAlignVertical.center,
                          style: GoogleFonts.hankenGrotesk(
                            color: const Color(0xFF1A1C1C),
                            fontWeight: FontWeight.bold,
                            fontSize: 48,
                          ),
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            isDense: true,
                            contentPadding: EdgeInsets.zero,
                            prefixIconConstraints: const BoxConstraints(
                              minWidth: 40,
                              minHeight: 48,
                            ),
                            prefixIcon: const Icon(
                              Icons.attach_money,
                              color: Color(0xFF006D33),
                              size: 40,
                            ),
                            hintText: '0.00',
                            hintStyle: GoogleFonts.hankenGrotesk(
                              color: const Color(0xFF1A1C1C),
                              fontWeight: FontWeight.bold,
                              fontSize: 48,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Container(
                      width: 300,
                      height: 28,
                      padding: EdgeInsets.symmetric(horizontal: 8),
                      decoration: BoxDecoration(
                        color: Color(0xFFE1E0E0),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.circle,
                            color: Color(0xFF006D33),
                            size: 10,
                          ),
                          const SizedBox(width: 4),

                          Text(
                            r'Zero fee • Instant settlement',
                            style: GoogleFonts.jetBrainsMono(
                              color: Color(0xFF3C4A3D),
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 4),
                    amount(),
                  ],
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  color: Color(0xFFF3F3F4),
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: Color(0xFFE8E8E8),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        Icons.account_balance,
                        color: Color(0xFF1A1C1C),
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Chase Premier Checking (•••• 4921)',
                          style: GoogleFonts.hankenGrotesk(
                            color: Color(0xFF1A1C1C),
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          r'Direct debit • Balance $4,250.00',
                          style: GoogleFonts.hankenGrotesk(
                            color: Color(0xFF3C4A3D),
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    TextButton.icon(
                      onPressed: () {},
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.symmetric(
                          horizontal: 5,
                          vertical: 5,
                        ),
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        backgroundColor: const Color(0xFFEEEEEE),
                      ),
                      icon: Icon(Icons.keyboard_arrow_down),
                      iconAlignment: IconAlignment.end,
                      label: Text(
                        'Change',

                        textAlign: TextAlign.center,
                        style: GoogleFonts.jetBrainsMono(
                          color: const Color(0xFF1A1C1C),
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 12),
              keypad(),
              SizedBox(height: 10),

              SafeArea(
                top: false,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(
                        width: double.infinity,
                        height: 56,
                        child: ElevatedButton.icon(
                          onPressed: () {},
                          icon: const Icon(
                            Icons.arrow_forward,
                            color: Colors.black,
                          ),
                          iconAlignment: IconAlignment.end,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFFAE500),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          label: const Text(
                            'Review Contribution',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextButton.icon(
                        onPressed: () {},
                        style: TextButton.styleFrom(
                          minimumSize: Size.zero,
                          padding: EdgeInsets.zero,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        icon: const Icon(
                          Icons.verified_user,
                          color: Color(0xFF006D33),
                          size: 18,
                        ),
                        label: const Text(
                          '256-Bit Bank-Grade Encryption • FDIC Insured',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Color(0xFF5E5E5E),
                            fontSize: 11,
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
      ),
    );
  }
}
