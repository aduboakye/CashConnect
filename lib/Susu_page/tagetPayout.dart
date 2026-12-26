import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:table_calendar/table_calendar.dart';

class Tagetpayout extends StatefulWidget {
  const Tagetpayout({super.key});

  @override
  State<Tagetpayout> createState() => _TagetpayoutState();
}

class _TagetpayoutState extends State<Tagetpayout> {
  DateTime focusedDay = DateTime.now();
  DateTime selectedDay = DateTime.now();

  Widget calendar() {
    return TableCalendar(
      firstDay: DateTime(2020),
      lastDay: DateTime(2100),
      focusedDay: focusedDay,

      rowHeight: 42,
      daysOfWeekHeight: 28,

      selectedDayPredicate: (day) {
        return isSameDay(selectedDay, day);
      },

      onDaySelected: (selected, focused) {
        setState(() {
          selectedDay = selected;
          focusedDay = focused;
        });
      },

      onPageChanged: (focused) {
        focusedDay = focused;
      },

      headerStyle: HeaderStyle(
        titleCentered: true,
        formatButtonVisible: false,

        titleTextStyle: GoogleFonts.hankenGrotesk(
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),

        leftChevronIcon: const Icon(
          Icons.chevron_left,
          color: Color(0xFF3C4A3D),
        ),

        rightChevronIcon: const Icon(
          Icons.chevron_right,
          color: Color(0xFF3C4A3D),
        ),
      ),

      calendarStyle: CalendarStyle(
        outsideDaysVisible: false,
        cellMargin: const EdgeInsets.all(4),

        selectedDecoration: BoxDecoration(
          color: const Color(0xFF006D33),
          borderRadius: BorderRadius.circular(6),
          shape: BoxShape.rectangle,
        ),

        selectedTextStyle: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),

        todayDecoration: BoxDecoration(
          color: const Color(0xFFE2E2E2),
          borderRadius: BorderRadius.circular(6),
          shape: BoxShape.rectangle,
        ),

        todayTextStyle: const TextStyle(color: Color(0xFF1A1C1C)),

        defaultTextStyle: GoogleFonts.hankenGrotesk(
          fontSize: 14,
          color: const Color(0xFF1A1C1C),
        ),

        weekendTextStyle: GoogleFonts.hankenGrotesk(
          fontSize: 14,
          color: const Color(0xFF1A1C1C),
        ),
      ),
    );
  }

  List<String> schedule = [
    '2 Weeks (Nov 15)',
    '1 Month (Nov 30)',
    '2 Months (Dec 31)',
  ];
  int selectedInt = 0;
  Widget scheduleDays() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      spacing: 10,
      children: List.generate(schedule.length, (index) {
        final bool isSelected = selectedInt == index;
        return TextButton(
          onPressed: () {
            setState(() {
              selectedInt = index;
            });
          },
          style: TextButton.styleFrom(
            foregroundColor: isSelected ? Color(0xFFF0F1F1) : Color(0xFF5E5E5E),
            backgroundColor: isSelected ? Color(0xFF2F3131) : Color(0xFFF3F3F4),
          ),
          child: Text(
            schedule[index],
            style: GoogleFonts.hankenGrotesk(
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
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.close, color: Color(0xFF1A1C1C)),
        ),
        centerTitle: false,
        title: Text(
          'Target Payout Date',
          style: GoogleFonts.hankenGrotesk(
            color: Color(0xFF1A1C1C),
            fontWeight: FontWeight.w700,
            fontSize: 20,
          ),
        ),
        actionsPadding: EdgeInsets.symmetric(horizontal: 20),
        actions: [
          Container(
            width: 35,
            height: 35,
            decoration: BoxDecoration(
              color: Color(0xFF006D33),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: IconButton(
                onPressed: () {},
                icon: Icon(
                  Icons.person_outline,
                  color: Color(0xFFFFFFFF),
                  size: 20,
                ),
              ),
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
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 24,
                              height: 24,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Color(0xFF7ABC98),
                              ),
                              child: Icon(
                                Icons.calendar_today,
                                color: Color(0xFF006D33),
                                size: 15,
                              ),
                            ),
                            SizedBox(width: 6),
                            Text(
                              'STEP 2 OF 4 • POOL SETUP',
                              style: GoogleFonts.hankenGrotesk(
                                color: Color(0xFF006D33),
                                fontWeight: FontWeight.w700,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                        Text(
                          'Select Target \nPayout Date',
                          style: GoogleFonts.hankenGrotesk(
                            color: Color(0xFF1A1C1C),
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'Set the estimated \ncollection \ncompletion date when pool funds \ndisburse to the organizer or member.',
                          style: GoogleFonts.hankenGrotesk(
                            color: Color(0xFF5E5E5E),
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ),

                  Container(
                    width: 25,
                    height: 36,
                    decoration: BoxDecoration(
                      color: Color(0xFFF3F3F4),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: IconButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        padding: EdgeInsets.zero,
                        icon: Icon(
                          Icons.close,
                          color: Color(0xFF1A1C1C),
                          size: 16,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12),
              Container(
                padding: EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                decoration: BoxDecoration(
                  color: Color(0xFF2F3131),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '🌴NYC Summer Trip 2025',
                          style: GoogleFonts.hankenGrotesk(
                            color: Color(0xFFF0F1F1),
                            fontWeight: FontWeight.w700,
                            fontSize: 16,
                          ),
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(
                            vertical: 2,
                            horizontal: 8,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(4),
                            color: Color(0xFF518060),
                          ),
                          child: Text(
                            '\$2,500.00 Pot',
                            style: GoogleFonts.jetBrainsMono(
                              fontSize: 14,
                              color: Color(0xFF63FF94),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(
                          Icons.swap_horiz_outlined,
                          color: Color(0xFFFAE500),
                        ),
                        SizedBox(width: 5),
                        Text(
                          'Bi-Weekly Cadence • 5 Members',
                          style: GoogleFonts.hankenGrotesk(
                            color: Color(0xFFC6C6C6),
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    Container(
                      width: 150,
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: Color(0x4DE2E2E2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.circle,
                            size: 10,
                            color: Color(0xFF00D66B),
                          ),
                          SizedBox(width: 5),
                          Text(
                            'Est. 5 cycles needed',
                            style: GoogleFonts.hankenGrotesk(
                              color: Color(0xFFF0F1F1),
                              fontWeight: FontWeight.w700,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Material(
                    color: Color(0xFFF3F3F4),
                    borderRadius: BorderRadius.circular(8),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(8),
                      onTap: () {},
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          vertical: 6,
                          horizontal: 12,
                        ),
                        child: Row(
                          children: [
                            Text(
                              'November 2024',
                              style: GoogleFonts.hankenGrotesk(
                                color: Color(0xFF1A1C1C),
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Icon(
                              Icons.keyboard_arrow_down,
                              color: Color(0xFF5E5E5E),
                              size: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: Color(0xFFF3F3F4),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Center(
                          child: Text(
                            '<',
                            style: GoogleFonts.hankenGrotesk(
                              color: Color(0xFF1A1C1C),
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 7),
                      Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: Color(0xFFF3F3F4),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Center(
                          child: Text(
                            '>',
                            style: GoogleFonts.hankenGrotesk(
                              color: Color(0xFF1A1C1C),
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 5),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: scheduleDays(),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                decoration: BoxDecoration(
                  color: Color(0xFFF3F3F4),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  children: [
                    calendar(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TextButton.icon(
                          onPressed: null,
                          icon: Icon(
                            Icons.circle,
                            size: 10,
                            color: Color(0xFF00D66B),
                          ),
                          label: Text(
                            'Member Auto-Debit',
                            style: GoogleFonts.hankenGrotesk(
                              color: Color(0xFF5E5E5E),
                              fontSize: 11,
                            ),
                          ),
                        ),
                        TextButton.icon(
                          onPressed: null,
                          icon: Icon(
                            Icons.circle,
                            size: 10,
                            color: Color(0xFFFAE500),
                          ),
                          label: Text(
                            'Today',
                            style: GoogleFonts.hankenGrotesk(
                              color: Color(0xFF5E5E5E),
                              fontSize: 11,
                            ),
                          ),
                        ),
                        TextButton.icon(
                          onPressed: null,
                          icon: Icon(
                            Icons.circle,
                            size: 10,
                            color: Color(0xFF2F3131),
                          ),
                          label: Text(
                            'Disbursement',
                            style: GoogleFonts.hankenGrotesk(
                              color: Color(0xFF5E5E5E),
                              fontSize: 11,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 12),
              Container(
                padding: EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                decoration: BoxDecoration(
                  color: Color(0xFFF3F3F4),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    'TARGET DISBURSEMENT',
                                    style: GoogleFonts.hankenGrotesk(
                                      color: Color(0xFF5E5E5E),
                                      fontWeight: FontWeight.w700,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                              Text(
                                'Saturday, Nov 30,\n2024',
                                style: GoogleFonts.hankenGrotesk(
                                  color: Color(0xFF1A1C1C),
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),

                        Container(
                          padding: EdgeInsets.symmetric(
                            vertical: 10,
                            horizontal: 10,
                          ),
                          decoration: BoxDecoration(
                            color: Color(0xFF83BD92),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            '23 days \nleft',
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
                      padding: EdgeInsets.symmetric(
                        vertical: 10,
                        horizontal: 10,
                      ),
                      decoration: BoxDecoration(
                        color: Color(0xFFFFFFFF),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: Container(
                          width: 28,
                          height: 28,
                          decoration: BoxDecoration(
                            color: Color(0xFFEEEEEE),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Center(
                            child: Icon(
                              Icons.payments_rounded,
                              color: Color(0xFF006D33),
                              size: 16,
                            ),
                          ),
                        ),
                        title: Text(
                          '2 debits per member',
                          style: GoogleFonts.hankenGrotesk(
                            color: Color(0xFF1A1C1C),
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        subtitle: Text(
                          '\$250.00/cycle to reach target',
                          style: GoogleFonts.hankenGrotesk(
                            color: Color(0xFF5E5E5E),
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        trailing: Icon(
                          Icons.arrow_forward_ios,
                          color: Color(0xFF1A1C1C),
                          size: 15,
                        ),
                      ),
                    ),
                    SizedBox(height: 12),
                    Container(
                      padding: EdgeInsets.symmetric(
                        vertical: 10,
                        horizontal: 10,
                      ),
                      decoration: BoxDecoration(
                        color: Color(0xFFD0ECE6),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: Icon(
                          Icons.verified_user,
                          color: Color(0xFF006D33),
                        ),
                        title: Text.rich(
                          TextSpan(
                            style: GoogleFonts.hankenGrotesk(
                              fontSize: 14,
                              color: Color(
                                0xFF5E5E5E,
                              ), // base color for the rest
                              height: 1.4,
                            ),
                            children: [
                              TextSpan(
                                text: 'Escrow Auto-Lock: ',
                                style: TextStyle(
                                  color: Color(0xFF006D33),
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              TextSpan(
                                text:
                                    'Funds lock 24 hours prior on Nov 29 at 11:59 PM to guarantee ACH clearing and instant payout.',
                                style: GoogleFonts.hankenGrotesk(
                                  color: Color(0xFF1A1C1C),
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
              ),
              SizedBox(height: 12,),
              ElevatedButton.icon(
                onPressed: () {

                },
                style: ElevatedButton.styleFrom(
                  fixedSize: const Size(348, 60),
                  backgroundColor: const Color(0xFFFAE500),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                iconAlignment: IconAlignment.end,
                icon: const Icon(
                  Icons.arrow_forward,
                  size: 20,
                  color: Color(0xFF1A1C1C),
                ),
                label: Text(
                  'Set Target Date',
                  style: GoogleFonts.hankenGrotesk(
                    fontSize: 20,
                    color: const Color(0xFF1F1C00),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SizedBox(height: 8,),
              Center(
                child: TextButton(
                  onPressed: () {
                  },

                  child:  Text(
                    'Cancel & Return to Overview',
                    style: GoogleFonts.hankenGrotesk(
                      fontSize: 16,
                      color: const Color(0xFF5E5E5E),
                    ),
                  ),
                ),
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.lock_outline,color: const Color(0xFF5E5E5E)),
                  SizedBox(width: 4,),
                  Expanded(
                    child: Text(
                      textAlign: TextAlign.center,
                      '256-Bit Bank-Grade Escrow • Flexible Rescheduling Anytime',
                      style: GoogleFonts.hankenGrotesk(
                        fontSize: 16,
                        color: const Color(0xFF5E5E5E),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
