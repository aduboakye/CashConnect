import 'package:cashconnect_fanancial_suite/Bank/addNewCard.dart';
import 'package:cashconnect_fanancial_suite/Bank/linkPaymentAccount.dart';
import 'package:cashconnect_fanancial_suite/Bank/transferFund.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Bankpaymentmethod extends StatefulWidget {
  const Bankpaymentmethod({super.key});

  @override
  State<Bankpaymentmethod> createState() => _BankpaymentmethodState();
}

class _BankpaymentmethodState extends State<Bankpaymentmethod> {
  int selecteInt = 0;

  Widget Account({
    required IconData leadingicon,
    required String bankaccount,
    required String bankname,
    required String amount,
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
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: selected
              ? const Color(0xFF00D66B).withValues(alpha: 0.10)
              : const Color(0xFFFFFFFF),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: selected ? const Color(0xFF00D66B) : Colors.transparent,
            width: 1.5,
          ),
        ),
        child: ListTile(
          contentPadding: EdgeInsets.zero,
          horizontalTitleGap: 10,

          leading: Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: selected
                  ? const Color(0xFF006D33).withValues(alpha: 0.20)
                  : color ?? const Color(0xFFE8E8E8),
            ),
            child: Icon(
              leadingicon,
              color: selected
                  ? const Color(0xFF006D33)
                  : const Color(0xFF3C4A3D),
            ),
          ),

          title: Row(
            children: [
              Flexible(
                child: Text(
                  bankname,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.hankenGrotesk(
                    color: const Color(0xFF1A1C1C),
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),

              const SizedBox(width: 4),

              Text(
                bankaccountNumber,
                style: GoogleFonts.jetBrainsMono(
                  color: const Color(0xFF3C4A3D),
                  fontSize: 14,
                ),
              ),
            ],
          ),

          subtitle: Row(
            children: [
              Flexible(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 4,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: selected
                        ? const Color(0xFF63FF94)
                        : const Color(0xFFEEEEEE),
                    borderRadius: BorderRadius.circular(2),
                  ),
                  child: Text(
                    bankaccount,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.jetBrainsMono(
                      fontSize: 12,
                      color: selected
                          ? const Color(0xFF006D33)
                          : const Color(0xFF3C4A3D),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 6),

              Text(
                amount,
                style: GoogleFonts.jetBrainsMono(
                  color: const Color(0xFF5E5E5E),
                  fontSize: 14,
                ),
              ),
            ],
          ),

          trailing: Icon(
            selected
                ? Icons.radio_button_checked
                : Icons.radio_button_unchecked,
            color: selected ? const Color(0xFF00D66B) : const Color(0xFF9CA3AF),
            size: 22,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: () {
          Navigator.pop(context);
        }, icon: Icon(Icons.close)),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Payment Methods',
              style: GoogleFonts.hankenGrotesk(
                color: Color(0xFF1A1C1C),
                fontWeight: FontWeight.w700,
                fontSize: 20,
              ),
            ),
            Row(
              children: [
                Icon(Icons.lock_outline, color: Color(0xFF006D33), size: 13),
                SizedBox(width: 4),
                Text(
                  '256-BIT ENCRYPTED',
                  style: GoogleFonts.hankenGrotesk(
                    color: Color(0xFF3C4A3D),
                    fontWeight: FontWeight.w700,
                    fontSize: 12,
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
            children: [
              Text(
                'Choose a primary funding source or destination for your transactions.',
                style: GoogleFonts.hankenGrotesk(
                  color: Color(0xFF3C4A3D),
                  fontSize: 16,
                ),
              ),
              SizedBox(height: 4),
              SearchBar(
                backgroundColor: WidgetStatePropertyAll(Color(0xFFF3F3F4)),
                hintText: 'Search linked accounts...',
                hintStyle: WidgetStatePropertyAll(
                  TextStyle(color: Color(0xFF6C7B6C), fontSize: 16),
                ),
                elevation: WidgetStatePropertyAll(1),
                shape: WidgetStatePropertyAll(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(8),
                  ),
                ),
                leading: Icon(
                  Icons.search_rounded,
                  color: Color(0xFF6C7B6C),
                  size: 20,
                ),
              ),
              SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    child: Row(
                      children: [
                        Icon(
                          Icons.account_balance,
                          size: 16,
                          color: Color(0xFF006D33),
                        ),
                        SizedBox(width: 4),
                        Text(
                          'BANK ACCOUNTS (3)',
                          style: GoogleFonts.hankenGrotesk(
                            color: Color(0xFF3C4A3D),
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                    decoration: BoxDecoration(
                      color: Color(0xFF63FF94),
                      borderRadius: BorderRadius.circular(2),
                    ),
                    child: Text(
                      'Verified ACH',
                      style: GoogleFonts.jetBrainsMono(
                        fontSize: 14,
                        color: Color(0xFF006D33),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12),
              Account(
                leadingicon: Icons.account_balance,
                bankaccount: 'Primary',
                bankname: 'Chase Premier',
                amount: r'$4,250.00',
                bankaccountNumber: '• 4921',
                index: 0,
                modalSetState: setState,
              ),
              SizedBox(height: 12),

              Account(
                leadingicon: Icons.storefront_outlined,
                bankaccount: 'Business Wire',
                bankname: 'SVB Commercial',
                amount: r'$4,250.00',
                bankaccountNumber: '• 4921',
                index: 1,
                modalSetState: setState,
              ),
              SizedBox(height: 12),
              Account(
                leadingicon: Icons.savings,
                bankaccount: 'Instant Sync',
                bankname: 'BofA Advantager',
                amount: r'$12,450.00',
                bankaccountNumber: '• 4921',
                index: 2,
                modalSetState: setState,
              ),
              SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    child: Row(
                      children: [
                        Icon(
                          Icons.credit_card_outlined,
                          size: 16,
                          color: Color(0xFF006D33),
                        ),
                        SizedBox(width: 4),
                        Text(
                          'CARDS (2)',
                          style: GoogleFonts.hankenGrotesk(
                            color: Color(0xFF3C4A3D),
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    'Tap to swap',
                    style: GoogleFonts.jetBrainsMono(
                      fontSize: 14,
                      color: Color(0xFF3C4A3D),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12),
              Account(
                leadingicon: Icons.account_balance,
                bankaccount: 'Zero FX Fee',
                bankname: 'Apple Card',
                amount: r'$850.20 Avail',
                bankaccountNumber: '• 4921',
                index: 3,
                modalSetState: setState,
              ),
              SizedBox(height: 12),
              Account(
                leadingicon: Icons.account_balance,
                bankaccount: '3% Cashback',
                bankname: 'CashPay Elite Metal',
                amount: r'$18.5k Limit',
                bankaccountNumber: '• 7304',
                index: 4,
                modalSetState: setState,
              ),
              SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    child: Row(
                      children: [
                        Icon(
                          Icons.account_balance_wallet,
                          size: 16,
                          color: Color(0xFF006D33),
                        ),
                        SizedBox(width: 4),
                        Text(
                          'DIGITAL WALLETS (2)',
                          style: GoogleFonts.hankenGrotesk(
                            color: Color(0xFF3C4A3D),
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    'Instant',
                    style: GoogleFonts.jetBrainsMono(
                      fontSize: 14,
                      color: Color(0xFF3C4A3D),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12),
              Account(
                leadingicon: Icons.payments_rounded,
                bankaccount: 'Instant No-Fee',
                bankname: 'CashPay Direct',
                amount: r'$850.00',
                bankaccountNumber: '@elena_r',
                index: 5,
                modalSetState: setState,
              ),
              SizedBox(height: 12),

              Account(
                leadingicon: Icons.storefront_outlined,
                bankaccount: 'Linked OAuth',
                bankname: 'PayPal Balance',
                amount: r'$4,250.00',
                bankaccountNumber: 'e***z@gmail',
                index: 6,
                modalSetState: setState,
              ),
              SizedBox(height: 12),
              Container(
                padding: EdgeInsets.symmetric(vertical: 24, horizontal: 24),
                decoration: BoxDecoration(color: Color(0xFFF3F3F4)),
                child: Column(
                  children: [
                    IconButton(
                      onPressed: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context)=> const Linkpaymentaccount()));
                      },
                      style: IconButton.styleFrom(
                        fixedSize: Size(48, 52),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        foregroundColor: Color(0xFF006D33),
                        backgroundColor: Color(0xFFEEEEEE),
                      ),

                      icon: Icon(Icons.add),
                    ),
                    Text(
                      'Link New Bank, Card or Wallet',
                      style: GoogleFonts.hankenGrotesk(
                        color: Color(0xFF1A1C1C),
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      'Plaid Instant Auth • 256-bit Tokenization',
                      style: GoogleFonts.hankenGrotesk(
                        color: Color(0xFF3C4A3D),
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const Transferfund(),
                    ),
                        (route) => route.isFirst,
                  );

                },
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
                  'Continue Payment',
                  style: GoogleFonts.hankenGrotesk(
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1F1C00),
                    fontSize: 20,
                  ),
                ),
              ),
              SizedBox(height: 12),
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> const Addnewcard()));

                },
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(12),
                  ),
                  fixedSize: Size(348, 76),
                  backgroundColor: Color(0xFFEEEEEE),
                ),
                icon: Icon(Icons.add_circle_outline, color: Color(0xFF006D33)),
                label: Text(
                  'Link New Method',
                  style: GoogleFonts.hankenGrotesk(
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1F1C00),
                    fontSize: 20,
                  ),
                ),
              ),
              SizedBox(height: 12,),
              Row(
                children: [
                  Icon(Icons.verified_user_outlined, color: Color(0xFF006D33),size: 15,),
                  Expanded(
                    child: Text(
                      textAlign: TextAlign.center,
                      'FDIC-Insured Partner Banks • 256-Bit Bank-Grade Encryption',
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
