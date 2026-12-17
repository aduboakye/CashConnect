import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:table_calendar/table_calendar.dart';

class Customschedulepayment extends StatefulWidget {
  const Customschedulepayment({super.key});

  @override
  State<Customschedulepayment> createState() => _CustomschedulepaymentState();
}

class _CustomschedulepaymentState extends State<Customschedulepayment> {
  int isScheduleduration = 0;
  List<String> Scheduleduration = [
    'Until Canceled',
    'After N Runs',
    'End Date',
  ];
  Widget Scheduledurationdecision() {
    return Row(
      spacing: 10,
      mainAxisAlignment: MainAxisAlignment.start,
      children: List.generate(Scheduleduration.length, (index) {
        final bool isSelected = isScheduleduration == index;
        final Scheduledurationoptions = Scheduleduration[index];
        return TextButton(
          onPressed: () {},
          style: TextButton.styleFrom(
            backgroundColor: isSelected ? Color(0xFF7EDDBF) : Color(0xFFFFFFFF),
            minimumSize: Size.zero,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(4),
            ),
          ),
          child: Text(
            Scheduledurationoptions,
            style: GoogleFonts.hankenGrotesk(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: isSelected ? Color(0xFF006D33) : Color(0xFF1A1C1C),
            ),
          ),
        );
      }),
    );
  }

  bool isEnable = true;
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

  int isScheduledaysindex = 0;
  List<String> scheduledays = [
    '1st of Month',
    '15th of Month',
    'Last Day',
    'Payday (Bi-weekly)',
  ];
  Widget scheduledecisons() {
    return Row(
      spacing: 10,
      mainAxisAlignment: MainAxisAlignment.start,
      children: List.generate(scheduledays.length, (index) {
        final bool isSelected = isScheduledaysindex == index;
        final Scheduleplansoptions = scheduledays[index];
        return TextButton(
          onPressed: () {},
          style: TextButton.styleFrom(
            backgroundColor: isSelected ? Color(0xFF006D33) : Color(0xFFFFFFFF),
            minimumSize: Size.zero,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(12),
            ),
          ),
          child: Text(
            Scheduleplansoptions,
            style: GoogleFonts.hankenGrotesk(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: isSelected ? Color(0xFFFFFFFF) : Color(0xFF1A1C1C),
            ),
          ),
        );
      }),
    );
  }

  int isSelectedindex = 0;
  List<String> scheduledate = ['Specific Day', 'Weekday Pattern'];
  Widget scheduleplans() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: List.generate(scheduledate.length, (index) {
        final bool isSelected = isSelectedindex == index;
        final Scheduleplansoptions = scheduledate[index];
        return TextButton(
          onPressed: () {},
          style: TextButton.styleFrom(
            backgroundColor: isSelected
                ? Color(0xFFFFFFFF)
                : Colors.transparent,
            minimumSize: Size.zero,
            shape: RoundedRectangleBorder(),
          ),
          child: Text(
            Scheduleplansoptions,
            style: GoogleFonts.hankenGrotesk(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: isSelected ? Color(0xFF1A1C1C) : Color(0xFF5E5E5E),
            ),
          ),
        );
      }),
    );
  }

  List<String> schedule = ['Days', 'Weeks', 'Quarters', 'Months'];

  int selectedindex = 0;
  Widget scheduleoption() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(schedule.length, (index) {
        final bool isSelected = selectedindex == index;
        final text = schedule[index];
        return TextButton(
          onPressed: () {},
          style: TextButton.styleFrom(
            backgroundColor: isSelected ? Color(0xFF006D33) : Color(0xFFFFFFFF),
            minimumSize: Size.zero,
            shape: RoundedRectangleBorder(),
          ),
          child: Text(
            text,
            style: GoogleFonts.hankenGrotesk(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: isSelected ? Color(0xFFFFFFFF) : Color(0xFF1A1C1C),
            ),
          ),
        );
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsetsGeometry.symmetric(horizontal: 20, vertical: 65),
          child: Column(
            mainAxisSize: MainAxisSize.min,

            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Custom Schedule',
                    style: GoogleFonts.hankenGrotesk(
                      color: Color(0xFF1A1C1C),
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Container(
                    child: Row(
                      children: [
                        IconButton(onPressed: () {
                          Navigator.pop(context);
                        }, icon: Icon(Icons.close)),
                        Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: Color(0xFF006D33),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            Icons.person_outline,
                            color: Color(0xFFFFFFFF),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: EdgeInsetsGeometry.symmetric(
                      horizontal: 12,
                      vertical: 2,
                    ),

                    decoration: BoxDecoration(
                      color: Color(0xFF81DAA7),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.tune_outlined),
                        Text(
                          'BESPOKE CADENCE',
                          style: GoogleFonts.hankenGrotesk(
                            color: Color(0xFF006D33),
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    'Step 2 of 2',
                    style: GoogleFonts.jetBrainsMono(
                      color: Color(0xFF5E5E5E),
                      fontSize: 14,
                      //fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 7),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: Alignment.topRight,
                    stops: [0.0, 1.0],
                    radius: 0.5,
                    colors: [Color(0xFF096529), Color(0xFF2F3131)],
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              color: Color(0xFF006D33),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              Icons.apartment_outlined,
                              color: Color(0xFF63FF94),
                            ),
                          ),

                          SizedBox(width: 12),

                          Expanded(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Target Purpose',
                                  style: GoogleFonts.hankenGrotesk(
                                    color: Color(0xFFE2E2E2),
                                    fontSize: 12,
                                  ),
                                ),

                                Text(
                                  'Apartment 4B Rent Share',
                                  style: GoogleFonts.hankenGrotesk(
                                    color: Color(0xFFE2E2E2),
                                    fontSize: 20,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),

                                Text(
                                  'Sarah Jenkins & Roommates',
                                  style: GoogleFonts.jetBrainsMono(
                                    color: Color(0xFFE2E2E2),
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          SizedBox(width: 12),

                          Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                'Amount',
                                style: GoogleFonts.hankenGrotesk(
                                  color: Color(0xFFE2E2E2),
                                  fontSize: 12,
                                ),
                              ),

                              Text(
                                '\$450.00',
                                style: GoogleFonts.hankenGrotesk(
                                  color: Color(0xFF63FF94),
                                  fontSize: 20,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),

                              Text(
                                '/ cycle',
                                style: GoogleFonts.hankenGrotesk(
                                  color: Color(0xFFC6C6C6),
                                  fontSize: 12,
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
                padding: EdgeInsetsGeometry.symmetric(
                  vertical: 8,
                  horizontal: 8,
                ),
                decoration: BoxDecoration(
                  color: Color(0xFFF3F3F4),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  children: [
                    ListTile(
                      title: Text(
                        'Repeat Every',
                        style: GoogleFonts.hankenGrotesk(
                          color: Color(0xFF1A1C1C),
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      subtitle: Text(
                        'Define your custom execution interval',
                        style: GoogleFonts.hankenGrotesk(
                          color: Color(0xFF5E5E5E),
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      trailing: Icon(Icons.schedule, color: Color(0xFF006D33)),
                    ),
                    Container(
                      padding: EdgeInsetsGeometry.symmetric(
                        horizontal: 12,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: Color(0xFFFFFFFF),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            child: Row(
                              children: [
                                Container(
                                  width: 32,
                                  height: 32,
                                  decoration: BoxDecoration(
                                    color: Color(0xFFEEEEEE),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Icon(
                                    Icons.remove,
                                    color: Color(0xFF61A1C1C),
                                  ),
                                ),
                                SizedBox(width: 8),
                                Text(
                                  '3',
                                  style: GoogleFonts.hankenGrotesk(
                                    color: Color(0xFF1A1C1C),
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(width: 8),

                                Container(
                                  width: 32,
                                  height: 32,
                                  decoration: BoxDecoration(
                                    color: Color(0xFFEEEEEE),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Icon(
                                    Icons.add,
                                    color: Color(0xFF1A1C1C),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                'MONTHS',
                                style: GoogleFonts.jetBrainsMono(
                                  color: Color(0xFF006D33),
                                  fontSize: 14,
                                ),
                              ),
                              Text(
                                'Quarterly cadence',
                                style: GoogleFonts.hankenGrotesk(
                                  color: Color(0xFF5E5E5E),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    scheduleoption(),
                    Container(
                      padding: EdgeInsetsGeometry.symmetric(
                        horizontal: 12,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: Color(0xFF7EDDBF),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.bolt_outlined, color: Color(0xFF006D33)),
                          Expanded(
                            child: Text(
                              'Repeats every 3 months on selected execution days',
                              style: GoogleFonts.hankenGrotesk(
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF1A1C1C),
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                decoration: BoxDecoration(
                  color: Color(0xFFF3F3F4),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Execution Day',
                          style: GoogleFonts.hankenGrotesk(
                            color: Color(0xFF1A1C1C),
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          'Day 15 Selected',
                          style: GoogleFonts.jetBrainsMono(
                            color: Color(0xFF006D33),
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 12),
                    scheduleplans(),
                    SizedBox(height: 12),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: scheduledecisons(),
                    ),
                    SizedBox(height: 12),
                    calendar(),
                  ],
                ),
              ),
              SizedBox(height: 10),
              Container(
                padding: EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                decoration: BoxDecoration(
                  color: Color(0xFFF3F3F4),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Execution Guardrails',
                      style: GoogleFonts.hankenGrotesk(
                        color: Color(0xFF1A1C1C),
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 12),
                    Container(
                      padding: EdgeInsets.symmetric(
                        vertical: 12,
                        horizontal: 12,
                      ),
                      decoration: BoxDecoration(
                        color: Color(0xFFFFFFFF),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        children: [
                          ListTile(
                            title: Text(
                              'Auto-shift Weekends & Holidays',
                              style: GoogleFonts.hankenGrotesk(
                                color: Color(0xFF1A1C1C),
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            subtitle: Text(
                              'Dispatches on preceding business day if date falls on non-clearing bank days',
                              style: GoogleFonts.hankenGrotesk(
                                color: Color(0xFF5E5E5E),
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            trailing: Switch(
                              value: isEnable,
                              activeThumbColor: Colors.white,
                              activeTrackColor: const Color(0xFF006D33),
                              inactiveThumbColor: Colors.white,
                              inactiveTrackColor: const Color(0xFFE2E2E2),
                              onChanged: (value) {
                                setState(() {
                                  isEnable = value;
                                });
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 12),
                    Container(
                      padding: EdgeInsets.symmetric(
                        vertical: 12,
                        horizontal: 12,
                      ),
                      decoration: BoxDecoration(
                        color: Color(0xFFFFFFFF),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Schedule Duration',
                                style: GoogleFonts.hankenGrotesk(
                                  color: Color(0xFF1A1C1C),
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              Text(
                                'Until Canceled',
                                style: GoogleFonts.jetBrainsMono(
                                  color: Color(0xFF006D33),
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                          Scheduledurationdecision(),
                        ],
                      ),
                    ),
                    SizedBox(height: 12),
                    Container(
                      padding: EdgeInsets.symmetric(
                        vertical: 12,
                        horizontal: 12,
                      ),
                      decoration: BoxDecoration(
                        color: Color(0xFFFFFFFF),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        children: [
                          ListTile(
                            title: Text(
                              'Advance Notification',
                              style: GoogleFonts.hankenGrotesk(
                                color: Color(0xFF1A1C1C),
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            subtitle: Text(
                              'Send push & SMS ping 48h prior with 1-tap skip or pause',
                              style: GoogleFonts.hankenGrotesk(
                                color: Color(0xFF5E5E5E),
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            trailing: Switch(
                              value: isEnable,
                              activeThumbColor: Colors.white,
                              activeTrackColor: const Color(0xFF006D33),
                              inactiveThumbColor: Colors.white,
                              inactiveTrackColor: const Color(0xFFE2E2E2),
                              onChanged: (value) {
                                setState(() {
                                  isEnable = value;
                                });
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                decoration: BoxDecoration(
                  color: Color(0xFFF3F3F4),
                  borderRadius: BorderRadius.circular(8),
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
                              Icon(Icons.trending_up, color: Color(0xFF006D33)),
                              Text(
                                'Timeline Projection',
                                style: GoogleFonts.hankenGrotesk(
                                  color: Color(0xFF1A1C1C),
                                  fontWeight: FontWeight.w700,
                                  fontSize: 20,
                                ),
                              ),

                            ],
                          ),
                        ),
                        Text(
                          'Next 3 Runs',
                          style: GoogleFonts.jetBrainsMono(
                            color: Color(0xFF5E5E5E),
                            //fontWeight: FontWeight.w700,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 12,),
                    Container(

                      padding: EdgeInsets.symmetric(horizontal: 12,vertical: 12),
                      decoration: BoxDecoration(
                        color: Color(0xFFFFFFFF),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child:ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: Container(
                          width: 30,
                          height: 30,
                          decoration: BoxDecoration(
                            color: Color(0xFF6C8F76),
                            shape: BoxShape.circle
                          ),
                          child: Center(
                            child: Text(
                              '1',
                              style: GoogleFonts.jetBrainsMono(
                                color: Color(0xFF1A1C1C),
                                fontWeight: FontWeight.w700,
                                fontSize: 20,
                              ),
                            ),
                          ),
                        ),
                        title: Text(
                          'Dec 15, 2024',
                          style: GoogleFonts.hankenGrotesk(
                            color: Color(0xFF1A1C1C),
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        subtitle: Text(
                          'First scheduled execution',
                          style: GoogleFonts.hankenGrotesk(
                            color: Color(0xFF5E5E5E),
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        trailing: Text(
                          '-\$450.00',
                          style: GoogleFonts.jetBrainsMono(
                            color: Color(0xFF006D33),
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 8,),
                    Container(

                      padding: EdgeInsets.symmetric(horizontal: 12,vertical: 12),
                      decoration: BoxDecoration(
                        color: Color(0xFFFFFFFF),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child:ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: Container(
                          width: 30,
                          height: 30,
                          decoration: BoxDecoration(
                              color: Color(0xFFEEEEEE),
                              shape: BoxShape.circle
                          ),
                          child: Center(
                            child: Text(
                              '2',
                              style: GoogleFonts.jetBrainsMono(
                                color: Color(0xFF1A1C1C),
                                fontWeight: FontWeight.w700,
                                fontSize: 20,
                              ),
                            ),
                          ),
                        ),
                        title: Text(
                          'Mar 15, 2025',
                          style: GoogleFonts.hankenGrotesk(
                            color: Color(0xFF1A1C1C),
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        subtitle: Text(
                          'Cycle 2 • In 3 months',
                          style: GoogleFonts.hankenGrotesk(
                            color: Color(0xFF5E5E5E),
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        trailing: Text(
                          '-\$450.00',
                          style: GoogleFonts.jetBrainsMono(
                            color: Color(0xFF1A1C1C),
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 8,),
                    Container(

                      padding: EdgeInsets.symmetric(horizontal: 12,vertical: 12),
                      decoration: BoxDecoration(
                        color: Color(0xFFFFFFFF),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child:ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: Container(
                          width: 30,
                          height: 30,
                          decoration: BoxDecoration(
                              color: Color(0xFFEEEEEE),
                              shape: BoxShape.circle
                          ),
                          child: Center(
                            child: Text(
                              '3',
                              style: GoogleFonts.jetBrainsMono(
                                color: Color(0xFF1A1C1C),
                                fontWeight: FontWeight.w700,
                                fontSize: 20,
                              ),
                            ),
                          ),
                        ),
                        title: Text(
                          'Jun 15, 2025',
                          style: GoogleFonts.hankenGrotesk(
                            color: Color(0xFF1A1C1C),
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        subtitle: Text(
                          'Cycle 3 • In 6 months',
                          style: GoogleFonts.hankenGrotesk(
                            color: Color(0xFF5E5E5E),
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        trailing: Text(
                          '-\$450.00',
                          style: GoogleFonts.jetBrainsMono(
                            color: Color(0xFF1A1C1C),
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),
              SizedBox(height: 5,),
              Row(
                children: [
                  Icon(Icons.verified_user_outlined,color: Color(0xFF006D33),),
                  Expanded(
                    child: Text(
                      textAlign: TextAlign.center,
                      '256-bit Encrypted Escrow • Cancel or pause anytime with zero fee',
                      style: GoogleFonts.jetBrainsMono(
                        color: Color(0xFF5E5E5E),
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
