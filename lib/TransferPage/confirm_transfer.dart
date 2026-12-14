import 'package:cashconnect_fanancial_suite/TransferPage/cashpayTransferdashboard.dart';
import 'package:cashconnect_fanancial_suite/TransferPage/sucessful_transfer.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ConfirmTransfer extends StatefulWidget {
  const ConfirmTransfer({super.key});

  @override
  State<ConfirmTransfer> createState() => _ConfirmTransferState();
}

class _ConfirmTransferState extends State<ConfirmTransfer> {
  List<String> decisiontext = ['Instant (Now)', 'Schedule Later'];
  List<String> decisionpayment = ['One-time', 'Weekly','Monthly'];
  int decisionpaymentindex= 0;
  Widget scheduledecision (){
   return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: List.generate(decisionpayment.length, (index) {
        final text = decisionpayment[index];
        final selected = decisionpaymentindex == index;
        return TextButton(
          onPressed: () {
            setState(() {
              decisionpaymentindex = index;
            });
          },
          style: TextButton.styleFrom(
            minimumSize: Size.zero,
            padding: EdgeInsets.symmetric(horizontal: 10,vertical: 4),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            backgroundColor: selected
                ? Color(0xFF006D33)
                : Color(0xFFEEEEEE),
            foregroundColor: selected ? Color(0xFFFFFFFF) : Color(0xFF3C4A3D),
          ),
          child: Text(
            text,
            style: GoogleFonts.hankenGrotesk(
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
        );
      }),
    );
  }
  int selectindex = 0;
  Widget decision() {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 4, horizontal: 4),
      decoration: BoxDecoration(
        color: Color(0xFFEEEEEE),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: List.generate(decisiontext.length, (index) {
          final text = decisiontext[index];
          final selected = selectindex == index;
          return TextButton(
            onPressed: () {
              setState(() {
                selectindex = index;
              });
            },
            style: TextButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              backgroundColor: selected
                  ? Color(0xFFF9F9F9)
                  : Colors.transparent,
              foregroundColor: selected ? Color(0xFF006D33) : Color(0xFF3C4A3D),
            ),
            child: Text(
              text,
              style: GoogleFonts.hankenGrotesk(
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          );
        }),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {},
          icon: Icon(Icons.arrow_back, color: Color(0xFF006D33)),
        ),
        title: Text(
          'Confirm Transfer',
          style: GoogleFonts.hankenGrotesk(
            color: Color(0xFF1A1C1C),
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Center(
            child: Padding(
              padding: EdgeInsetsGeometry.only(left: 20, right: 20, top: 48),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,

                children: [

                  Container(
                    width: 350,
                    padding: EdgeInsets.symmetric(vertical: 24, horizontal: 64),
                    child: Column(
                      children: [
                        Text(
                          'AMOUNT TO TRANSFER',
                          style: GoogleFonts.hankenGrotesk(
                            color: Color(0xFF3C4A3D),
                            fontSize: 12,
                          ),
                        ),
                        Text(
                          r'$250.00',
                          style: GoogleFonts.hankenGrotesk(
                            color: Color(0xFF1A1C1C),
                            fontSize: 48,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: 348,
                    padding: EdgeInsets.only(bottom: 64),
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: 24, horizontal: 24),
                      decoration: BoxDecoration(
                        border: Border.all(color: Color(0xFFE2E2E2)),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Recipient',
                                    style: GoogleFonts.hankenGrotesk(
                                      color: Color(0xFF3C4A3D),
                                      fontSize: 12,
                                    ),
                                  ),
                                  Text(
                                    r'Sarah Jenkins (@sarahj)',
                                    style: GoogleFonts.hankenGrotesk(
                                      color: Color(0xFF006D33),
                                      fontWeight: FontWeight.bold,
                                      fontSize: 20,
                                    ),
                                  ),
                                ],
                              ),
                              ClipRRect(
                                borderRadius: BorderRadiusGeometry.circular(12),
                                child: Image.asset(
                                  'images/border.png',
                                  width: 40,
                                  height: 40,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 12),
                          Divider(height: 2, thickness: 2),
                          SizedBox(height: 12),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Transfer Fee',
                                style: GoogleFonts.hankenGrotesk(
                                  color: Color(0xFF3C4A3D),
                                  fontSize: 16,
                                ),
                              ),
                              Text(
                                r'$0.00 (Free)',
                                style: GoogleFonts.hankenGrotesk(
                                  color: Color(0xFF006D33),
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 12),
                          Divider(height: 2, thickness: 2),
                          SizedBox(height: 12),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Estimated Arrival',
                                style: GoogleFonts.hankenGrotesk(
                                  color: Color(0xFF3C4A3D),
                                  fontSize: 12,
                                ),
                              ),
                              Text(
                                'Instant',
                                style: GoogleFonts.hankenGrotesk(
                                  color: Color(0xFF1A1C1C),
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 12),
                          Divider(height: 2, thickness: 2),
                          SizedBox(height: 12),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Funding Source',
                                style: GoogleFonts.hankenGrotesk(
                                  color: Color(0xFF3C4A3D),
                                  fontSize: 12,
                                ),
                              ),
                              Row(
                                children: [
                                  Icon(
                                    Icons.account_balance,
                                    color: Color(0xFF1A1C1C),
                                  ),
                                  Text(
                                    'Bank Account (****6789)',
                                    style: GoogleFonts.hankenGrotesk(
                                      color: Color(0xFF1A1C1C),
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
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
                  //SizedBox(height: 64,),
                  Container(
                    width: 348,
                    padding: EdgeInsets.only(bottom: 62),
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: 24, horizontal: 24),
                      decoration: BoxDecoration(
                        border: Border.all(color: Color(0xFFE2E2E2)),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'SCHEDULE PAYMENT',
                                style: GoogleFonts.hankenGrotesk(
                                  color: Color(0xFF3C4A3D),
                                  fontSize: 12,
                                ),
                              ),
                              Icon(
                                Icons.event_repeat_outlined,
                                color: Color(0xFF006D33),
                              ),
                            ],
                          ),
                          SizedBox(height: 4),
                          decision(),

                          SizedBox(height: 20),
                          Divider(height: 2, thickness: 2),
                          SizedBox(height: 12),
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  'Date',
                                  style: GoogleFonts.hankenGrotesk(
                                    color: Color(0xFF3C4A3D),
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),

                              SizedBox(width: 12),

                              Expanded(
                                child: Text(
                                  'Frequency',
                                  style: GoogleFonts.hankenGrotesk(
                                    color: Color(0xFF1A1C1C),
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: 6),

                          Row(
                            children: [
                              Expanded(
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 8,
                                  ),
                                  decoration: BoxDecoration(

                                    color: Color(0xFFF3F3F4),
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Flexible(
                                        child: Text(
                                          'Nov 15, 2024',
                                          style: GoogleFonts.hankenGrotesk(
                                            color: Color(0xFF1A1C1C),
                                            fontSize: 12,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: 8),
                                      Icon(
                                        Icons.calendar_month_outlined,
                                        color: Color(0xFF006D33),
                                      ),
                                    ],
                                  ),
                                ),
                              ),

                              SizedBox(width: 12),

                              Expanded(
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 8,
                                  ),
                                  decoration: BoxDecoration(

                                    color: Color(0xFFF3F3F4),
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Flexible(
                                        child: Text(
                                          'One-time',
                                          style: GoogleFonts.hankenGrotesk(
                                            color: Color(0xFF1A1C1C),
                                            fontSize: 12,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: 8),
                                      Icon(
                                        Icons.keyboard_arrow_down,
                                        color: Color(0xFF1A1C1C),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 12),
                         scheduledecision()
                        ],
                      ),
                    ),
                  ),
                  Container(
                    width: 348,
                    //padding: const EdgeInsets.only(top: 20),
                    child: Column(
                      children: [
                        ElevatedButton.icon(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => SucessfulTransfer(),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            fixedSize: const Size(348, 60),
                            backgroundColor: const Color(0xFFFAE500),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          iconAlignment: IconAlignment.end,
                          icon: const Icon(
                            Icons.check_circle_outline,
                            size: 20,
                            color: Color(0xFF1A1C1C),
                          ),
                          label: Text(
                            'Confirm Transfer',
                            style: GoogleFonts.hankenGrotesk(
                              fontSize: 20,
                              color: const Color(0xFF1F1C00),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 12),

                  ElevatedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Cashpaytransferdashboard(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      fixedSize: const Size(348, 60),
                      backgroundColor: const Color(0xFFFFFFFF),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    iconAlignment: IconAlignment.end,

                    icon: const Icon(
                      Icons.close_outlined,
                      color: Color(0xFF1A1C1C),
                      size: 20,
                    ),
                    label: Text(
                      'Cancel',
                      style: GoogleFonts.hankenGrotesk(
                        fontSize: 20,
                        color: const Color(0xFF1F1C00),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
