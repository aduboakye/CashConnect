import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Assignpayoutorder extends StatefulWidget {
  const Assignpayoutorder({super.key});

  @override
  State<Assignpayoutorder> createState() => _AssignpayoutorderState();
}

class _AssignpayoutorderState extends State<Assignpayoutorder> {
  Widget susumember({
    required String name,
    String? image,
    String? profilename,
    IconData? icon,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 40,
          height: 40,
          alignment: Alignment.center,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: const Color(0xFFE8E8E8),
            borderRadius: BorderRadius.circular(12),
          ),
          child: image != null
              ? Image.asset(image, width: 40, height: 40, fit: BoxFit.cover)
              : profilename != null
              ? Text(
                  profilename,
                  style: GoogleFonts.hankenGrotesk(
                    color: const Color(0xFF006D33),
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                )
              : Icon(icon ?? Icons.person, color: const Color(0xFF006D33)),
        ),

        const SizedBox(height: 4),

        Text(
          name,
          style: GoogleFonts.hankenGrotesk(
            color: const Color(0xFFF0F1F1),
            fontSize: 12,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }

  List<String> orderSchedule = ['Organizer Direct', 'Fair Draw'];
  List<IconData> orderScheduleIcon = [
    Icons.edit_calendar,
    Icons.casino_outlined,
  ];
  int selectedorderSchedule = 0;
  Widget scheduleoption() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(orderSchedule.length, (index) {
        final text = orderSchedule[index];
        bool isSelected = selectedorderSchedule == index;
        return TextButton.icon(
          onPressed: () {
            setState(() {
              selectedorderSchedule = index;
            });
          },
          style: TextButton.styleFrom(
            backgroundColor: isSelected
                ? Color(0xFFFFFFFF)
                : Colors.transparent,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          icon: Icon(
            orderScheduleIcon[index],
            color: isSelected ? Color(0xFF006D33) : Color(0xFFF0F1F1),
          ),
          label: Text(
            text,
            style: GoogleFonts.hankenGrotesk(
              color: isSelected ? Color(0xFF1A1C1C) : Color(0xFFF0F1F1),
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
          onPressed: () {},
          icon: Icon(Icons.arrow_back, color: Color(0xFF1A1C1C)),
        ),
        centerTitle: false,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Assign Payout Order',
              style: GoogleFonts.hankenGrotesk(
                color: Color(0xFF1A1C1C),
                fontSize: 20,
                fontWeight: FontWeight.w700,
              ),
            ),
            Text(
              'Step 3 of 4 · Susu Rotation',
              style: GoogleFonts.hankenGrotesk(
                color: Color(0xFF3C4A3D),
                fontSize: 12,
                //fontWeight: FontWeight.w700,
              ),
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
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 258.7,
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: Color(0xFFEEEEEE),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Icon(Icons.circle, color: Color(0xFF00D66B), size: 12),
                    SizedBox(width: 4),
                    Text(
                      'STEP 3 OF 4 · SUSU ROTATION SETUP',
                      style: GoogleFonts.hankenGrotesk(
                        color: Color(0xFF3C4A3D),
                        fontSize: 12,
                        //fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 24),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  gradient: RadialGradient(
                    center: Alignment.topRight,
                    stops: [0.0, 1.0],
                    radius: 0.5,

                    colors: [Color(0xFF006D33), Color(0xFF2F3131)],
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.beach_access,
                          color: Color(0xFF63FF94),
                          size: 24,
                        ),

                        const SizedBox(width: 6),

                        Expanded(
                          child: Text(
                            'NYC Summer Trip 2025',
                            style: GoogleFonts.hankenGrotesk(
                              color: const Color(0xFFFFFFFF),
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),

                        const SizedBox(width: 8),

                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF006D33),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            'Susu Pool',
                            style: GoogleFonts.hankenGrotesk(
                              color: const Color(0xFF63FF94),
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 3),
                    Text(
                      r'Target Pot: $2,500.00 • 5 Members',
                      style: GoogleFonts.hankenGrotesk(
                        color: const Color(0xFFDADADA),
                        fontSize: 12,
                        //fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          width: 145,
                          padding: EdgeInsets.symmetric(
                            vertical: 12,
                            horizontal: 12,
                          ),
                          decoration: BoxDecoration(
                            color: Color(0x4DE2E2E2),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Cycle Payout',
                                style: GoogleFonts.hankenGrotesk(
                                  color: const Color(0xFFDADADA),
                                  fontSize: 12,
                                  //fontWeight: FontWeight.w700,
                                ),
                              ),
                              Text(
                                r'$500.00',
                                style: GoogleFonts.hankenGrotesk(
                                  color: const Color(0xFFFFFFFF),
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                'Bi-Weekly',
                                style: GoogleFonts.hankenGrotesk(
                                  color: const Color(0xFF63FF94),
                                  fontSize: 12,
                                  //fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          width: 145,
                          height: 88,
                          padding: EdgeInsets.symmetric(
                            vertical: 12,
                            horizontal: 12,
                          ),
                          decoration: BoxDecoration(
                            color: Color(0x4DE2E2E2),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Slots Assigned',
                                style: GoogleFonts.hankenGrotesk(
                                  color: const Color(0xFFDADADA),
                                  fontSize: 12,
                                  //fontWeight: FontWeight.w700,
                                ),
                              ),
                              Row(
                                children: [
                                  Text(
                                    '2',
                                    style: GoogleFonts.hankenGrotesk(
                                      color: const Color(0xFFFFFFFF),
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    '/ 5 ready',
                                    style: GoogleFonts.hankenGrotesk(
                                      color: const Color(0xFFDADADA),
                                      fontSize: 12,
                                      //fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(
                                width: 100,
                                child: LinearProgressIndicator(
                                  value: 0.6,
                                  color: const Color(0xFF63FF94),
                                  backgroundColor: const Color(0xFFFFFFFF),
                                  borderRadius: BorderRadius.circular(12),
                                  minHeight: 6,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 24),
                    //
                    //
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                      decoration: BoxDecoration(
                        color: Color(0x4DE2E2E2),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: scheduleoption(),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Member Roster (5)',
                          style: GoogleFonts.hankenGrotesk(
                            color: const Color(0xFFDADADA),
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          '3 Unassigned',
                          style: GoogleFonts.hankenGrotesk(
                            color: const Color(0xFFFAE500),
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        spacing: 10,
                        children: [
                          susumember(name: 'Alex (You)', image: 'images/border.png'),

                          susumember(name: 'Alex (You)', image: 'images/border.png'),
                          susumember(name: 'Alex (You)', image: 'images/border.png'),
                          susumember(name: 'Alex (You)', image: 'images/border.png'),
                          susumember(name: 'Alex (You)', image: 'images/border.png'),


                        ],
                      ),
                    )
                    //susumember(name: 'Sarah', image: 'images/border.png'),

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
