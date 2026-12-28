import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Taptopay extends StatefulWidget {
  const Taptopay({super.key});

  @override
  State<Taptopay> createState() => _TaptopayState();
}

class _TaptopayState extends State<Taptopay> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: () {}, icon: Icon(Icons.arrow_back)),
        centerTitle: false,
        title: Text(
          'Tap to Pay',
          style: GoogleFonts.hankenGrotesk(
            color: Color(0xFF1A1C1C),
            fontSize: 20,
            fontWeight: FontWeight.w900,
          ),
        ),
        actionsPadding: EdgeInsets.symmetric(horizontal: 20),
        actions: [
          Container(
            // width: 97.84,
            height: 24,
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: Color(0xFF00D66B).withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Icon(Icons.circle, color: Color(0xFF00D66B), size: 10),
                SizedBox(width: 3),
                Text(
                  'NFC Ready',
                  style: GoogleFonts.hankenGrotesk(
                    color: Color(0xFF005627),
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              Container(
                child: Column(
                  children: [
                    Center(
                      child: Container(
                        width: 96,
                        height: 96,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: const Color(
                            0xFF00D66B,
                          ).withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(16),
                        ),

                        child: Container(
                          width: 80,
                          height: 80,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: const Color(
                              0xFF00D66B,
                            ).withValues(alpha: 0.35),
                            borderRadius: BorderRadius.circular(12),
                          ),

                          child: Container(
                            width: 64,
                            height: 64,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: const Color(0xFF00D66B),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Icon(
                              Icons.contactless,
                              color: Color(0xFF006D33),
                              size: 40,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Text(
                      'Hold near reader to pay',
                      style: GoogleFonts.hankenGrotesk(
                        color: Color(0xFF1A1C1C),
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                    Container(
                      width: 200,
                      padding: EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Color(0xFFFFFFFF),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.verified_user,
                            color: Color(0xFF006D33),
                            size: 16,
                          ),
                          SizedBox(width: 4),
                          Text('Biometric Verified'),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 29.3),
              Container(
                width: double.infinity,
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  color: const Color(0xFF2F3131),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: RadialGradient(
                            center: Alignment.topRight,
                            radius: 0.64,
                            stops: const [0.0, 1.0],
                            colors: [
                              const Color(0xFF006D33).withValues(alpha: 0.6),
                              const Color(0x00006D33),
                            ],
                          ),
                        ),
                      ),
                    ),

                    Positioned.fill(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: RadialGradient(
                            center: Alignment.bottomLeft,
                            radius: 0.64,
                            stops: const [0.0, 1.0],
                            colors: [
                              const Color(0xFF006D33).withValues(alpha: 0.3),
                              const Color(0x00006D33),
                            ],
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
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                child: Row(
                                  children: [
                                    Container(
                                      width: 24,
                                      height: 24,
                                      decoration: BoxDecoration(
                                        color: Color(0xFF00D66B),
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                      child: Center(
                                        child: Text(
                                          'C',
                                          style: GoogleFonts.hankenGrotesk(
                                            color: Color(0xFF005627),
                                            fontSize: 12,
                                            fontWeight: FontWeight.w900,
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: 4),
                                    Text(
                                      'CashPay',
                                      style: GoogleFonts.hankenGrotesk(
                                        color: Color(0xFFF0F1F1),
                                        fontSize: 20,
                                        fontWeight: FontWeight.w900,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                child: Row(
                                  children: [
                                    Container(
                                      padding: EdgeInsetsGeometry.symmetric(
                                        horizontal: 10,
                                        vertical: 4,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Color(0xFF00D66B),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Text(
                                        '3% Cashback',
                                        style: GoogleFonts.hankenGrotesk(
                                          color: Color(0xFF005627),
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: 4),
                                    Icon(
                                      Icons.contactless_outlined,
                                      color: Color(0xFFF0F1F1),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          Text(
                            'World Elite',
                            style: GoogleFonts.hankenGrotesk(
                              color: Color(0xFFF0F1F1),
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          SizedBox(height: 24),
                          Text(
                            '•••• •••• •••• 4288',
                            style: GoogleFonts.jetBrainsMono(
                              color: Color(0xFFF0F1F1),
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: 24),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Cardholder',
                                      style: GoogleFonts.hankenGrotesk(
                                        color: Color(0xFFF0F1F1),
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    Text(
                                      'Elena Rodriguez',
                                      style: GoogleFonts.hankenGrotesk(
                                        color: Color(0xFFF0F1F1),
                                        fontSize: 16,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(
                                width: 46,
                                height: 28,
                                child: Stack(
                                  children: [
                                    Positioned(
                                      left: 0,
                                      child: Container(
                                        width: 28,
                                        height: 28,
                                        decoration:  BoxDecoration(
                                          color: Color(0xFF00D66B),
                                            borderRadius: BorderRadius.circular(12)
                                        ),
                                      ),
                                    ),

                                    Positioned(
                                      left: 18,
                                      child: Container(
                                        width: 28,
                                        height: 28,
                                        decoration: BoxDecoration(
                                          color: const Color(0xFFFAE500)
                                              .withValues(alpha: 0.8),
                                          borderRadius: BorderRadius.circular(12)

                                       ),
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
            ],
          ),
        ),
      ),
    );
  }
}
