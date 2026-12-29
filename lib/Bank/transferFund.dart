import 'package:cashconnect_fanancial_suite/Bank/bankPaymentMethod.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Transferfund extends StatefulWidget {
  const Transferfund({super.key});

  @override
  State<Transferfund> createState() => _TransferfundState();
}

class _TransferfundState extends State<Transferfund> {
  List<String> keypadkeys = [
    '1',
    '2',
    '3',
    '4',
    '5',
    '6',
    '7',
    '8',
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
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        mainAxisExtent: 60,
      ),
      itemBuilder: (context, index) {
        final key = keypadkeys[index];
        return TextButton(
          onPressed: () {
            debugPrint('key is press : $key');
          },
          style: TextButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            backgroundColor: Color(0xFFFFFFFF),
          ),
          child: Text(
            key,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1A1C1C),
            ),
          ),
        );
      },
    );
  }

  List<String> amount = ['+\$50', '+\$100', '+\$250', '+\$500'];
  Widget subamount() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(amount.length, (index) {
        return Padding(
          padding: EdgeInsets.only(right: index == amount.length - 1 ? 0 : 10),
          child: TextButton(
            onPressed: () {},
            style: TextButton.styleFrom(
              backgroundColor: const Color(0xFFF3F3F4),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Text(
              amount[index],
              style: GoogleFonts.hankenGrotesk(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF1A1C1C),
              ),
            ),
          ),
        );
      }),
    );
  }

  Widget Transferoption({
    required String titleDescription,
    required String amount,
    required IconData bankicon,
    required String bankname,
    required String accountNumber,
    bool Selected = true,
  }) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.symmetric(vertical: 12, horizontal: 12),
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
                    titleDescription,
                    style: GoogleFonts.hankenGrotesk(
                      color: Selected ? Color(0xFF006D33) : Color(0xFF5E5E5E),
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: 'Avail: ',
                          style: GoogleFonts.jetBrainsMono(
                            color: Color(0xFF5E5E5E),
                            fontSize: 12,
                          ),
                        ),
                        TextSpan(
                          text: amount,
                          style: GoogleFonts.jetBrainsMono(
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
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Color(0xFFEEEEEE),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Center(
                    child: Icon(bankicon, color: Color(0xFF006D33), size: 22),
                  ),
                ),
                title: Text(
                  bankname,
                  style: GoogleFonts.hankenGrotesk(
                    color: Color(0xFF1A1C1C),
                    fontWeight: FontWeight.w700,
                    fontSize: 20,
                  ),
                  maxLines: 1,
                ),
                subtitle: Text(
                  accountNumber,
                  style: GoogleFonts.jetBrainsMono(
                    color: Color(0xFF5E5E5E),
                    fontSize: 12,
                  ),
                ),
                trailing: Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    color: Color(0xFFF3F3F4),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: IconButton(
                      onPressed: () {
                        showModalBottomSheet(
                          clipBehavior: Clip.antiAlias,
                          backgroundColor: Color(0xFFFFFFFF),
                          isScrollControlled: true,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.vertical(
                              top: Radius.circular(12)
                            )
                          ),
                          context: context,
                          builder: (context) => const FractionallySizedBox(
                            heightFactor: 0.8,
                           child :Bankpaymentmethod(),
                          ),
                        );
                      },
                      icon: Center(
                        child: Icon(
                          Icons.keyboard_arrow_down,
                          color: Color(0xFF3C4A3D),
                          size: 15,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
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
          icon: Icon(Icons.arrow_back),
          color: Color(0xFF1A1C1C),
        ),
        centerTitle: false,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Transfer Funds',
              style: GoogleFonts.hankenGrotesk(
                color: Color(0xFF1A1C1C),
                fontSize: 20,
                fontWeight: FontWeight.w700,
              ),
            ),
            Row(
              children: [
                Icon(
                  Icons.verified_user_outlined,
                  size: 15,
                  color: Color(0xFF006D33),
                ),
                Text(
                  '256-BIT ENCRYPTED',
                  style: GoogleFonts.hankenGrotesk(
                    color: Color(0xFF006D33),
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ],
        ),
        actionsPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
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
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Transfer Funds',
                style: GoogleFonts.hankenGrotesk(
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1A1C1C),
                  fontSize: 24,
                ),
              ),
              Text(
                'Instant & Zero Fees across accounts',
                style: GoogleFonts.hankenGrotesk(
                  color: Color(0xFF5E5E5E),
                  fontSize: 16,
                ),
              ),
              SizedBox(height: 16),
              Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(vertical: 12, horizontal: 12),

                    decoration: BoxDecoration(
                      color: Color(0xFFF3F3F4),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      children: [
                        Transferoption(
                          titleDescription: 'FROM ACCOUNT',
                          amount: '\$4,250.00',
                          bankicon: Icons.account_balance_wallet,
                          bankname: 'Main Checking',
                          accountNumber: '•••• 4921',
                        ),
                        SizedBox(height: 8),
                        Transferoption(
                          titleDescription: 'TO DESTINATION',
                          amount: '\$4,250.00',
                          bankicon: Icons.savings,
                          bankname: 'CashPay Savings Vault',
                          accountNumber: '•••• 8832',
                          Selected: false,
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: Color(0xFF2F3131),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(Icons.swap_vert, color: Color(0xFFF0F1F1)),
                  ),
                ],
              ),
              Center(
                child: IntrinsicWidth(
                  child: TextField(
                    textAlign: TextAlign.center,
                    textAlignVertical: TextAlignVertical.center,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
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
                        minWidth: 36,
                        minHeight: 48,
                      ),

                      prefixIcon: const Icon(
                        Icons.attach_money,
                        color: Color(0xFF5E5E5E),
                        size: 34,
                      ),

                      suffixIconConstraints: const BoxConstraints(
                        minWidth: 0,
                        minHeight: 0,
                      ),

                      suffixIcon: SizedBox(
                        height: 56,
                        child: Align(
                          alignment: Alignment.bottomCenter,
                          widthFactor: 1,
                          child: Padding(
                            padding: const EdgeInsets.only(left: 4, bottom: 6),
                            child: Text(
                              'USD',
                              style: GoogleFonts.jetBrainsMono(
                                color: const Color(0xFF5E5E5E),
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),

                      hintText: '00',
                      hintStyle: GoogleFonts.hankenGrotesk(
                        color: const Color(0xFF1A1C1C),
                        fontWeight: FontWeight.bold,
                        fontSize: 48,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 4),
              Center(
                child: Container(
                  width: 300,
                  padding: EdgeInsets.symmetric(vertical: 4, horizontal: 12),
                  decoration: BoxDecoration(
                    color: Color(0xFFF3F3F4),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.bolt_outlined, color: Color(0xFF006D33)),
                      Text(
                        'Zero Platform Fee • Instant Settlement',
                        style: GoogleFonts.hankenGrotesk(
                          color: Color(0xFF1A1C1C),
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 6),
              Center(child: subamount()),
              SizedBox(height: 6),
              keypad(),
              ElevatedButton.icon(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(12),
                  ),
                  fixedSize: Size(348, 76),
                  backgroundColor: Color(0xFFFAE500),
                ),
                icon: Icon(Icons.arrow_forward, color: Color(0xFF1F1C00)),
                iconAlignment: IconAlignment.end,
                label: Text(
                  'Confirm Transfer',
                  style: GoogleFonts.hankenGrotesk(
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1F1C00),
                    fontSize: 20,
                  ),
                ),
              ),
              SizedBox(height: 8),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.lock_outline, color: Color(0xFF006D33)),
                  Text(
                    textAlign: TextAlign.center,
                    'Bank-Grade 256-bit Encryption • FDIC-Insured Partner \nBank',
                    style: GoogleFonts.hankenGrotesk(
                      color: Color(0xFF5E5E5E),
                      fontSize: 12,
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
