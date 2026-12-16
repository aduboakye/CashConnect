import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TransferLimit extends StatefulWidget {
  const TransferLimit({super.key});

  @override
  State<TransferLimit> createState() => _TransferLimitState();
}

class _TransferLimitState extends State<TransferLimit> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            setState(() {
              Navigator.pop(context);
            });
          },
          icon: Icon(Icons.arrow_back, color: Color(0xFF006D33),),
        ),
        centerTitle: false,
        title: Text(
          'Transfer Limits',
          style: GoogleFonts.hankenGrotesk(
            color: Color(0xFF1A1C1C),
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsetsGeometry.symmetric(horizontal: 20),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Text(
                'Monitor your remaining limits to ensure smooth transfers. Limits are reset on a rolling basis.',
                style: GoogleFonts.hankenGrotesk(
                  color: Color(0xFF5E5E5E),
                  fontSize: 18,
                ),
              ),
              SizedBox(height: 48),
              Container(
                padding: EdgeInsetsGeometry.symmetric(
                  vertical: 24,
                  horizontal: 24,
                ),
                decoration: BoxDecoration(
                  //color: Color(0xFFFFFFFF),
                  gradient: RadialGradient(
                    radius: 0.5,
                    stops: [0.0, 1.0],
                    center: Alignment.topRight,
                    colors: [Color(0xFF7EDDBF), Color(0xFFFFFFFF)],
                  ),
                  borderRadius: BorderRadiusGeometry.circular(8),
                ),
                child: Column(
                  children: [
                    ListTile(
                      leading: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadiusGeometry.circular(12),
                          color: Color(0xFFEEEEEE),
                        ),
                        child: Icon(
                          Icons.calendar_month_outlined,
                          color: Color(0xFF3C4A3D),
                        ),
                      ),
                      title: Text(
                        'Daily Limit',
                        style: GoogleFonts.hankenGrotesk(
                          color: Color(0xFF1A1C1C),
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      subtitle: Text(
                        'Resets in 14h 22m',
                        style: GoogleFonts.hankenGrotesk(
                          color: Color(0xFF5E5E5E),
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.baseline,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Text(
                              '\$2,500.00 ',
                              style: GoogleFonts.hankenGrotesk(
                                color: Color(0xFF1A1C1C),
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(width: 4),
                            Text(
                              'used',
                              style: GoogleFonts.hankenGrotesk(
                                color: Color(0xFF5E5E5E),
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                        Text(
                          '/ \$5,000.00',
                          style: GoogleFonts.jetBrainsMono(
                            color: Color(0xFF5E5E5E),
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 4),
                    LinearProgressIndicator(
                      value: 0.8,
                      color: Color(0xFF00D66B),
                      backgroundColor: Color(0xFFEEEEEE),
                      borderRadius: BorderRadius.circular(8),
                      minHeight: 7,
                    ),
                    SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '50% Utilized',
                          style: GoogleFonts.hankenGrotesk(
                            color: Color(0xFF00D66B),
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
          
                        Text(
                          '\$2,500.00 remaining',
                          style: GoogleFonts.hankenGrotesk(
                            color: Color(0xFF5E5E5E),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 48),
              Container(
                padding: EdgeInsetsGeometry.symmetric(
                  vertical: 24,
                  horizontal: 24,
                ),
                decoration: BoxDecoration(
                  //color: Color(0xFFFFFFFF),
                  gradient: RadialGradient(
                    radius: 0.5,
                    stops: [0.0, 1.0],
                    center: Alignment.topRight,
                    colors: [Color(0xFFEDE8B7),
                      Color(0xFFFFFFFF)],
                  ),
                  borderRadius: BorderRadiusGeometry.circular(8),
                ),
                child: Column(
                  children: [
                    ListTile(
                      leading: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadiusGeometry.circular(12),
                          color: Color(0xFFEEEEEE),
                        ),
                        child: Icon(
                          Icons.calendar_month_outlined,
                          color: Color(0xFF3C4A3D),
                        ),
                      ),
                      title: Text(
                        'Daily Limit',
                        style: GoogleFonts.hankenGrotesk(
                          color: Color(0xFF1A1C1C),
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      subtitle: Text(
                        'Resets in 14h 22m',
                        style: GoogleFonts.hankenGrotesk(
                          color: Color(0xFF5E5E5E),
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.baseline,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Text(
                              '\$2,500.00 ',
                              style: GoogleFonts.hankenGrotesk(
                                color: Color(0xFF1A1C1C),
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(width: 4),
                            Text(
                              'used',
                              style: GoogleFonts.hankenGrotesk(
                                color: Color(0xFF5E5E5E),
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                        Text(
                          '/ \$50,000.00',
                          style: GoogleFonts.jetBrainsMono(
                            color: Color(0xFF5E5E5E),
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 4),
                    LinearProgressIndicator(
                      value: 0.5,
                      color: Color(0xFF00D66B),
                      backgroundColor: Color(0xFFEEEEEE),
                      borderRadius: BorderRadius.circular(8),
                      minHeight: 7,
                    ),
                    SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '-25% Utilized',
                          style: GoogleFonts.hankenGrotesk(
                            color: Color(0xFF5E5E5E),
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
          
                        Text(
                          '\$37,550.00 remaining',
                          style: GoogleFonts.hankenGrotesk(
                            color: Color(0xFF5E5E5E),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 48),
              Container(
                padding: EdgeInsetsGeometry.symmetric(
                  vertical: 24,
                  horizontal: 24,
                ),

                child: Column(
                  mainAxisSize: MainAxisSize.min,

                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadiusGeometry.circular(12),
                        color: Color(0xFFEEEEEE),
                      ),
                      child: Icon(
                        Icons.rocket_launch_outlined,
                        color: Color(0xFF3C4A3D),
                      ),
                    ),
                    SizedBox(height: 4,),
                    Text(
                      textAlign: TextAlign.center,
                      'Need higher limits?',
                      style: GoogleFonts.hankenGrotesk(
                        color: Color(0xFF1A1C1C),
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                      ),
                    ),

                    SizedBox(height: 4,),
                    Text(
                      textAlign: TextAlign.center,
                      'Verify your identity fully or connect additional accounts to unlock premium transfer tiers.',
                      style: GoogleFonts.hankenGrotesk(
                        color: Color(0xFF5E5E5E),
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 4,),
                    ElevatedButton(
                      onPressed: () {

                      },
                      style: ElevatedButton.styleFrom(
                        fixedSize: Size(350, 56),
                        backgroundColor: Color(0xFF1A1C1C),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: FittedBox(
                        child: Text(
                          r'Learn About Limit Increases',
                          style: GoogleFonts.hankenGrotesk(
                            color: Color(0xFFFFFFFF),
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                          maxLines: 1,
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
