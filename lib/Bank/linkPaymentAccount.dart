import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Linkpaymentaccount extends StatefulWidget {
  const Linkpaymentaccount({super.key});

  @override
  State<Linkpaymentaccount> createState() => _LinkpaymentaccountState();
}

class _LinkpaymentaccountState extends State<Linkpaymentaccount> {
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
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 250,
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: Color(0xFF63FF94).withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(112),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.verified_user,
                      color: Color(0xFF005225),
                      size: 14,
                    ),
                    SizedBox(width: 5),
                    Text(
                      'FDIC-Insured Partner • 256-Bit SSL',
                      style: GoogleFonts.hankenGrotesk(
                        color: Color(0xFF005225),
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                'Add New Account',
                style: GoogleFonts.hankenGrotesk(
                  color: Color(0xFF1A1C1C),
                  fontWeight: FontWeight.bold,
                  fontSize: 24,
                ),
              ),
              Text(
                'Choose how you would like to connect your funding source to CashPay.',
                style: GoogleFonts.hankenGrotesk(
                  color: Color(0xFF3C4A3D),
                  fontSize: 16,
                ),
              ),
              SizedBox(height: 24),
              Container(
                height: 286,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Stack(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: Color(0xFF006D33),
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    Align(
                      alignment: Alignment.centerRight,
                      child: Container(
                        width: 350,
                        decoration: BoxDecoration(
                          color: Color(0xFFFFFFFF),
                          borderRadius: BorderRadius.only(
                            bottomRight: Radius.circular(12),
                            topRight: Radius.circular(12),
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsetsGeometry.symmetric(
                        horizontal: 24,
                        vertical: 24,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Bank icon
                              Container(
                                width: 48,
                                height: 48,
                                decoration: BoxDecoration(
                                  color: const Color(
                                    0xFF006D33,
                                  ).withValues(alpha: 0.3),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Icon(
                                  Icons.account_balance,
                                  color: Color(0xFF006D33),
                                ),
                              ),

                              const SizedBox(width: 12),

                              // First Expanded
                              Expanded(
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    // Second Expanded
                                    Expanded(
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Link Bank Account',
                                            style: GoogleFonts.hankenGrotesk(
                                              fontSize: 20,
                                              fontWeight: FontWeight.w700,
                                              color: const Color(0xFF1A1C1C),
                                            ),
                                          ),

                                          const SizedBox(height: 4),

                                          // Recommended badge
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 8,
                                              vertical: 2,
                                            ),
                                            decoration: BoxDecoration(
                                              color: const Color(0xFF63FF94),
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                            ),
                                            child: Text(
                                              'Instant • Recommended',
                                              style: GoogleFonts.hankenGrotesk(
                                                color: const Color(0xFF00210B),
                                                fontSize: 12,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),

                                          const SizedBox(height: 8),

                                          // Description
                                          Text(
                                            'Connect your bank instantly with Plaid API. '
                                            'Zero transaction delays, verified ACH, and '
                                            'automatic real-time balance tracking.',
                                            style: GoogleFonts.hankenGrotesk(
                                              color: const Color(0xFF3C4A3D),
                                              fontSize: 16,
                                            ),
                                          ),

                                          const SizedBox(height: 12),

                                          // Horizontal bank names
                                          SingleChildScrollView(
                                            scrollDirection: Axis.horizontal,
                                            child: Row(
                                              children: [
                                                for (final bank in [
                                                  'Chase',
                                                  'BofA',
                                                  'Wells Fargo',
                                                ])
                                                  Padding(
                                                    padding:
                                                        const EdgeInsets.only(
                                                          right: 5,
                                                        ),
                                                    child: Container(
                                                      padding:
                                                          const EdgeInsets.symmetric(
                                                            horizontal: 8,
                                                            vertical: 4,
                                                          ),
                                                      decoration: BoxDecoration(
                                                        color: const Color(
                                                          0xFFEEEEEE,
                                                        ),
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              2,
                                                            ),
                                                      ),
                                                      child: Text(
                                                        bank,
                                                        style:
                                                            GoogleFonts.jetBrainsMono(
                                                              color:
                                                                  const Color(
                                                                    0xFF3C4A3D,
                                                                  ),
                                                              fontSize: 14,
                                                            ),
                                                      ),
                                                    ),
                                                  ),
                                              ],
                                            ),
                                          ),

                                          const SizedBox(height: 4),

                                          Text(
                                            '+12,000 more',
                                            style: GoogleFonts.hankenGrotesk(
                                              color: const Color(0xFF3C4A3D),
                                              fontSize: 12,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),

                                    const SizedBox(width: 12),

                                    // Green check icon
                                    Container(
                                      width: 24,
                                      height: 24,
                                      decoration: const BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: Color(0xFF006D33),
                                      ),
                                      child: const Icon(
                                        Icons.check,
                                        color: Colors.white,
                                        size: 16,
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
                  ],
                ),
              ),
              SizedBox(height: 12),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 24),
                decoration: BoxDecoration(
                  color: Color(0xFFF3F3F4),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Bank icon
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            color: const Color(0xFFE2E2E2).withValues(alpha: 0.3),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(
                            Icons.credit_card,
                            color: Color(0xFF1A1C1C),
                          ),
                        ),

                        const SizedBox(width: 12),

                        // Middle content
                        Expanded(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Enter Card Details',
                                style: GoogleFonts.hankenGrotesk(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w700,
                                  color: const Color(0xFF1A1C1C),
                                ),
                              ),

                              const SizedBox(height: 4),

                              // Recommended badge
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFEEEEEE),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  'Debit or Credit',
                                  style: GoogleFonts.hankenGrotesk(
                                    color: const Color(0xFF00210B),
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),

                              const SizedBox(height: 8),

                              // Description
                              Text(
                                'Manually add Visa, Mastercard'
                                  'or your metallic CashPay World'
                              'Elite card. Fast setup for micro '
                              'transfers.',
                                style: GoogleFonts.hankenGrotesk(
                                  color: const Color(0xFF3C4A3D),
                                  fontSize: 16,
                                ),
                              ),
                              SizedBox(height: 12,),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                Container(

                                  child: Row(
                                    children: [
                                      Icon(
                                        Icons.bolt_outlined,
                                        color: Color(0xFF005225),
                                        size: 14,
                                      ),
                                      SizedBox(width: 5),
                                      Text(
                                        'Zero processing\nfees',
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

                                  child: Row(
                                    children: [
                                      Icon(
                                        Icons.timer_outlined,
                                        color: Color(0xFF005225),
                                        size: 14,
                                      ),
                                      SizedBox(width: 5),
                                      Text(
                                        'Instant\ncheck',
                                        style: GoogleFonts.hankenGrotesk(
                                          color: Color(0xFF3C4A3D),
                                          fontSize: 12,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],)
                            ],

                          ),
                        ),

                        const SizedBox(width: 12),

                        // Green check icon
                        Container(
                          width: 24,
                          height: 24,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Color(0xFF006D33),
                          ),
                          child: const Icon(
                            Icons.check,
                            color: Colors.white,
                            size: 16,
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
      ),
    );
  }
}
