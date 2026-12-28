import 'package:cashconnect_fanancial_suite/TransferPage/complete_multipleTransfer.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';

class Confirmmultiplepayment extends StatefulWidget {
  const Confirmmultiplepayment({super.key});

  @override
  State<Confirmmultiplepayment> createState() => _ConfirmcustompaymentState();
}

class _ConfirmcustompaymentState extends State<Confirmmultiplepayment> {
  Widget receipient({
    required String name,
    required String username,
    required String description,
    required String accountType,
    required String amount,
    required String shareDescription,
    required String image,
    required IconData icon,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 12, horizontal: 12),
      decoration: BoxDecoration(
        color: Color(0xFFFFFFFF),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Stack(
                clipBehavior: Clip.none,

                children: [
                  ClipRRect(
                    borderRadius: BorderRadiusGeometry.circular(12),
                    child: Image.asset(image),
                  ),
                  Positioned(
                    bottom: 0,
                    right: -4,
                    child: Center(
                      child: Container(
                        width: 14,
                        height: 14,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Color(0xFF006D33),
                        ),
                        child: Icon(Icons.check, color: Colors.white, size: 13),
                      ),
                    ),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        name,
                        style: GoogleFonts.hankenGrotesk(
                          fontSize: 20,
                          color: Color(0xFF1A1C1C),
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(width: 2),
                      Text(
                        username,
                        style: GoogleFonts.jetBrainsMono(
                          color: Color(0xFF5E5E5E),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    description,
                    style: GoogleFonts.hankenGrotesk(
                      color: Color(0xFF3C4A3D),
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Row(
                    children: [
                      Icon(icon, color: Color(0xFF006D33), size: 12),
                      SizedBox(width: 2),
                      Text(
                        accountType,
                        style: GoogleFonts.jetBrainsMono(
                          color: Color(0xFF006D33),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Column(
                children: [
                  Text(
                    amount,
                    style: GoogleFonts.hankenGrotesk(
                      fontSize: 20,
                      color: Color(0xFF1A1C1C),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    shareDescription,
                    style: GoogleFonts.jetBrainsMono(
                      color: Color(0xFF5E5E5E),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  int selectedIndex = 0;

  Widget options({required String text1, required String text2}) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFFEEEEEE),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          // First option
          Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  selectedIndex = 0;
                });
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 3,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: selectedIndex == 0
                      ? Colors.white
                      : const Color(0xFFEEEEEE),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.pie_chart_outline,
                      size: 18,
                      color: selectedIndex == 0
                          ? const Color(0xFF006D33)
                          : const Color(0xFF5E5E5E),
                    ),
                    const SizedBox(width: 4),
                    Flexible(
                      child: Text(
                        text1,
                        textAlign: TextAlign.center,
                        style: GoogleFonts.hankenGrotesk(
                          color: selectedIndex == 0
                              ? Colors.black
                              : const Color(0xFF5E5E5E),
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Second option
          Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  selectedIndex = 1;
                });
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 3,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: selectedIndex == 1
                      ? Colors.white
                      : const Color(0xFFEEEEEE),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.tune_outlined,
                      size: 18,
                      color: selectedIndex == 1
                          ? const Color(0xFF006D33)
                          : const Color(0xFF5E5E5E),
                    ),
                    const SizedBox(width: 4),
                    Flexible(
                      child: Text(
                        text2,
                        textAlign: TextAlign.center,
                        style: GoogleFonts.hankenGrotesk(
                          color: selectedIndex == 1
                              ? Colors.black
                              : const Color(0xFF5E5E5E),
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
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
      appBar: AppBar(
        leadingWidth: double.infinity,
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
                          Icons.folder_special_outlined,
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
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 24),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  gradient: RadialGradient(
                    radius: 0.5,
                    stops: [0.1, 1.0],
                    center: Alignment.topRight,
                    colors: [Color(0xFF0D5C33), Color(0xFF2F3131)],
                  ),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'TOTAL BATCH\nAMOUNT',
                          style: GoogleFonts.jetBrainsMono(
                            fontSize: 12,
                            color: Color(0xFFF0F1F1),
                          ),
                        ),
                        TextButton.icon(
                          onPressed: () {},
                          style: TextButton.styleFrom(
                            //tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            backgroundColor: Color(0xFF253726),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            //minimumSize: Size.zero,
                            padding: EdgeInsets.symmetric(horizontal: 5),
                          ),
                          icon: Icon(
                            Icons.bolt_outlined,
                            color: Color(0xFF29E376),
                          ),
                          label: Text(
                            'Instant • 0%\nFee',
                            style: GoogleFonts.jetBrainsMono(
                              color: Color(0xFF29E376),
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 24),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,

                      children: [
                        Text(
                          '\$600.00',
                          style: GoogleFonts.hankenGrotesk(
                            color: Color(0xFFFFFFFF),
                            fontSize: 48,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        Text(
                          'USD',
                          style: GoogleFonts.jetBrainsMono(
                            color: Color(0xFFF0F1F1),
                            fontSize: 12,
                            //fontWeight: FontWeight.w900,
                          ),
                        ),
                      ],
                    ),

                    Row(
                      children: [
                        Icon(
                          Icons.check_circle_outline_outlined,
                          color: Color(0xFF29E376),
                          size: 15,
                        ),
                        SizedBox(width: 4),
                        Text(
                          '3 recipients split symmetrically',
                          style: GoogleFonts.hankenGrotesk(
                            color: Color(0xFFF0F1F1),
                            fontSize: 16,
                            // fontWeight: FontWeight.w900,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 24),

                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 2),
                      decoration: BoxDecoration(
                        color: Color(0xFF2C2B2B),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.account_balance,
                                color: Color(0xFF29E376),
                              ),
                              Text(
                                'Chase Premier (•••• 4921)',
                                style: GoogleFonts.hankenGrotesk(
                                  color: Color(0xFFF0F1F1),
                                  fontSize: 14,
                                ),
                              ),

                              Text(
                                '\$4,250.00 Available',
                                style: GoogleFonts.jetBrainsMono(
                                  color: Color(0xFFF0F1F1),
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Balance after dispatch',
                                style: GoogleFonts.hankenGrotesk(
                                  color: Color(0xFFF0F1F1),
                                  fontSize: 14,
                                ),
                              ),

                              Text(
                                '\$3,650.00',
                                style: GoogleFonts.jetBrainsMono(
                                  color: Color(0xFF29E376),
                                  fontSize: 12,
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
                padding: EdgeInsets.symmetric(vertical: 12, horizontal: 12),
                decoration: BoxDecoration(
                  color: Color(0xFFFFFFFF),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'CALCULATION LOGIC',
                          style: GoogleFonts.jetBrainsMono(
                            color: Color(0xFF5E5E5E),
                            fontSize: 12,
                          ),
                        ),
                        Text(
                          'Remainder: \$0.00',
                          style: GoogleFonts.jetBrainsMono(
                            color: Color(0xFF006D33),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 12),
                    options(
                      text1: 'Equal Split (\$200 each)',
                      text2: 'Custom Allocations',
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Allocated Recipients',
                    style: GoogleFonts.hankenGrotesk(
                      color: Color(0xFF1A1C1C),
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    '3 verified targets',
                    style: GoogleFonts.jetBrainsMono(
                      color: Color(0xFF5E5E5E),
                      fontSize: 12,
                      //fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 4),
              receipient(
                name: 'Sarah Jenkins',
                username: '@sarahj',
                description: 'Split Dinner & Rent Pool',
                accountType: 'Verified ACH • Direct',
                amount: '\$200.00',
                shareDescription: '1/3 Share',
                image: 'images/border.png',
                icon: Icons.verified_outlined,
              ),
              SizedBox(height: 4),
              receipient(
                name: 'Michael Chen',
                username: '@mchen',
                description: 'Groceries Reimbursement',
                accountType: 'Instant CashPay •Linked',
                amount: '\$200.00',
                shareDescription: '1/3 Share',
                image: 'images/border.png',
                icon: Icons.bolt_outlined,
              ),
              SizedBox(height: 4),
              receipient(
                name: 'Elena Rodrigo',
                username: '@elena_r',
                description: 'Utilities & High-speed Internet',
                accountType: 'CashPay Wallet • Direct',
                amount: '\$200.00',
                shareDescription: '1/3 Share',
                image: 'images/border.png',
                icon: Icons.account_balance_wallet,
              ),
              SizedBox(height: 24),
              Container(
                padding: EdgeInsets.symmetric(vertical: 24, horizontal: 24),
                decoration: BoxDecoration(
                  color: Color(0xFFF3F3F4),
                  borderRadius: BorderRadiusGeometry.circular(8),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: Color(0xFF63FF94),
                            borderRadius: BorderRadiusGeometry.circular(4),
                          ),
                          child: Icon(
                            FluentIcons.shield_lock_24_regular,
                            color: Colors.black87,
                            size: 28,
                          ),
                        ),
                        SizedBox(width: 4),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'CASHPAY SMART ESCROW GUARD',
                              style: GoogleFonts.hankenGrotesk(
                                color: Color(0xFF1A1C1C),
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              '256-bit FDIC Member Bank Custody',
                              style: GoogleFonts.jetBrainsMono(
                                color: Color(0xFF5E5E5E),
                                fontSize: 12,
                                //fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(height: 12),
                    IntrinsicHeight(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(
                            child: Container(
                              padding: EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Color(0xFFFFFFFF),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Settlement Speed',
                                    style: GoogleFonts.jetBrainsMono(
                                      color: Color(0xFF5E5E5E),
                                      fontSize: 12,
                                    ),
                                  ),
                                  SizedBox(height: 6),
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.timer_outlined,
                                        color: Color(0xFF006D33),
                                        size: 18,
                                      ),
                                      SizedBox(width: 3),
                                      Flexible(
                                        child: Text(
                                          '< 30 seconds',
                                          style: GoogleFonts.jetBrainsMono(
                                            color: Color(0xFF006D33),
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

                          SizedBox(width: 8),

                          Expanded(
                            child: Container(
                              padding: EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Color(0xFFFFFFFF),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Cancellation\nWindow',
                                    style: GoogleFonts.jetBrainsMono(
                                      color: Color(0xFF5E5E5E),
                                      fontSize: 12,
                                    ),
                                  ),
                                  SizedBox(height: 6),
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.undo,
                                        color: Color(0xFF006D33),
                                        size: 18,
                                      ),
                                      SizedBox(width: 3),
                                      Flexible(
                                        child: Text(
                                          '5s Instant Recall',
                                          style: GoogleFonts.jetBrainsMono(
                                            color: Color(0xFF006D33),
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
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const CompleteMultipletransfer()),
                  );
                },
                style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(12)
                    ),
                    fixedSize: Size(348, 76),
                    backgroundColor: Color(0xFFFAE500)
                ),
                icon: Icon(Icons.arrow_forward,color: Color(0xFF1F1C00),),
                iconAlignment: IconAlignment.end,
                label: Text(
                  'Confirm & Initiate Batch',
                  style: GoogleFonts.hankenGrotesk(
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1F1C00),
                    fontSize: 20,
                  ),
                ),
              ),
              TextButton.icon(onPressed: (){}, icon: Icon(Icons.fingerprint,color: Color(0xFF006D33),),
                label:Text(
                'FaceID / TouchID authorization prompt follows',
                style: GoogleFonts.jetBrainsMono(
                  color: Color(0xFF5E5E5E),
                  fontSize: 12,
                ),
              ),),
          Text(
            'Edit Batch Recipients or Custom Split',
            style: GoogleFonts.hankenGrotesk(
              color: Color(0xFF3C4A3D),
              fontSize: 12,
              fontWeight: FontWeight.w700,
              decoration: TextDecoration.underline,
              decorationColor: Color(0xFF3C4A3D),
              decorationThickness: 1.5,
              decorationStyle: TextDecorationStyle.solid,
            )
          )
            ],
          ),
        ),
      ),
    );
  }
}
