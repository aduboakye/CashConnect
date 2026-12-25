import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Sharelink extends StatefulWidget {
  const Sharelink({super.key});

  @override
  State<Sharelink> createState() => _SharelinkState();
}

class _SharelinkState extends State<Sharelink> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 100, horizontal: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Share Pool Sheet',
                  style: GoogleFonts.hankenGrotesk(
                    color: Color(0xFF1A1C1C),
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                IconButton(onPressed: () {}, icon: Icon(Icons.close)),
              ],
            ),
            SizedBox(height: 12),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
              decoration: BoxDecoration(
                color: Color(0xFF00D66B).withValues(alpha: 0.20),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: Color(0xFF006D33),
                    ),
                    child: Center(
                      child: Container(
                        width: 20,
                        height: 20,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Color(0xFFFFFFFF),
                        ),
                        child: Center(
                          child: Icon(
                            Icons.check,
                            size: 16,
                            color: Color(0xFF006D33),
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Link Copied to Clipboard!',
                        style: GoogleFonts.hankenGrotesk(
                          color: Color(0xFF1A1C1C),
                        ),
                      ),
                      Text(
                        'cashpay.me/pool/nyc-\ntrip-984',
                        style: GoogleFonts.jetBrainsMono(
                          color: Color(0xFF006D33),
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                  TextButton.icon(
                    style: TextButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(4),
                      ),
                      backgroundColor: Color(0xFFEEEEEE),
                    ),
                    onPressed: () {},
                    icon: Icon(Icons.copy),
                    label: Text(
                      'Copy',
                      style: GoogleFonts.hankenGrotesk(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 12),
            Container(
              //padding: EdgeInsets.symmetric(vertical: 24,horizontal: 24),
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                color: Color(0xFF2F3131),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Stack(
                children: [
                  Positioned.fill(
                    top: 0,
                    right: 0,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: RadialGradient(
                          stops: [0.0, 1.0],
                          center: Alignment.bottomRight,
                          radius: 0.5,
                          colors: [Color(0xFF006D33), Color(0x00006D33)],
                        ),
                      ),
                    ),
                  ),
                  Positioned.fill(
                    bottom: 0,
                    left: 0,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: RadialGradient(
                          stops: [0.0, 1.0],
                          center: Alignment.topLeft,
                          radius: 0.5,
                          colors: [Color(0xFFD8D3B2), Color(0x00FAE500)],
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsetsGeometry.symmetric(
                      vertical: 24,
                      horizontal: 24,
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  '🌴 NYC Summer Trip 2025',
                                  maxLines: 1,
                                  style: GoogleFonts.hankenGrotesk(
                                    color: const Color(0xFFF0F1F1),
                                    fontWeight: FontWeight.w700,
                                    fontSize: 20,
                                  ),
                                ),
                              ),
                            ),

                            const SizedBox(width: 8),

                            Container(
                              padding: const EdgeInsets.symmetric(
                                vertical: 2,
                                horizontal: 8,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFF006D33),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                'Rotational Susu',
                                style: GoogleFonts.hankenGrotesk(
                                  color: const Color(0xFF63FF94),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'TARGET POT',
                              style: GoogleFonts.hankenGrotesk(
                                color: Color(0xFFC6C6C6),
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              'PER MEMBER',
                              style: GoogleFonts.hankenGrotesk(
                                color: Color(0xFFC6C6C6),
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.baseline,
                                textBaseline: TextBaseline.alphabetic,

                                children: [
                                  Text(
                                    '\$2,500',
                                    style: GoogleFonts.hankenGrotesk(
                                      color: Color(0xFFF0F1F1),
                                      fontSize: 26,
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                  Text(
                                    '.00',
                                    style: GoogleFonts.hankenGrotesk(
                                      color: Color(0xFFC6C6C6),
                                      fontSize: 16,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              '\$500.00',
                              style: GoogleFonts.hankenGrotesk(
                                color: Color(0xFF29E376),
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            // Overlapping profiles
                            SizedBox(
                              width: 88,
                              height: 28,
                              child: Stack(
                                children: [
                                  Positioned(
                                    left: 0,
                                    child: Container(
                                      height: 28,
                                      width: 28,
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(12),
                                        color: const Color(0xFF63FF94),
                                      ),
                                      child: Text(
                                        'SJ',
                                        style: GoogleFonts.hankenGrotesk(
                                          color: Colors.white,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                  ),

                                  Positioned(
                                    left: 20,
                                    child: Container(
                                      height: 28,
                                      width: 28,
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(12),
                                        color: const Color(0xFFCDBC00),
                                      ),
                                      child: Text(
                                        'ER',
                                        style: GoogleFonts.hankenGrotesk(
                                          color: Colors.white,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                  ),

                                  Positioned(
                                    left: 40,
                                    child: Container(
                                      height: 28,
                                      width: 28,
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(12),
                                        color: const Color(0xFF006D33),
                                      ),
                                      child: Text(
                                        'YOU',
                                        style: GoogleFonts.hankenGrotesk(
                                          color: const Color(0xFF00210B),
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                  ),

                                  Positioned(
                                    left: 60,
                                    child: Container(
                                      height: 28,
                                      width: 28,
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(12),
                                        color: const Color(0x4DE2E2E2),
                                      ),
                                      child: Text(
                                        'MC',
                                        style: GoogleFonts.hankenGrotesk(
                                          color: Colors.white,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(width: 8),

                            // Number of members joined
                            Flexible(
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text(
                                  '4 of 5 joined',
                                  maxLines: 1,
                                  style: GoogleFonts.jetBrainsMono(
                                    color: const Color(0xFFC6C6C6),
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ),

                            const SizedBox(width: 10),

                            // Remaining spot badge
                            Flexible(
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF63FF94)
                                        .withValues(alpha: 0.15),
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const Icon(
                                        Icons.circle,
                                        size: 8,
                                        color: Color(0xFF63FF94),
                                      ),

                                      const SizedBox(width: 4),

                                      Text(
                                        '1 Spot Remaining',
                                        maxLines: 1,
                                        style: GoogleFonts.hankenGrotesk(
                                          color: const Color(0xFF63FF94),
                                          fontSize: 12,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 5,),
                        Container(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  const Icon(
                                    Icons.event_repeat_outlined,
                                    size: 16,
                                    color: Color(0xFFFAE500),
                                  ),

                                  const SizedBox(width: 4),

                                  Text(
                                    'Bi-Weekly • Due Nov 30',
                                    maxLines: 1,
                                    style: GoogleFonts.hankenGrotesk(
                                      color: const Color(0xFFC6C6C6),
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  const Icon(
                                    Icons.verified_user,
                                    size: 16,
                                    color: const Color(0xFF63FF94),
                                  ),

                                  const SizedBox(width: 4),

                                  Text(
                                    'FDIC Insured Escrow',
                                    maxLines: 1,
                                    style: GoogleFonts.hankenGrotesk(
                                      color: const Color(0xFF63FF94),
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
