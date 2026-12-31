import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Linkroutingnumber extends StatefulWidget {
  const Linkroutingnumber({super.key});

  @override
  State<Linkroutingnumber> createState() => _LinkroutingnumberState();
}

class _LinkroutingnumberState extends State<Linkroutingnumber> {
  bool obscurePassword = true;

  Widget fieldLabel(String title) {
    return Text(
      title,
      style: GoogleFonts.hankenGrotesk(
        color: const Color(0xFF1A1C1C),
        fontSize: 12,
        fontWeight: FontWeight.w700,
      ),
    );
  }

  // Reusable input field
  Widget inputField({
    required String hintText,
    Widget? suffixIcon,
    bool obscureText = false,
    TextInputType? keyboardType,
  }) {
    return TextField(
      obscureText: obscureText,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        hintText: hintText,
        fillColor: const Color(0xFFF8FAFC),
        filled: true,
        suffixIcon: suffixIcon,
        hintStyle: GoogleFonts.hankenGrotesk(
          color: const Color(0xFF5E5E5E).withValues(alpha: 0.2),
          fontSize: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.red),
        ),
      ),
    );
  }

  List<String> LinkOptions = ['Checking', 'Savings'];

  int selectedInt = 0;

  Widget LinkPayment() {
    return Row(
      children: List.generate(LinkOptions.length, (index) {
        final bool isSelected = selectedInt == index;

        return Expanded(
          child: TextButton.icon(
            onPressed: () {
              setState(() {
                selectedInt = index;
              });
            },
            style: TextButton.styleFrom(
              foregroundColor: isSelected
                  ? Color(0xFF1A1C1C)
                  : Color(0xFF3C4A3D),
              backgroundColor: isSelected
                  ? Color(0xFF00D66B)
                  : Colors.transparent,
              shape: RoundedRectangleBorder(),
              minimumSize: Size(0, 38),
            ),
            icon: isSelected
                ? Icon(
                    Icons.check_circle_outline,
                    color: Color(0xFF006D33),
                    size: 16,
                  )
                : null,
            label: Text(
              LinkOptions[index],
              style: GoogleFonts.hankenGrotesk(
                fontSize: 12,
                fontWeight: FontWeight.w700,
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
        leading: IconButton(onPressed: () {
          Navigator.pop(context);
        }, icon: Icon(Icons.arrow_back)),
        title: Text(
          'Link Bank Manually',
          style: GoogleFonts.hankenGrotesk(
            color: Color(0xFF1A1C1C),
            fontSize: 20,
            fontWeight: FontWeight.w900,
          ),
        ),
        actionsPadding: EdgeInsets.symmetric(horizontal: 20),
        actions: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: Color(0xFF00D66B).withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(Icons.verified_user, color: Color(0xFF006D33)),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsetsGeometry.symmetric(horizontal: 20,vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 174.02,
                padding: EdgeInsets.symmetric(vertical: 4, horizontal: 12),
                decoration: BoxDecoration(
                  color: Color(0xFF00D66B).withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Icon(Icons.lock, color: Color(0xFF006D33), size: 14),
                    Text(
                      '256-BIT ENCRYPTED',
                      style: GoogleFonts.jetBrainsMono(
                        color: Color(0xFF006D33),
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 6),
              Text(
                "Enter your bank's routing and account numbers to connect via micro-deposits.",
                style: GoogleFonts.hankenGrotesk(
                  color: Color(0xFF3C4A3D),
                  fontSize: 16,
                ),
              ),
              SizedBox(height: 24),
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
                  vertical: 24,
                  horizontal: 24,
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
                    fieldLabel('Bank / Institution Name'),

                    const SizedBox(height: 4),

                    inputField(hintText: 'e.g., First National Credit Union'),
                    SizedBox(height: 24),
                    fieldLabel('9-Digit ABA Routing Number'),

                    const SizedBox(height: 4),

                    inputField(
                      hintText: 'Account Number',
                      keyboardType: TextInputType.phone,
                    ),
                    SizedBox(height: 24),
                    fieldLabel('Enter account number'),

                    inputField(
                      hintText: 'Enter account number',
                      obscureText: obscurePassword,
                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            obscurePassword = !obscurePassword;
                          });
                        },
                        icon: Icon(
                          obscurePassword
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                        ),
                      ),
                    ),
                    SizedBox(height: 24),
                    fieldLabel('Enter account number'),

                    const SizedBox(height: 4),

                    inputField(
                      hintText: 'Re-enter account number',
                      keyboardType: TextInputType.phone,
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 24,
                ),
                decoration: BoxDecoration(
                  color: Color(0xFFEEEEEE),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: Color(0xFFFFFFFF),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Icon(
                        Icons.account_balance,
                        color: Color(0xFF006D33),
                      ),
                    ),

                    SizedBox(width: 8),

                    Expanded(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'How verification works',
                            style: GoogleFonts.hankenGrotesk(
                              color: Color(0xFF1A1C1C),
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          SizedBox(height: 4),

                          Text(
                            "We'll send two small deposits under \$1.00 "
                                "within 1–2 business days. Confirm the amounts "
                                "in CashPay to activate instant transfers.",
                            style: GoogleFonts.hankenGrotesk(
                              color: Color(0xFF3C4A3D),
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24,),
              ElevatedButton.icon(
                onPressed: () {

                },
                style: ElevatedButton.styleFrom(
                  fixedSize: Size(350, 56),
                  backgroundColor: Color(0xFFFAE500),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                icon: Icon(Icons.arrow_forward, color: Color(0xFF1F1C00)),
                iconAlignment: IconAlignment.end,
                label: FittedBox(
                  child: Text(
                    r'Verify & Link Account ',
                    style: GoogleFonts.hankenGrotesk(
                      color: Color(0xFF1F1C00),
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 1,
                  ),
                ),
              ),
              SizedBox(height: 12,),
          Center(
            child: Text(
              'Bank-grade 256-bit encryption • Zero fees • Cancel anytime',
              style: GoogleFonts.hankenGrotesk(
                fontSize: 12,
                color: Color(0xFFA3A3A3),
              ),
            ),
          )
            ],
          ),
        ),
      ),
    );
  }
}
