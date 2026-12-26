import 'package:cashconnect_fanancial_suite/saiving%20vault/processingDeposit.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DepositFund extends StatefulWidget {
  const DepositFund({super.key});

  @override
  State<DepositFund> createState() => _DepositFundState();
}

class _DepositFundState extends State<DepositFund> {
  int selecteInt = 0;

  Widget Account({
    required IconData leadingicon,
    required String bankaccount,
    required String amount,
    required IconData trailingicon,
    Color? color,
    required String bankaccountNumber,
    required int index,
    required StateSetter modalSetState,
  }) {
    final bool selected = selecteInt == index;

    return GestureDetector(
      onTap: () {
        modalSetState(() {
          selecteInt = index;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(
          vertical: 16,
          horizontal: 16,
        ),
        decoration: BoxDecoration(
          color: selected
              ? const Color(0xFFFFFFFF).withValues(alpha: 0.10)
              : const Color(0xFFE2E2E2),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: selected
                ? const Color(0xFF00D66B)
                : Colors.transparent,
            width: 1.5,
          ),
        ),
        child: ListTile(
          contentPadding: EdgeInsets.zero,

          leading: Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: selected
                  ? const Color(0xFF006D33).withValues(alpha: 0.20)
                  :  const Color(0xFFE8E8E8),
            ),
            child: Icon(
              leadingicon,
              color: selected ? Color(0xFF006D33) :Color(0xFF3C4A3D),
            ),
          ),

          title: Text(
            bankaccount,
            style: GoogleFonts.hankenGrotesk(
              color: const Color(0xFF1A1C1C),
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),

          subtitle: Text(
            bankaccountNumber,
            style: GoogleFonts.jetBrainsMono(
              color: const Color(0xFF5E5E5E),
              fontSize: 14,
            ),
          ),

          trailing: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                amount,
                style: GoogleFonts.hankenGrotesk(
                  color: const Color(0xFF1A1C1C),
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),

              Icon(
                selected
                    ? trailingicon
                    : Icons.radio_button_unchecked,
                color: selected
                    ? const Color(0xFF00D66B)
                    : const Color(0xFF9CA3AF),
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFFFFFF),
      appBar: AppBar(
        backgroundColor: Color(0xFFFFFFFF),
        leading: IconButton(onPressed: () {
          Navigator.pop(context);
        }, icon: Icon(Icons.arrow_back)),
        centerTitle: false,
        title: Text(
          'Deposit Funds',
          style: GoogleFonts.hankenGrotesk(
            color: Color(0xFF1A1C1C),
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 95),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      IntrinsicWidth(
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
                              color: Color(0xFF1A1C1C),
                              size: 40,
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

                      const SizedBox(height: 24),

                      Container(
                        padding: const EdgeInsets.symmetric(
                          vertical: 16,
                          horizontal: 12,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF3F3F4),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Available Balance: ',
                              style: GoogleFonts.hankenGrotesk(
                                color: const Color(0xFF5E5E5E),
                                fontSize: 16,
                              ),
                            ),
                            Text(
                              r'$4,250.00',
                              style: GoogleFonts.jetBrainsMono(
                                color: const Color(0xFF1A1C1C),
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              keypad(),
              ElevatedButton(
                onPressed: () {
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    backgroundColor: Colors.white,
                    clipBehavior: Clip.antiAlias,
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(24),
                        topRight: Radius.circular(24),
                      ),
                    ),
                    builder: (context) {
                      return StatefulBuilder(
                        builder: (context, modalSetState) {
                          return SafeArea(
                            top: false,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 16,
                              ),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          'Select Funding Source',
                                          style: GoogleFonts.hankenGrotesk(
                                            color: const Color(0xFF1A1C1C),
                                            fontSize: 20,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ),

                                      IconButton(
                                        onPressed: () {
                                          Navigator.pop(context);
                                        },
                                        icon: const Icon(Icons.close),
                                        color: const Color(0xFF1A1C1C),
                                      ),
                                    ],
                                  ),

                                  const SizedBox(height: 24),

                                  Text(
                                    'Choose an account to fund this transaction.',
                                    style: GoogleFonts.hankenGrotesk(
                                      color: const Color(0xFF5E5E5E),
                                      fontSize: 16,
                                    ),
                                  ),

                                  const SizedBox(height: 24),

                                  Account(
                                    index: 0,
                                    modalSetState: modalSetState,
                                    leadingicon: Icons.account_balance_outlined,
                                    bankaccount: 'Main Checking',
                                    bankaccountNumber: '**** 4921',
                                    amount: r'$4,250.00',
                                    trailingicon: Icons.check_circle,
                                    color: const Color(0xFF006D33),
                                  ),
                                  SizedBox(height: 12,),
                                  Account(
                                    index: 1,
                                    modalSetState: modalSetState,
                                    leadingicon: Icons.savings,
                                    bankaccount: 'Savings Account',
                                    bankaccountNumber: '**** 4921',
                                    amount: r'$4,250.00',
                                    trailingicon: Icons.check_circle,
                                    color: const Color(0xFF006D33),
                                  ),
                                  SizedBox(height: 12,),
                                  Account(
                                    index: 2,
                                    modalSetState: modalSetState,
                                    leadingicon: Icons.storefront,
                                    bankaccount: 'Business Account',
                                    bankaccountNumber: '**** 4921',
                                    amount: r'$4,250.00',
                                    trailingicon: Icons.check_circle,
                                    color: const Color(0xFF006D33),
                                  ),
                                  SizedBox(height: 12,),
                                  GestureDetector(
                                    onTap: () {},
                                    child: DottedBorder(
                                      options: RoundedRectDottedBorderOptions(
                                        radius: Radius.circular(16),
                                        dashPattern: [6, 4],
                                        color: Colors.grey,
                                        strokeWidth: 1,
                                      ),
                                      child: Padding(
                                        padding: EdgeInsets.all(16),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.center,

                                          children: [
                                            Icon(Icons.add_circle),
                                            SizedBox(width: 8),
                                            Text('Link New Account'),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 24,),
                                  ElevatedButton.icon(
                                    onPressed: () {
                                      Navigator.push(context, MaterialPageRoute(builder: (context)=> const Processingdeposit()));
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
                                      'Continue to Review',
                                      style: GoogleFonts.hankenGrotesk(
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFF1F1C00),
                                        fontSize: 20,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      );
                    },
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFFFAE500),
                  fixedSize: Size(350, 56),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(
                  "Confirm Deposit",
                  style: GoogleFonts.hankenGrotesk(
                    fontSize: 16,
                    color: Color(0xFF1F1C00),
                    fontWeight: FontWeight.bold,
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
