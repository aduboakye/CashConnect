import 'package:cashconnect_fanancial_suite/TransferPage/RequestScanningPage.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cashconnect_fanancial_suite/TransferPage/cashpayTransferdashboard.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class ScaningPage extends StatefulWidget {
  const ScaningPage({super.key});

  @override
  State<ScaningPage> createState() => _ScaningPageState();
}

class _ScaningPageState extends State<ScaningPage> {
  Widget recentScan({
    required String titlname,
    required String username,
    required String image,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 12, horizontal: 12),
      decoration: BoxDecoration(
        color: Color(0xFFFFFFFF),
        borderRadius: BorderRadiusGeometry.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(image),
              ),
              Positioned(
                right: 0,
                bottom: 0,
                child: Icon(Icons.circle, color: Color(0xFF006D33), size: 12),
              ),
            ],
          ),
          Text(
            titlname,
            style: GoogleFonts.hankenGrotesk(
              color: Color(0xFF1A1C1C),
              fontWeight: FontWeight.w700,
              fontSize: 12,
            ),
          ),
          Text(
            titlname,
            style: GoogleFonts.jetBrainsMono(
              color: Color(0xFF5E5E5E),
              //fontWeight: FontWeight.w700,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  int selectedint = 0;
  List<String> scanneroption = ['Scan Code', 'My Code', 'NFC Touch'];
  List<IconData> scannericons = [
    Icons.qr_code_scanner,
    Icons.qr_code_2,
    Icons.contactless_outlined,
  ];
  Widget ScanningOption() {
    return Expanded(
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 4, horizontal: 4),
        decoration: BoxDecoration(
          color: Color(0xFFE8E8E8),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: List.generate(scanneroption.length, (index) {
            final bool Selected = selectedint == index;
            final scanningtext = scanneroption[index];
            return TextButton.icon(
              style: TextButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                backgroundColor: Selected
                    ? Color(0xFFFFFFFF)
                    : Colors.transparent,
                minimumSize: Size.zero,
              ),
              onPressed: () {
                setState(() {
                  selectedint = index;
                });
                if (index == 1) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const Requestscanningpage(),
                    ),
                  );
                }
              },
              icon: Icon(
                scannericons[index],
                color: Selected ? Color(0xFF006D33) : Color(0xFF5E5E5E),
              ),
              label: Text(
                scanningtext,
                style: GoogleFonts.hankenGrotesk(
                  color: Selected ? Color(0xFF1A1C1C) : Color(0xFF5E5E5E),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Row(
          children: [
            IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(Icons.arrow_back),
            ),
            SizedBox(width: 14),
            Text(
              'Scan & Pay',
              style: GoogleFonts.hankenGrotesk(
                color: Color(0xFF1A1C1C),
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),

        leadingWidth: 200,
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.info_rounded)),
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.flashlight_on_outlined),
          ),
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Color(0xFF006D33),
            ),
            child: IconButton(
              onPressed: () {},
              icon: Icon(
                Icons.person_outline,
                color: Color(0xFFFFFFFF),
                size: 16,
              ),
            ),
          ),
        ],
        actionsPadding: EdgeInsets.symmetric(horizontal: 8),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: SingleChildScrollView(
          child: Column(
            children: [
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: ScanningOption(),
              ),
              SizedBox(height: 24),
              Container(
                padding: EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                decoration: BoxDecoration(
                  color: Color(0xFF2F3131),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          child: Row(
                            children: [
                              Icon(
                                Icons.circle,
                                color: Color(0xFF00D66B),
                                size: 10,
                              ),
                              SizedBox(width: 3),
                              Text(
                                'SENSOR ACTIVE',
                                style: GoogleFonts.jetBrainsMono(
                                  color: Color(0xFFF0F1F1),
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          child: Row(
                            children: [
                              IconButton(
                                onPressed: () {},
                                icon: Icon(
                                  Icons.flash_on_outlined,
                                  color: Color(0xFFF0F1F1),
                                ),
                              ),
                              IconButton(
                                onPressed: () {},
                                icon: Icon(
                                  Icons.camera_alt_outlined,
                                  color: Color(0xFFF0F1F1),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      width: 300,
                      height: 300,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: MobileScanner(
                              onDetect: (capture) {
                                final barcodes = capture.barcodes;

                                for (final barcode in barcodes) {
                                  debugPrint(barcode.rawValue);
                                }
                              },
                            ),
                          ),

                          IgnorePointer(
                            child: CustomPaint(
                              size: const Size(230, 230),
                              painter: ScannerCorners(),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Row(
                      children: [
                        Icon(
                          Icons.center_focus_strong_outlined,
                          color: Color(0xFF39D353),
                        ),
                        Expanded(
                          child: Text(
                            textAlign: TextAlign.center,
                            'Align QR code within reticle or bring device near NFC tag',
                            style: GoogleFonts.hankenGrotesk(
                              color: Color(0xFFF0F1F1),
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24),
              Container(
                padding: EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                decoration: BoxDecoration(
                  color: Color(0xFFFFFFFF),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,

                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: Color(0xFF7DCFB5),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 16,
                                height: 16,
                                decoration: BoxDecoration(
                                  color: Color(0xFF006D33),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.check,
                                  color: Color(0xFFFFFFFF),
                                  size: 12,
                                ),
                              ),
                              SizedBox(width: 3),
                              Text(
                                'QR CODE IDENTIFIED',
                                style: GoogleFonts.jetBrainsMono(
                                  color: Color(0xFF006D33),
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Text(
                          'Just now',
                          style: GoogleFonts.jetBrainsMono(
                            color: Color(0xFF5E5E5E),
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 12),
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Stack(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.asset('images/border.png'),
                          ),
                          Positioned(
                            right: 0,
                            bottom: 0,
                            child: Container(
                              width: 16,
                              height: 16,
                              decoration: BoxDecoration(
                                color: Color(0xFF006D33),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.verified,
                                color: Color(0xFFFFFFFF),
                                size: 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                      title: Row(
                        children: [
                          Text(
                            'Sarah Jenkins',
                            style: GoogleFonts.hankenGrotesk(
                              color: Color(0xFF1A1C1C),
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Icon(
                            Icons.verified,
                            color: Color(0xFF006D33),
                            size: 14,
                          ),
                        ],
                      ),
                      subtitle: Text(
                        '@sarahj • Split Dinner & Drinks',
                        style: GoogleFonts.jetBrainsMono(
                          color: Color(0xFF5E5E5E),
                          fontSize: 14,
                          //fontWeight: FontWeight.w700,
                        ),
                      ),
                      trailing: Column(
                        children: [
                          Text(
                            r'+$50.00',
                            style: GoogleFonts.jetBrainsMono(
                              color: Color(0xFF006D33),
                              fontSize: 14,
                              //fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            'Auto\nRequest',
                            style: GoogleFonts.hankenGrotesk(
                              color: Color(0xFF5E5E5E),
                              fontSize: 12,
                              //fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                    ElevatedButton.icon(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        fixedSize: Size(350, 56),
                        backgroundColor: Color(0xFF006D33),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      icon: Icon(Icons.arrow_forward, color: Color(0xFFFFFFFF)),
                      iconAlignment: IconAlignment.end,
                      label: Text(
                        r'Proceed to Transfer $50.00',
                        style: GoogleFonts.hankenGrotesk(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFFFFFFFF),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24),
              Container(
                padding: EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                decoration: BoxDecoration(
                  color: Color(0xFFF3F3F4),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  children: [
                    SizedBox(height: 12),
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(Icons.link, color: Color(0xFF5E5E5E)),
                      title: Text(
                        'Or Paste \nPayment Link',
                        style: GoogleFonts.hankenGrotesk(
                          color: Color(0xFF1A1C1C),
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                      ),

                      trailing: TextButton.icon(
                        onPressed: null,
                        icon: Icon(
                          Icons.lock_outline_rounded,
                          color: Color(0xFF6C7B6C),
                        ),
                        style: TextButton.styleFrom(
                          backgroundColor: Color(0xFFE2E2E2),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(12),
                          ),
                        ),
                        label: Text(
                          '256-Bit\nEncrypted',
                          style: GoogleFonts.jetBrainsMono(
                            color: Color(0xFF3C4A3D),
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    Container(
                      width: 350,
                      height: 56,
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      decoration: BoxDecoration(
                        color: Color(0xFFFFFFFF),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          Text(
                            'https://',
                            style: GoogleFonts.jetBrainsMono(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFFBBCBB9),
                            ),
                          ),

                          Expanded(
                            child: Text(
                              'cashpay.me/pay/sarahj-920x',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: GoogleFonts.jetBrainsMono(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF1A1C1C),
                              ),
                            ),
                          ),

                          SizedBox(width: 8),

                          TextButton.icon(
                            onPressed: () {},
                            style: TextButton.styleFrom(
                              backgroundColor: Color(0xFFE2E2E2),
                              foregroundColor: Color(0xFF1A1C1C),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                            icon: Icon(Icons.content_paste, size: 20),
                            label: Text(
                              'Paste',
                              style: GoogleFonts.hankenGrotesk(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24),
              Container(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'FREQUENTLY SCANNED',
                          style: GoogleFonts.hankenGrotesk(
                            color: Color(0xFF5E5E5E),
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          'View History',
                          style: GoogleFonts.hankenGrotesk(
                            color: Color(0xFF006D33),
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 5),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,

                      children: [
                        recentScan(
                          titlname: 'Elena R.',
                          username: '@elena_r',
                          image: 'images/border.png',
                        ),
                        recentScan(
                          titlname: 'Elena R.',
                          username: '@elena_r',
                          image: 'images/border.png',
                        ),
                Container(
                  padding: EdgeInsets.symmetric(vertical: 12, horizontal: 12),
                  decoration: BoxDecoration(
                    color: Color(0xFFFFFFFF),
                    borderRadius: BorderRadiusGeometry.circular(8),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: Color(0xFFEAE7B2),
                        ),
                        child: IconButton(
                          onPressed: () {},
                          icon: Icon(Icons.add_photo_alternate_outlined,color: Color(0xFF1F1C00),size: 22,)
                          ),
                        ),

                      Text(
                        'Gallery',
                        style: GoogleFonts.hankenGrotesk(
                          color: Color(0xFF1A1C1C),
                          fontWeight: FontWeight.w700,
                          fontSize: 12,
                        ),
                      ),
                      Text(
                        'Upload QR',
                        style: GoogleFonts.jetBrainsMono(
                          color: Color(0xFF5E5E5E),
                          //fontWeight: FontWeight.w700,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                )
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  fixedSize: Size(350, 56),
                  backgroundColor: Color(0xFFFAE500),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.qr_code_scanner_outlined,
                      color: Color(0xFF1F1C00),
                      size: 22,
                    ),
                    SizedBox(width: 3),
                    Text(
                      'Scan Photo from Gallery',
                      style: GoogleFonts.hankenGrotesk(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1F1C00),
                      ),
                    ),
                    SizedBox(width: 3),

                    Icon(
                      Icons.arrow_forward,
                      color: Color(0xFF1F1C00),
                      size: 20,
                    ),
                  ],
                ),
              ),
              TextButton.icon(
                onPressed: () {},
                icon: Icon(
                  Icons.verified_user_outlined,
                  color: Color(0xFF006D33),
                ),
                label: Text(
                  textAlign: TextAlign.center,
                  'End-to-end encrypted contactless P2P • Zero platform fees',
                  style: GoogleFonts.hankenGrotesk(
                    fontSize: 14,
                    color: Color(0xFF3C4A3D),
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

class ScannerCorners extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF006D33)
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    const double length = 20;

    final w = size.width;
    final h = size.height;

    final path = Path()
      // Top left
      ..moveTo(0, length)
      ..lineTo(0, 0)
      ..lineTo(length, 0)
      // Top right
      ..moveTo(w - length, 0)
      ..lineTo(w, 0)
      ..lineTo(w, length)
      // Bottom left
      ..moveTo(0, h - length)
      ..lineTo(0, h)
      ..lineTo(length, h)
      // Bottom right
      ..moveTo(w - length, h)
      ..lineTo(w, h)
      ..lineTo(w, h - length);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
