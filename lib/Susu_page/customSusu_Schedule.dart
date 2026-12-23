import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomsusuSchedule extends StatefulWidget {
  const CustomsusuSchedule({super.key});

  @override
  State<CustomsusuSchedule> createState() => _CustomsusuScheduleState();
}

class _CustomsusuScheduleState extends State<CustomsusuSchedule> {
  int selectedInt =1;
  List<String> schedule = ['Day of Month','Custom Interval','Milestone Tied'];
  Widget SchedulePayment (){
    return Container(
      padding: EdgeInsets.symmetric(vertical: 4,horizontal: 4),
      decoration: BoxDecoration(
        color: Color(0xFFE8E8E8),
        borderRadius: BorderRadiusGeometry.circular(8),

      ),
      child: Row(
        children: List.generate(schedule.length, (index){
          final bool selected = selectedInt == index;
          return TextButton(onPressed: (){
            setState(() {
              selectedInt =index;
            });
          },
              style: TextButton.styleFrom(
                backgroundColor: selected ? Color(0xFFFFFFFF) : Colors.transparent,
                foregroundColor:  selected ? Color(0xFF3C4A3D) : Color(0xFF1A1C1C),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4)
                  )
              ),
              child: Text(schedule[index],style: GoogleFonts.hankenGrotesk(fontSize: 12,fontWeight: FontWeight.w700),));
        }),
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {},
          icon: Icon(Icons.arrow_back, color: Color(0xFF1A1C1C)),
        ),
        centerTitle: false,
        title: Text(
          'Custom Schedule',
          style: GoogleFonts.hankenGrotesk(
            color: Color(0xFF1A1C1C),
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
        actionsPadding: EdgeInsets.symmetric(horizontal: 20),
        actions: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Color(0xFF006D33),
            ),
            child: IconButton(
              onPressed: () {},
              icon: Icon(Icons.person, color: Color(0xFFFFFFFF)),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Container(
                      child: Row(
                        children: [
                          Container(
                            width: 20,
                            height: 20,
                            decoration: BoxDecoration(
                              color: Color(0xFF00D66B),
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: Text(
                                '3',
                                style: GoogleFonts.jetBrainsMono(
                                  color: Color(0xFF005627),
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: 5),
                          Text(
                            'STEP 3 OF 4 • SUSU SCHEDULE \nENGINE',
                            style: GoogleFonts.jetBrainsMono(
                              color: Color(0xFF3C4A3D),
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  TextButton.icon(
                    onPressed: null,
                    style: TextButton.styleFrom(
                      backgroundColor: Color(0xFFE8E8E8),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(12),
                      ),
                    ),
                    icon: Icon(
                      Icons.circle,
                      size: 10,
                      color: Color(0xFF006D33),
                    ),
                    label: Text(
                      'Live\nSync',
                      style: GoogleFonts.jetBrainsMono(
                        color: Color(0xFF006D33),
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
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
                            center: Alignment.topRight,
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
                            center: Alignment.bottomLeft,
                            radius: 0.5,
                            colors: [Color(0xFFD8D3B2), Color(0x00FAE500)],
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsetsGeometry.symmetric(
                        vertical: 8,
                        horizontal: 8,
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'POOL TARGET',
                                    style: GoogleFonts.jetBrainsMono(
                                      color: Color(0xFFBBCBB9),
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    'NYC Summer Trip\n2025',
                                    style: GoogleFonts.hankenGrotesk(
                                      color: Color(0xFFFFFFFF),
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                              TextButton.icon(
                                onPressed: null,
                                style: TextButton.styleFrom(
                                  backgroundColor: Color(0xFF00D66B),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadiusGeometry.circular(
                                      12,
                                    ),
                                  ),
                                ),
                                icon: Icon(
                                  Icons.verified_user_outlined,
                                  color: Color(0xFF005627),
                                ),
                                label: Text(
                                  'Escrow\nActive',
                                  style: GoogleFonts.hankenGrotesk(
                                    color: Color(0xFF005627),
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 12),
                          Container(
                            padding: EdgeInsets.symmetric(vertical: 4,horizontal: 3),
                            decoration: BoxDecoration(
                              color: Color(0xFF1B1B1B),
                              borderRadius: BorderRadiusGeometry.circular(4),
                            ),
                            child: IntrinsicHeight(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                              
                                      Text(
                                        'Total Pot',
                                        style: GoogleFonts.jetBrainsMono(
                                          color: Color(0xFFE2E2E2),
                                          fontSize: 11,
                                        ),
                                      ),
                                      Text(
                                        '\$2,500.00',
                                        style: GoogleFonts.jetBrainsMono(
                                          color: Color(0xFFE2E2E2),
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(width: 4,),
                                  SizedBox(
                                    child: VerticalDivider(
                                      color: Color(0x4DE2E2E2),
                                      thickness: 2,
                                      width: 2,
                                    ),
                                  ),
                                  SizedBox(width: 4,),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [

                                      Text(
                                        'Hands',
                                        style: GoogleFonts.jetBrainsMono(
                                          color: Color(0xFFE2E2E2),
                                          fontSize: 11,
                                        ),
                                      ),
                                      Text(
                                        '5 Members',
                                        style: GoogleFonts.jetBrainsMono(
                                            color: Color(0xFFE2E2E2),
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                    child: VerticalDivider(
                                      color: Color(0x4DE2E2E2),
                                      thickness: 2,
                                      width: 2,
                                    ),
                                  ),
                                  SizedBox(width: 4,),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [

                                      Text(
                                        'Hand Value',
                                        style: GoogleFonts.jetBrainsMono(
                                          color: Color(0xFFE2E2E2),
                                          fontSize: 11,
                                        ),
                                      ),
                                      Text(
                                        '\$500.00',
                                        style: GoogleFonts.jetBrainsMono(
                                            color: Color(0xFF63FF94),
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              TextButton.icon(
                                onPressed: null,

                                icon: Icon(
                                  Icons.timelapse,
                                  size: 16,
                                  color: Color(0xFF63FF94),
                                ),
                                label: Text(
                                  '70 Days Total',
                                  style: GoogleFonts.jetBrainsMono(
                                    color: Color(0xFFFFFFFF),
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              TextButton.icon(
                                onPressed: null,

                                icon: Icon(
                                  Icons.event_repeat_outlined,
                                  size: 16,
                                  color: Color(0xFFFAE500),
                                ),
                                label: Text(
                                  'Every 14 Days',
                                  style: GoogleFonts.jetBrainsMono(
                                    color: Color(0xFFE2E2E2),
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 12,),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Hand 1 (Host)',
                                style: GoogleFonts.jetBrainsMono(
                                    color: Color(0xFFE2E2E2),
                                    fontSize: 11,
                                ),
                              ),
                              Text(
                                'Hand 3 (Midway)',
                                style: GoogleFonts.jetBrainsMono(
                                  color: Color(0xFF63FF94),
                                  fontSize: 11,
                                ),
                              ),
                              Text(
                                'Hand 5 (Maturity)',
                                style: GoogleFonts.jetBrainsMono(
                                  color: Color(0xFFE2E2E2),
                                  fontSize: 11,
                                ),
                              ),

                            ],
                          ),
                          SizedBox(height: 2,),
                          SizedBox(
                            height: 16,                    // gives the Stack a real height to center within
                            child: Stack(
                              alignment: Alignment.center, // centers BOTH children vertically
                              children: [
                                LinearProgressIndicator(
                                  value: 0.65,
                                  color: const Color(0xFF00D66B),
                                  backgroundColor: const Color(0xFFC6C6C6),
                                  minHeight: 8,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                Row(                        // plain Row, no Positioned
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: const [
                                    Icon(Icons.circle_outlined, size: 14, color: Color(0xFF2F3131)),
                                    Icon(Icons.circle_outlined, size: 14, color: Color(0xFF2F3131)),
                                    Icon(Icons.circle, size: 16, color: Color(0xFFFAE500)),
                                    Icon(Icons.circle, size: 14, color: Colors.white),
                                    Icon(Icons.circle, size: 14, color: Colors.white),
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
              SizedBox(height: 24,),
              Text(
                'CADENCE CALCULATION LOGIC',
                style: GoogleFonts.jetBrainsMono(
                    color: Color(0xFF3C4A3D),
                    fontSize: 16,
                    fontWeight: FontWeight.bold
                ),
              ),
              SchedulePayment(),
            ],
          ),
        ),
      ),
    );
  }
}
