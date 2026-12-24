import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Requestscanningpage extends StatefulWidget {
  const Requestscanningpage({super.key});

  @override
  State<Requestscanningpage> createState() => _RequestscanningpageState();
}

class _RequestscanningpageState extends State<Requestscanningpage> {
  Widget sharingoption({
    required String titlname,
    required Color color,
    required IconData icon,
    Color? Iconcolor,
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
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(child: Icon(icon, color: Iconcolor, size: 22)),
          ),
          Text(
            titlname,
            style: GoogleFonts.hankenGrotesk(
              color: Color(0xFF1A1C1C),
              fontWeight: FontWeight.w700,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  List<String> amounttext = [r'+$10', r'+$25', r'+$50', 'Any amount'];
  Widget amount() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(amounttext.length, (index) {
        return TextButton(
          onPressed: () {},
          style: TextButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(12),
            ),
            backgroundColor: Color(0xFFEEEEEE),
          ),
          child: Text(
            amounttext[index],
            style: GoogleFonts.hankenGrotesk(
              color: Color(0xFF1A1C1C),
              fontWeight: FontWeight.bold,
              fontSize: 12,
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
          icon: Icon(Icons.arrow_back),
          color: Color(0xFF1A1C1C),
        ),
        title: Text(
          'Request Money',
          style: GoogleFonts.hankenGrotesk(
            color: Color(0xFF1A1C1C),
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
        centerTitle: false,
        actionsPadding: EdgeInsets.symmetric(horizontal: 20),
        actions: [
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
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            Center(
              child: Container(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Image.asset(
                          'images/profile.png',
                          width: 64,
                          height: 64,
                        ),
                        Positioned(
                          bottom: -5,
                          right: -10,
                          child: Container(
                            width: 24,
                            height: 24,
                            decoration: BoxDecoration(
                              color: Color(0xFF006D33),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.verified,
                              color: Color(0xFFFFFFFF),
                              size: 15,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 5),
                    Text(
                      'Elena Rodriguez',
                      style: GoogleFonts.hankenGrotesk(
                        color: Color(0xFF1A1C1C),
                        fontWeight: FontWeight.w700,
                        fontSize: 20,
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '\$elena_r',
                          style: GoogleFonts.jetBrainsMono(
                            color: Color(0xFF006D33),
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(width: 4),
                        Icon(Icons.circle, size: 10, color: Color(0xFFBBCBB9)),
                        SizedBox(width: 4),

                        Text(
                          'CashPay Direct',
                          style: GoogleFonts.hankenGrotesk(
                            color: Color(0xFF5E5E5E),
                            fontSize: 12,
                            //fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    Text(
                      'Scan to pay Elena or share your personalized payment link',
                      style: GoogleFonts.hankenGrotesk(
                        color: Color(0xFF5E5E5E),
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 16),
            Container(
              padding: EdgeInsets.symmetric(vertical: 12, horizontal: 12),
              decoration: BoxDecoration(
                color: Color(0xFFFFFFFF),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    'REQUESTED AMOUNT',
                    style: GoogleFonts.hankenGrotesk(
                      color: Color(0xFF5E5E5E),
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Icon(
                        Icons.attach_money,
                        color: Color(0xFF1A1C1C),
                        size: 48,
                        fontWeight: FontWeight.bold,
                      ),
                      SizedBox(
                        width: 80,
                        child: TextField(
                          textAlign: TextAlign.center,
                          textAlignVertical: TextAlignVertical.center,
                          keyboardType: TextInputType.number,
                          maxLength: 2,

                          style: GoogleFonts.hankenGrotesk(
                            color: const Color(0xFF1A1C1C),
                            //fontWeight: FontWeight.w900,
                            fontSize: 48,
                          ),

                          decoration: InputDecoration(
                            hintText: '00',
                            hintStyle: GoogleFonts.hankenGrotesk(
                              color: const Color(0xFF1A1C1C),
                              fontWeight: FontWeight.w900,
                              fontSize: 48,
                            ),
                            border: InputBorder.none,
                            isDense: true,
                            contentPadding: EdgeInsets.zero,
                            counterText: '',
                          ),
                        ),
                      ),
                      Text(
                        '.00',
                        style: GoogleFonts.hankenGrotesk(
                          color: Color(0xFF5E5E5E),
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  amount(),
                  SizedBox(height: 5),
                  Container(
                    width: 250,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF3F3F4),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.lunch_dining,
                          color: Color(0xFF006D33),
                          size: 20,
                        ),

                        const SizedBox(width: 6),

                        Flexible(
                          child: IntrinsicWidth(
                            child: TextField(
                              keyboardType: TextInputType.text,
                              textAlign: TextAlign.center,
                              textAlignVertical: TextAlignVertical.center,
                              style: GoogleFonts.hankenGrotesk(
                                color: const Color(0xFF3C4A3D),
                                fontSize: 14,
                              ),
                              decoration: InputDecoration(
                                hintText: 'Dinner & Drinks 🍸',
                                hintStyle: GoogleFonts.hankenGrotesk(
                                  color: const Color(0xFF3C4A3D),
                                  fontSize: 14,
                                ),
                                border: InputBorder.none,
                                isDense: true,
                                contentPadding: EdgeInsets.zero,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),

                        const Icon(
                          Icons.edit,
                          color: Color(0xFF5E5E5E),
                          size: 20,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 16),
            Container(
              width: double.infinity,
              //height: 200,
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                color: const Color(0xFFFFFFFF),
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.06),
                    blurRadius: 16,
                    spreadRadius: 2,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Stack(
                children: [
                  Positioned.fill(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: RadialGradient(
                          radius: 0.5,
                          stops: [0.0, 1.0],
                          center: Alignment.topRight,
                          colors: [
                            const Color(0xFF1AF3B7).withValues(alpha: 0.2),
                            const Color(0x007FA58E),
                          ],
                        ),
                      ),
                    ),
                  ),

                  Positioned.fill(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: RadialGradient(
                          radius: 0.5,
                          stops: [0.0, 1.0],
                          center: Alignment.bottomLeft,
                          colors: [
                            const Color(0xFFDDD025).withValues(alpha: 0.2),
                            const Color(0x00CAC49D),
                          ],
                        ),
                      ),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(
                            vertical: 12,
                            horizontal: 12,
                          ),
                          decoration: BoxDecoration(
                            color: Color(0xFFFFFFFF),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Center(
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                IgnorePointer(
                                  child: CustomPaint(
                                    size: const Size(230, 230),
                                    painter: ScannerCorners(),
                                  ),
                                ),

                                IgnorePointer(
                                  child: Icon(
                                    Icons.qr_code_2_rounded,
                                    size: 192,
                                    color: Colors.black,
                                  ),
                                ),

                                Container(
                                  width: 32,
                                  height: 32,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    color: Color(0xFF006D33),
                                  ),
                                  child: const Icon(
                                    Icons.payments_rounded,
                                    color: Colors.white,
                                    size: 16,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(height: 4),
                        Container(
                          width: 300,
                          padding: EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: Color(0xFF81C895),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.circle,
                                color: Color(0xFF006D33),
                                size: 12,
                              ),
                              SizedBox(width: 3),
                              Text(
                                r'Dynamic QR • Charges $50.00',
                                style: GoogleFonts.jetBrainsMono(
                                  color: Color(0xFF006D33),
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 5),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.account_balance,
                              color: Color(0xFF006D33),
                              size: 16,
                            ),

                            SizedBox(width: 3),
                            Text(
                              'Instant deposit to Main Checking (••• 4921)',
                              style: GoogleFonts.hankenGrotesk(
                                color: Color(0xFF5E5E5E),
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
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
            SizedBox(height: 16),
            Container(
              padding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
              decoration: BoxDecoration(
                color: Color(0xFFFFFFFF),
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListTile(
                leading: Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Color(0xFFEEEEEE),
                  ),
                  child: const Icon(
                    Icons.link,
                    color: Color(0xFF5E5E5E),
                    size: 16,
                  ),
                ),
                title: Text(
                  'Shareable URL',
                  style: GoogleFonts.hankenGrotesk(
                    color: Color(0xFF5E5E5E),
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                subtitle: Text(
                  'cashpay.me\n/\nelena_r/50usd',
                  style: GoogleFonts.jetBrainsMono(
                    color: Color(0xFF1A1C1C),
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                trailing: TextButton.icon(
                  onPressed: () {},
                  icon: Icon(Icons.copy, color: Color(0xFF1A1C1C)),
                  style: TextButton.styleFrom(
                    backgroundColor: Color(0xFFE2E2E2),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(12),
                    ),
                  ),
                  label: Text(
                    'Copy',
                    style: GoogleFonts.jetBrainsMono(
                      color: Color(0xFF1A1C1C),
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 16),
            Container(
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        r'QUICK CHANNELS',
                        style: GoogleFonts.hankenGrotesk(
                          color: Color(0xFF5E5E5E),
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(width: 3),
                      Text(
                        'No App Required to Pay',
                        style: GoogleFonts.hankenGrotesk(
                          color: Color(0xFF006D33),
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      spacing: 10,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        sharingoption(
                          titlname: 'WhatsApp',
                          color: Color(0xFF7EDDBF),
                          icon: Icons.message_outlined,
                          Iconcolor: Color(0xFF128C7E),
                        ),
                        sharingoption(
                          titlname: 'Messages',
                          color: Color(0xFF6798B3),
                          icon: Icons.sms_outlined,
                          Iconcolor: Color(0xFF007AFF),
                        ),
                        sharingoption(
                          titlname: 'Nearby',
                          color: Color(0xFF81C895),
                          icon: Icons.podcasts_outlined,
                          Iconcolor: Color(0xFF006D33),
                        ),
                        sharingoption(
                          titlname: 'Stories',
                          color: Color(0xFFDD9DB2),
                          icon: Icons.photo_camera_outlined,
                          Iconcolor: Color(0xFFC13584),
                        ),
                        sharingoption(
                          titlname: 'More',
                          color: Color(0xFFEEEEEE),
                          icon: Icons.ios_share_outlined,
                          Iconcolor: Color(0xFF5E5E5E),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 8,),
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

                  Text(
                    'Share Payment Request',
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
                    fontWeight: FontWeight.bold,
                  ),
                ],
              ),
            ),
            SizedBox(height: 8,),
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 8,
              ),
              decoration: BoxDecoration(
                color: Color(0xFFF3F3F4),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.lock_outline_rounded,
                    color: Color(0xFF006D33),
                    size: 12,
                  ),
                  SizedBox(width: 3),
                  Expanded(
                    child: Text(
                      '256-bit Bank-Grade Encryption • Zero processing fees',
                      style: GoogleFonts.hankenGrotesk(
                        color: Color(0xFF5E5E5E),
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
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
