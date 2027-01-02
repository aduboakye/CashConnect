import 'package:cashconnect_fanancial_suite/Bank/linkRoutingNumber.dart';
import 'package:cashconnect_fanancial_suite/Pay/addCard.dart';
import 'package:cashconnect_fanancial_suite/cashpay%20Dashboard/cashpay_dashboard.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Linkbank extends StatefulWidget {
  const Linkbank({super.key});

  @override
  State<Linkbank> createState() => _LinkbankState();
}

class _LinkbankState extends State<Linkbank> {
  bool isEnabled = false;
  List<String> bankImages = [
    'images/Chase-Bank-Logo.png',
    'images/BAC-e7995069.png',
    'images/well fargo.png',
    'images/Citibank-Logo-PNG.png',
  ];
  List<String> bankNames = ['Chase', 'Bank of America', 'Wells Fargo', 'Citi'];
  Widget Banks() {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.zero,
      crossAxisSpacing: 8,
      mainAxisSpacing: 8,
      childAspectRatio: 1.5,

      children: List.generate(bankNames.length, (index) {
        return Container(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
          decoration: BoxDecoration(
            color: const Color(0xFFF3F3F4),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              Container(
                width: 36,
                height: 36,
                padding: const EdgeInsets.all(5),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Image.asset(bankImages[index], fit: BoxFit.contain),
              ),

              const SizedBox(width: 4),

              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        bankNames[index],
                        maxLines: 1,
                        style: GoogleFonts.hankenGrotesk(
                          color: const Color(0xFF1A1C1C),
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),

                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        'Instant',
                        maxLines: 1,
                        style: GoogleFonts.jetBrainsMono(
                          color: const Color(0xFF3C4A3D),
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  List<IconData> prefixIcon = [Icons.account_balance, Icons.credit_card];
  List<String> LinkOptions = ['Link Bank', 'Add Card'];
  int selectedInt = 0;
  Widget LinkPayment() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(LinkOptions.length, (index) {
        final bool isSelected = selectedInt == index;
        return TextButton.icon(
          onPressed: () {
            setState(() {
              selectedInt = index;
            });
            if (index == 1) {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const Addcard()),
              );
            }
          },
          style: TextButton.styleFrom(
            foregroundColor: isSelected ? Color(0xFF1A1C1C) : Color(0xFF3C4A3D),
            backgroundColor: isSelected
                ? Color(0xFFFFFFFF)
                : Colors.transparent,
            shape: RoundedRectangleBorder(),
            fixedSize: Size(165, 38),
          ),
          icon: Icon(
            prefixIcon[index],
            color: isSelected ? Color(0xFF006D33) : Color(0xFF3C4A3D),
          ),
          label: Text(
            LinkOptions[index],
            style: GoogleFonts.hankenGrotesk(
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
        title: Text(
          'Link Payment Method',
          style: GoogleFonts.hankenGrotesk(
            color: Color(0xFF1A1C1C),
            fontSize: 20,
            fontWeight: FontWeight.w800,
          ),
        ),
        actionsPadding: EdgeInsetsGeometry.symmetric(horizontal: 20),
        actions: [
          Container(
            padding: EdgeInsetsGeometry.symmetric(vertical: 4, horizontal: 10),
            decoration: BoxDecoration(
              color: Color(0xFF63FF94).withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Icon(Icons.lock_outline, color: Color(0xFF005225), size: 15),
                Text(
                  'TLS',
                  style: GoogleFonts.hankenGrotesk(
                    color: Color(0xFF005225),
                    fontWeight: FontWeight.w700,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsetsGeometry.only(left: 20, right: 20, top: 20),
          child: Column(
            children: [
              Container(
                padding: EdgeInsetsGeometry.symmetric(
                  horizontal: 4,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: Color(0xFFEEEEEE),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: LinkPayment(),
              ),
              SizedBox(height: 24),
              Container(
                padding: EdgeInsetsGeometry.symmetric(
                  horizontal: 24,
                  vertical: 24,
                ),

                decoration: BoxDecoration(
                  color: Color(0xFFFFFFFF),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: Color(0xFFBBCBB9).withValues(alpha: 0.2),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          child: Row(
                            children: [
                              Text(
                                'Connect Instantly',
                                style: GoogleFonts.hankenGrotesk(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF1A1C1C),
                                ),
                              ),
                              SizedBox(width: 4),
                              Container(
                                padding: EdgeInsetsGeometry.symmetric(
                                  horizontal: 8,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: Color(0xFF00D66B),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  'Fastest',
                                  style: GoogleFonts.hankenGrotesk(
                                    color: Color(0xFF005627),
                                    fontWeight: FontWeight.w700,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: Color(0xFFF3F3F4),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(Icons.bolt, color: Color(0xFF006D33)),
                        ),
                      ],
                    ),
                    Text(
                      'Verify securely in seconds via Plaid',
                      style: GoogleFonts.hankenGrotesk(
                        color: Color(0xFF3C4A3D),
                        fontSize: 16,
                      ),
                    ),
                    Banks(),
                    SizedBox(height: 12),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: Color(0xFF2F3131),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.verified_user_outlined,
                            color: Color(0xFF00D66B),
                            size: 18,
                          ),
                          SizedBox(width: 5),
                          Text(
                            'Connect Instantly via Plaid',
                            style: GoogleFonts.hankenGrotesk(
                              color: Color(0xFFF0F1F1),
                              fontWeight: FontWeight.w700,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 12),

              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFE3F3E8),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Material(
                  color: Colors.transparent,
                  child: ListTile(
                    onTap: () {},
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 14),
                    leading: const Icon(Icons.search, color: Color(0xFF006633)),
                    title: Text(
                      "Don't see your bank?",
                      style: GoogleFonts.hankenGrotesk(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF17151F),
                      ),
                    ),
                    subtitle: Text(
                      'Search thousands of banks',
                      style: GoogleFonts.hankenGrotesk(
                        fontSize: 13,
                        color: const Color(0xFF3D5447),
                      ),
                    ),
                    trailing: const Icon(
                      Icons.chevron_right,
                      color: Color(0xFF006633),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 12),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                decoration: BoxDecoration(
                  color: Color(0xFFFFFFFF),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: Color(0xFFBBCBB9).withValues(alpha: 0.2),
                  ),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: Color(0xFFF3F3F4),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(
                            Icons.edit_note,
                            color: Color(0xFF3C4A3D),
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Link Manually',
                              style: GoogleFonts.hankenGrotesk(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF1A1C1C),
                              ),
                            ),
                            Text(
                              'Routing & Account Number',
                              style: GoogleFonts.hankenGrotesk(
                                fontSize: 16,
                                color: Color(0xFF3C4A3D),
                              ),
                            ),
                          ],
                        ),
                        IconButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => Linkroutingnumber(),
                              ),
                            );
                          },
                          icon: Icon(
                            Icons.keyboard_arrow_down,
                            color: Color(0xFF3C4A3D),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                decoration: BoxDecoration(
                  color: Color(0xFFFFFFFF),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: Color(0xFFBBCBB9).withValues(alpha: 0.2),
                  ),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: Color(0xFF63FF94).withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(Icons.star, color: Color(0xFF3C4A3D)),
                        ),
                        SizedBox(width: 5),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Set as Primary Payment Method',
                                style: GoogleFonts.hankenGrotesk(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF1A1C1C),
                                ),
                              ),
                              Text(
                                'Used by default for instant transfers',
                                style: GoogleFonts.hankenGrotesk(
                                  fontSize: 16,
                                  color: Color(0xFF3C4A3D),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Switch(
                          value: isEnabled,
                          activeTrackColor: const Color(0xFF00D66B),
                          activeThumbColor: const Color(0xFFFFFFFF),
                          inactiveTrackColor: const Color(0xFFE2E8F0),
                          inactiveThumbColor: const Color(0xFFFFFFFF),
                          trackOutlineColor: const WidgetStatePropertyAll(
                            Colors.transparent,
                          ),
                          onChanged: (value) {
                            setState(() {
                              isEnabled = value;
                            });
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: () {
                  //TODDO Navigate to the homepage DashBoard
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => CashpayDashboard()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  fixedSize: Size(350, 56),
                  backgroundColor: Color(0xFF00D66B),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                icon: Icon(Icons.arrow_forward, color: Color(0xFF1F1C00)),
                iconAlignment: IconAlignment.end,
                label: FittedBox(
                  child: Text(
                    r'Save & Link Method ',
                    style: GoogleFonts.hankenGrotesk(
                      color: Color(0xFF006D33),
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 1,
                  ),
                ),
              ),
              SizedBox(height: 8),
              Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.security, color: Color(0xFF006D33), size: 18),
                    SizedBox(width: 5),
                    Text(
                      textAlign: TextAlign.center,
                      '256-Bit Bank-Grade Encryption',
                      style: GoogleFonts.hankenGrotesk(
                        color: Color(0xFF5E5E5E),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
