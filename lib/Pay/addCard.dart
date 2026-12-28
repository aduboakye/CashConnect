import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Addcard extends StatefulWidget {
  const Addcard({super.key});

  @override
  State<Addcard> createState() => _AddcardState();
}

class _AddcardState extends State<Addcard> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back),
        ),
        centerTitle: true,
        title: Text(
          'Add Card',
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
              color: Color(0xFFF3F3F4),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Icon(Icons.verified_user, color: Color(0xFF006D33), size: 16),
                SizedBox(width: 3),
                Text(
                  'Secure',
                  style: GoogleFonts.hankenGrotesk(
                    color: Color(0xFF1A1C1C),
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
          padding: EdgeInsetsGeometry.symmetric(horizontal: 20),
          child: Column(
            children: [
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
                                      width: 44,
                                      height: 30,
                                      decoration: BoxDecoration(
                                        color: Colors.grey.shade700,
                                        borderRadius: BorderRadius.circular(4),
                                        border: Border.all(
                                          color: Colors.grey.shade500,
                                        ),
                                      ),
                                      child: const Icon(
                                        Icons.crop_landscape,
                                        color: Colors.white70,
                                        size: 24,
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    const Icon(
                                      Icons.contactless_outlined,
                                      color: Colors.white,
                                      size: 28,
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                child: Row(
                                  children: [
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
                                              decoration: BoxDecoration(
                                                color: Color(0xFFBA1A1A),
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                              ),
                                            ),
                                          ),

                                          Positioned(
                                            left: 18,
                                            child: Container(
                                              width: 28,
                                              height: 28,
                                              decoration: BoxDecoration(
                                                color: const Color(0xFFFAE500),
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: 41),
                          Text(
                            '4532 8921 •••• 4288',
                            style: GoogleFonts.jetBrainsMono(
                              color: Color(0xFFF0F1F1),
                              fontSize: 19,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: 41),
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
                                      'ALEXANDER VANCE',
                                      style: GoogleFonts.hankenGrotesk(
                                        color: Color(0xFFF0F1F1),
                                        fontSize: 16,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Expires',
                                    style: GoogleFonts.hankenGrotesk(
                                      color: Color(0xFFF0F1F1),
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  Text(
                                    '08/28',
                                    style: GoogleFonts.jetBrainsMono(
                                      color: Color(0xFFF0F1F1),
                                      fontSize: 14,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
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
                width: 350,
                decoration: BoxDecoration(
                  color: Color(0xFFFFFFFF),
                  border: Border.all(color: Color(0xFFBBCBB9)),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: ListTile(
                  leading: Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: Color(0xFF00D66B).withValues(alpha: 0.20),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Icon(
                      Icons.camera_alt_outlined,
                      color: Color(0xFF005627),
                    ),
                  ),
                  title: Text(
                    'Scan Card',
                    style: GoogleFonts.hankenGrotesk(
                      color: Color(0xFF1A1C1C),
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  subtitle: Text(
                    'Auto-fill details with your camera',
                    style: GoogleFonts.hankenGrotesk(
                      color: Color(0xFF3C4A3D),
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  trailing: IconButton(
                    onPressed: () {},
                    icon: Icon(Icons.keyboard_arrow_right),
                  ),
                ),
              ),
              SizedBox(height: 24),
              Container(
                padding: EdgeInsetsGeometry.symmetric(
                  horizontal: 24,
                  vertical: 24,
                ),
                decoration: BoxDecoration(
                  color: Color(0xFFFFFFFF),
                  border: Border.all(color: Color(0xFFBBCBB9)),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        Text(
                          'Card Number',
                          style: GoogleFonts.hankenGrotesk(
                            color: Color(0xFF3C4A3D),
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        TextField(
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: const Color(0xFFF3F3F4).withValues(alpha: 0.2),
                            prefixIcon: const Icon(
                              Icons.credit_card,
                              color: Color(0xFF3C4A3D),
                            ),
                            suffixIcon: const Icon(
                              Icons.camera_alt_outlined,
                              color: Color(0xFF006D33),
                            ),
                            hintText: '4532 8921 0000 4288',
                            hintStyle: GoogleFonts.jetBrainsMono(
                              color: const Color(
                                0xFF5E5E5E,
                              ).withValues(alpha: 0.2),
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),

                            // Normal border
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(4),
                              borderSide: const BorderSide(
                                color: Color(0xFFE2E2E2),
                                width: 1.5,
                              ),
                            ),

                            // Border when clicked
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(4),
                              borderSide: const BorderSide(
                                color: Color(0xFF006D33),
                                width: 1.5,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 24),
                        Row(children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,

                              children: [
                                Text(
                                  'Expiration Date',
                                  style: GoogleFonts.hankenGrotesk(
                                    color: Color(0xFF3C4A3D),
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                TextField(
                                  decoration: InputDecoration(
                                    filled: true,
                                    fillColor: const Color(0xFFF3F3F4).withValues(alpha: 0.2),


                                    hintText: 'MM/YY',
                                    hintStyle: GoogleFonts.jetBrainsMono(
                                      color: const Color(
                                        0xFF5E5E5E,
                                      ).withValues(alpha: 0.2),
                                      fontWeight: FontWeight.w600,
                                      fontSize: 14,
                                    ),

                                    // Normal border
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(4),
                                      borderSide: const BorderSide(
                                        color: Color(0xFFE2E2E2),
                                        width: 1.5,
                                      ),
                                    ),

                                    // Border when clicked
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(4),
                                      borderSide: const BorderSide(
                                        color: Color(0xFF006D33),
                                        width: 1.5,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(width: 16,),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,

                              children: [
                                Text(
                                  'CVV',
                                  style: GoogleFonts.hankenGrotesk(
                                    color: Color(0xFF3C4A3D),
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                TextField(
                                  decoration: InputDecoration(
                                    filled: true,
                                    fillColor: const Color(0xFFF3F3F4).withValues(alpha: 0.2),
                                    suffixIcon: const Icon(Icons.help_outline,  color: Colors.grey),
                                    hintText: '•••',
                                    hintStyle: GoogleFonts.jetBrainsMono(
                                      color: const Color(
                                        0xFF5E5E5E,
                                      ).withValues(alpha: 0.2),
                                      fontWeight: FontWeight.w600,
                                      fontSize: 14,
                                    ),

                                    // Normal border
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(4),
                                      borderSide: const BorderSide(
                                        color: Color(0xFFE2E2E2),
                                        width: 1.5,
                                      ),
                                    ),

                                    // Border when clicked
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(4),
                                      borderSide: const BorderSide(
                                        color: Color(0xFF006D33),
                                        width: 1.5,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          )
                        ]),
                        SizedBox(height: 24,),
                        Text(
                          'Billing ZIP Code',
                          style: GoogleFonts.hankenGrotesk(
                            color: Color(0xFF3C4A3D),
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        TextField(
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: const Color(0xFFF3F3F4).withValues(alpha: 0.2),
                            prefixIcon: const Icon(
                                Icons.location_on_outlined,
                              color: Color(0xFF3C4A3D),
                            ),

                            hintText: '10001',
                            hintStyle: GoogleFonts.jetBrainsMono(
                              color: const Color(
                                0xFF5E5E5E,
                              ).withValues(alpha: 0.2),
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),

                            // Normal border
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(4),
                              borderSide: const BorderSide(
                                color: Color(0xFFE2E2E2),
                                width: 1.5,
                              ),
                            ),

                            // Border when clicked
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(4),
                              borderSide: const BorderSide(
                                color: Color(0xFF006D33),
                                width: 1.5,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 38,),
              ElevatedButton.icon(
                onPressed: () {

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
                  'Save Card',
                  style: GoogleFonts.hankenGrotesk(
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1F1C00),
                    fontSize: 20,
                  ),
                ),
              ),
              SizedBox(height: 8,),
              Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.lock_outline,
                      color: Color(0xFF006D33),
                      size: 17,
                    ),

                    const SizedBox(width: 3),

                    Flexible(
                      child: Text(
                        '256-bit encryption • PCI-DSS Level 1 compliant',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.hankenGrotesk(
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
        ),
      ),
    );
  }
}
