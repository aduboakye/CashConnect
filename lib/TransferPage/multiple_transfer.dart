//import 'package:cashconnect_fanancial_suite/TransferPage/multiple_transfer.dart';
import 'package:cashconnect_fanancial_suite/TransferPage/add_BatchTransfer.dart';
import 'package:cashconnect_fanancial_suite/TransferPage/confirm_multipleTransfer.dart';
import 'package:cashconnect_fanancial_suite/TransferPage/customMultiple_payment.dart';
import 'package:cashconnect_fanancial_suite/TransferPage/multiple_splitpayment.dart';
import 'package:cashconnect_fanancial_suite/TransferPage/scheduleTransfer_page.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:cashconnect_fanancial_suite/TransferPage/scheduleTransfer_page.dart';

class MultipleTransfer extends StatefulWidget {
  const MultipleTransfer({super.key});

  @override
  State<MultipleTransfer> createState() => _MultipleTransferState();
}

class _MultipleTransferState extends State<MultipleTransfer> {
  List<String> amoutdecision = ['Equal Spilt', 'Custom amount'];
  int selection = 0;

  Widget decison() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: List.generate(amoutdecision.length, (index) {
        final bool isSelected = selection == index;
        return TextButton(
          onPressed: () {
            setState(() {
              selection = index;
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => index == 0
                      ? MultipleSplitpayment()
                      : CustommultiplePayment(),
                ),
              );
            });
          },
          style: TextButton.styleFrom(
            backgroundColor: isSelected
                ? const Color(0xFFFFFFFF)
                : const Color(0xFFEEEEEE),
            foregroundColor: isSelected
                ? Color(0xFF1A1C1C)
                : const Color(0xFF5E5E5E),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: Text(
            amoutdecision[index],
            style: GoogleFonts.hankenGrotesk(
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        );
      }),
    );
  }

  bool isEnable = false;
  Widget addmembers({
    required String image,
    required String nameTitle,
    required String namesubTitle,
    required String description,
    required String amount,
    required IconData verifiedmember,
    required IconData subicon,
  }) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Color(0xFFFFFFFF),
        border: Border.all(),
      ),
      padding: EdgeInsets.symmetric(vertical: 14, horizontal: 14),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,

            children: [
              Container(
                width: 200,
                child: Row(
                  //mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ClipRRect(
                      child: Image.asset(image),
                      borderRadius: BorderRadiusGeometry.circular(12),
                    ),
                    SizedBox(width: 6),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          nameTitle,
                          style: GoogleFonts.hankenGrotesk(
                            color: Color(0xFF1A1C1C),
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          namesubTitle,
                          style: GoogleFonts.jetBrainsMono(
                            color: Color(0xFF5E5E5E),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                    Icon(Icons.verified, color: Color(0xFF006D33)),
                  ],
                ),
              ),

              Icon(Icons.close),
            ],
          ),
          SizedBox(height: 5),
          Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: Container(
                      width: 222.43,
                      height: 38,
                      padding: EdgeInsets.only(
                        left: 28,
                        right: 12,
                        top: 8,
                        bottom: 8,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4),
                        color: Color(0xFFF3F3F4),
                      ),
                      child: Text(
                        amount,
                        style: GoogleFonts.jetBrainsMono(fontSize: 14),
                      ),
                    ),
                  ),
                  SizedBox(width: 5),
                  Expanded(
                    child: Container(
                      width: 97.74,
                      height: 34,
                      padding: EdgeInsets.symmetric(
                        vertical: 8,
                        horizontal: 10,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4),
                        color: Color(0xFFF3F3F4),
                      ),
                      child: Row(
                        children: [
                          Icon(subicon),
                          Text(
                            description,
                            style: GoogleFonts.hankenGrotesk(fontSize: 12),
                          ),
                        ],
                      ),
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => AddBatchtransfer()),
            );
          },
          icon: Icon(Icons.arrow_back),
        ),
        title: Text(
          'Send to Multiple',
          style: GoogleFonts.hankenGrotesk(
            color: Color(0xFF1A1C1C),
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsetsGeometry.symmetric(horizontal: 16, vertical: 16),
            child: Column(
              children: [
                Container(
                  width: 358,
                  decoration: BoxDecoration(
                    //  border: Border.all(),
                    borderRadius: BorderRadius.circular(8),
                    color: Color(0xFFE2EAE1),
                  ),
                  padding: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.bolt_outlined,
                                color: Color(0xFF006D33),
                              ),
                              Text(
                                'BATCH TRANSFER',
                                style: GoogleFonts.hankenGrotesk(
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF006D33),
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                          Text(
                            'Send to 2 or more recipients simultaneously \nwith zero fees',
                            style: GoogleFonts.hankenGrotesk(
                              color: Color(0xFF3C4A3D),
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                      //IconButton(onPressed: (){}, icon: Icon(Icons.groups))
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: Color(0xFF7DCFB5),
                        ),
                        child: IconButton(
                          onPressed: () {},
                          icon: Icon(Icons.groups),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 16),
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(vertical: 12, horizontal: 12),
                  //height: 44,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Color(0xFFEEEEEE),
                  ),
                  child: decison(),
                ),
                SizedBox(height: 16),
                Container(
                  width: double.infinity,
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'RECIPIENTS (3 ADDED)',
                            style: GoogleFonts.hankenGrotesk(
                              color: Color(0xFF3C4A3D),
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                          Text(
                            '3 OF 20 MAX',
                            style: GoogleFonts.libertinusMono(
                              color: Color(0xFF006D33),
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 12),
                addmembers(
                  image: 'images/border.png',
                  nameTitle: 'Sarah Jenkins',
                  namesubTitle: '@sarahj',
                  description: 'Split Dinner',
                  amount: r'$ 120.00',
                  verifiedmember: Icons.verified,
                  subicon: Icons.restaurant,
                ),
                SizedBox(height: 12),
                addmembers(
                  image: 'images/border.png',
                  nameTitle: 'Sarah Jenkins',
                  namesubTitle: '@sarahj',
                  description: 'Split Dinner',
                  amount: r'$ 120.00',
                  verifiedmember: Icons.verified,
                  subicon: Icons.restaurant,
                ),
                SizedBox(height: 12),
                addmembers(
                  image: 'images/border.png',
                  nameTitle: 'Sarah Jenkins',
                  namesubTitle: '@sarahj',
                  description: 'Split Dinner',
                  amount: r'$ 120.00',
                  verifiedmember: Icons.verified,
                  subicon: Icons.restaurant,
                ),
                SizedBox(height: 12),
                DottedBorder(
                  options: RectDottedBorderOptions(
                    strokeWidth: 1.5,
                    dashPattern: [3, 4],
                    color: Color(0xFFBBCBB9),
                  ),
                  child: Container(
                    width: 358,
                    height: 52,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.add_circle_outline_outlined,
                          color: Color(0xFF006D33),
                        ),
                        Text(
                          'Add Another Recipient',
                          style: GoogleFonts.hankenGrotesk(
                            color: Color(0xFF006D33),
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 16),
                Container(
                  width: 358,
                  padding: EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Color(0xFFF3F3F4),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Icon(Icons.edit_document),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Text(
                                'Set as Auto-Pay / Recurring',
                                style: GoogleFonts.hankenGrotesk(
                                  color: Color(0xFF1A1C1C),
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                'Repeat this batch transfer automatically',
                                style: GoogleFonts.hankenGrotesk(
                                  color: Color(0xFF1A1C1C),
                                  fontSize: 11,
                                ),
                              ),
                            ],
                          ),
                          Switch(
                            value: isEnable,
                            onChanged: (bool value) {
                              setState(() {
                                isEnable = value;
                              });
                            },
                            activeThumbColor: Colors.white,
                            activeTrackColor: Colors.green,
                            inactiveThumbColor: Colors.grey,
                            inactiveTrackColor: Colors.grey.shade300,
                          ),
                        ],
                      ),
                      SizedBox(height: 10),

                      Divider(height: 1, thickness: 1),
                      SizedBox(height: 10),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Scheduled cadence:',
                            style: GoogleFonts.hankenGrotesk(
                              color: Color(0xFF1A1C1C),
                              fontSize: 12,
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              showModalBottomSheet(
                                context: context,
                                isScrollControlled: true,
                                builder: (context) {
                                  return const ScheduletransferPage();
                                },
                              );
                            },
                            child: Container(
                              width: 102.76,
                              height: 26,
                              padding: EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: Color(0xFFFFFFFF),
                              ),
                              child: Text(
                                'Every Friday',
                                style: GoogleFonts.hankenGrotesk(
                                  color: Color(0xFF006D33),
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 16),
                Container(
                  width: 358,
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Color(0xFFF3F3F4),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Total Transfer Amount',
                            style: GoogleFonts.hankenGrotesk(
                              color: Color(0xFF1A1C1C),
                              fontSize: 12,
                            ),
                          ),
                          Text(
                            r'$ 355.00',
                            style: GoogleFonts.hankenGrotesk(
                              color: Color(0xFF1A1C1C),
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 10),
                      Divider(height: 1, thickness: 1),
                      SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Icon(Icons.account_balance_wallet),
                              Text(
                                'Funding Source',
                                style: GoogleFonts.hankenGrotesk(
                                  color: Color(0xFF1A1C1C),
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                          Column(
                            children: [
                              Text(
                                'Main Checking (•••• 4921)',
                                style: GoogleFonts.hankenGrotesk(
                                  color: Color(0xFF1A1C1C),
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                r'Avail: $4,250.00',
                                style: GoogleFonts.hankenGrotesk(
                                  color: Color(0xFF1A1C1C),
                                  fontSize: 10,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Icon(Icons.bolt),
                              Text(
                                'Transfer Speed',
                                style: GoogleFonts.hankenGrotesk(
                                  color: Color(0xFF1A1C1C),
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                          Text(
                            'Instant to all recipients',
                            style: GoogleFonts.hankenGrotesk(
                              color: Color(0xFF006D33),
                              fontWeight: FontWeight.bold,

                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Icon(Icons.price_check_outlined),
                              Text(
                                'Transfer Fee',
                                style: GoogleFonts.hankenGrotesk(
                                  color: Color(0xFF1A1C1C),
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                          Text(
                            r'$ 0.0 (Free)',
                            style: GoogleFonts.hankenGrotesk(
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
                SizedBox(height: 16),
                SafeArea(
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ConfirmMultipletransfer(),
                          ),
                        );
                      },
                      icon: Icon(Icons.arrow_forward, color: Colors.black),
                      iconAlignment: IconAlignment.end,
                      style: ElevatedButton.styleFrom(
                        fixedSize: Size(350, 56),
                        backgroundColor: Color(0xFFFAE500),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      label: Text(
                        'Send \$355.00 to 3 People',
                        style: TextStyle(color: Colors.black, fontSize: 16),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
