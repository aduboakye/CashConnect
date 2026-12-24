import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomsusuSchedule extends StatefulWidget {
  const CustomsusuSchedule({super.key});

  @override
  State<CustomsusuSchedule> createState() => _CustomsusuScheduleState();
}

class _CustomsusuScheduleState extends State<CustomsusuSchedule> {
  List<String> day = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
  bool Enable = true;

  int SchedulePaymentdayInt = 4;

  Widget SchedulePaymentday() {
    return Container(
      padding: EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Color(0xFFE8E8E8),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        spacing: 4,
        children: List.generate(day.length, (index) {
          final bool selected = SchedulePaymentdayInt == index;

          return Expanded(
            child: TextButton(
              onPressed: () {
                setState(() {
                  SchedulePaymentdayInt = index;
                });
              },
              style: TextButton.styleFrom(
                padding: EdgeInsets.zero,
                minimumSize: Size(0, 40),
                backgroundColor: selected
                    ? Color(0xFF006D33)
                    : Colors.transparent,
                foregroundColor: selected
                    ? Color(0xFFFFFFFF)
                    : Color(0xFF1A1C1C),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              child: Text(
                day[index],
                style: GoogleFonts.hankenGrotesk(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  bool isTap = false;
  int isSelectedInt = 1;
  List<String> scheduleday = [
    'Every 7d',
    'Every 14d (Active)',
    '1st & 15th',
    'Every 30d',
  ];
  Widget SchedulePaymentDays() {
    return Container(
      width: double.infinity,
      child: Wrap(
        runSpacing: 5,
        spacing: 10,
        alignment: WrapAlignment.start,
        crossAxisAlignment: WrapCrossAlignment.start,
        children: List.generate(scheduleday.length, (index) {
          final bool isSelected = isSelectedInt == index;
          return TextButton(
            onPressed: () {
              setState(() {
                isSelectedInt = index;
              });
            },
            style: TextButton.styleFrom(
              backgroundColor: isSelected
                  ? Color(0xFF2F3131)
                  : Color(0xFFEEEEEE),
              foregroundColor: isSelected
                  ? Color(0xFFFFFFFF)
                  : Color(0xFF1A1C1C),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            child: Text(
              scheduleday[index],
              style: GoogleFonts.hankenGrotesk(
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          );
        }),
      ),
    );
  }

  int selectedInt = 1;
  List<String> schedule = ['Day of Month', 'Custom Interval', 'Milestone Tied'];
  Widget SchedulePayment() {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 4, horizontal: 4),
      decoration: BoxDecoration(
        color: Color(0xFFE8E8E8),
        borderRadius: BorderRadiusGeometry.circular(8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(schedule.length, (index) {
          final bool selected = selectedInt == index;
          return TextButton(
            onPressed: () {
              setState(() {
                selectedInt = index;
              });
            },
            style: TextButton.styleFrom(
              backgroundColor: selected
                  ? Color(0xFFFFFFFF)
                  : Colors.transparent,
              foregroundColor: selected ? Color(0xFF3C4A3D) : Color(0xFF1A1C1C),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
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
                            padding: EdgeInsets.symmetric(
                              vertical: 4,
                              horizontal: 3,
                            ),
                            decoration: BoxDecoration(
                              color: Color(0xFF1B1B1B),
                              borderRadius: BorderRadiusGeometry.circular(4),
                            ),
                            child: IntrinsicHeight(
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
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
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(width: 4),
                                  SizedBox(
                                    child: VerticalDivider(
                                      color: Color(0x4DE2E2E2),
                                      thickness: 2,
                                      width: 2,
                                    ),
                                  ),
                                  SizedBox(width: 4),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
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
                                          fontWeight: FontWeight.bold,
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
                                  SizedBox(width: 4),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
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
                                          fontWeight: FontWeight.bold,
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
                          SizedBox(height: 12),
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
                          SizedBox(height: 2),
                          SizedBox(
                            height:
                                16, // gives the Stack a real height to center within
                            child: Stack(
                              alignment: Alignment
                                  .center, // centers BOTH children vertically
                              children: [
                                LinearProgressIndicator(
                                  value: 0.65,
                                  color: const Color(0xFF00D66B),
                                  backgroundColor: const Color(0xFFC6C6C6),
                                  minHeight: 8,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                Row(
                                  // plain Row, no Positioned
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: const [
                                    Icon(
                                      Icons.circle_outlined,
                                      size: 14,
                                      color: Color(0xFF2F3131),
                                    ),
                                    Icon(
                                      Icons.circle_outlined,
                                      size: 14,
                                      color: Color(0xFF2F3131),
                                    ),
                                    Icon(
                                      Icons.circle,
                                      size: 16,
                                      color: Color(0xFFFAE500),
                                    ),
                                    Icon(
                                      Icons.circle,
                                      size: 14,
                                      color: Colors.white,
                                    ),
                                    Icon(
                                      Icons.circle,
                                      size: 14,
                                      color: Colors.white,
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
              SizedBox(height: 24),
              Text(
                'CADENCE CALCULATION LOGIC',
                style: GoogleFonts.jetBrainsMono(
                  color: Color(0xFF3C4A3D),
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SchedulePayment(),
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
                          child: Row(
                            children: [
                              Container(
                                width: 32,
                                height: 32,
                                decoration: BoxDecoration(
                                  color: Color(0xFFE8E8E8),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Center(
                                  child: Icon(
                                    Icons.tune_outlined,
                                    color: Color(0xFF006D33),
                                    size: 15,
                                  ),
                                ),
                              ),
                              SizedBox(width: 4),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Disbursal Cadence',
                                    style: GoogleFonts.hankenGrotesk(
                                      color: Color(0xFF1A1C1C),
                                      fontSize: 17,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    'Time delta separating hands',
                                    style: GoogleFonts.hankenGrotesk(
                                      color: Color(0xFF3C4A3D),
                                      fontSize: 13,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(
                            vertical: 4,
                            horizontal: 10,
                          ),
                          decoration: BoxDecoration(
                            color: Color(0xFF006D33),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            '14 Days',
                            style: GoogleFonts.jetBrainsMono(
                              color: Color(0xFFFFFFFF),
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 8),
                    Divider(
                      color: Color(0xFFE8E8E8),
                      thickness: 8,
                      height: 10,
                      radius: BorderRadius.circular(12),
                    ),
                    SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '5d (Micro-pool)',
                          style: GoogleFonts.jetBrainsMono(
                            color: Color(0xFF3C4A3D),
                            fontSize: 11,
                          ),
                        ),
                        Text(
                          '14d Bi-Weekly',
                          style: GoogleFonts.jetBrainsMono(
                            color: Color(0xFF006D33),
                            fontSize: 11,
                          ),
                        ),
                        Text(
                          '30d Monthly',
                          style: GoogleFonts.jetBrainsMono(
                            color: Color(0xFF3C4A3D),
                            fontSize: 11,
                          ),
                        ),
                        Text(
                          '60d Max',
                          style: GoogleFonts.jetBrainsMono(
                            color: Color(0xFF3C4A3D),
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                    SchedulePaymentDays(),
                    SizedBox(height: 8),
                    Container(
                      padding: EdgeInsets.symmetric(
                        vertical: 10,
                        horizontal: 10,
                      ),
                      decoration: BoxDecoration(
                        color: Color(0xFFF3F3F4),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.info_outline,
                            color: Color(0xFFF006D33),
                            size: 20,
                          ),
                          SizedBox(width: 5),
                          Expanded(
                            child: Text.rich(
                              TextSpan(
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: Color(0xFF1A1C1C),
                                  height: 1.4,
                                ),
                                children: const [
                                  TextSpan(text: 'Debits trigger '),
                                  TextSpan(
                                    text: '48h prior (Wednesdays)',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  TextSpan(
                                    text:
                                        ' to ensure automated ACH clearing before ',
                                  ),
                                  TextSpan(
                                    text: 'Friday 9:00 AM',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  TextSpan(text: ' hand release.'),
                                ],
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
                padding: EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                decoration: BoxDecoration(
                  color: Color(0xFFFFFFFF),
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
                              Container(
                                width: 32,
                                height: 32,
                                decoration: BoxDecoration(
                                  color: Color(0xFFE8E8E8),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Center(
                                  child: Icon(
                                    Icons.calendar_month_outlined,
                                    color: Color(0xFF006D33),
                                    size: 15,
                                  ),
                                ),
                              ),
                              SizedBox(width: 8),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Execution Anchor & Day',
                                    style: GoogleFonts.hankenGrotesk(
                                      color: Color(0xFF1A1C1C),
                                      fontSize: 17,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    'Lock hand payouts to deterministic weekdays',
                                    style: GoogleFonts.hankenGrotesk(
                                      color: Color(0xFF3C4A3D),
                                      fontSize: 13,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap: () {
                            setState(() => isTap = false);
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              vertical: 8,
                              horizontal: 27.3,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(4),
                              color: isTap
                                  ? Color(0xFFE8E8E8)
                                  : Color(0xFF00D66B),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.event,
                                  size: 16,
                                  color: Color(0xFF3C4A3D),
                                ),
                                Text(
                                  'Day of Month',
                                  style: GoogleFonts.jetBrainsMono(
                                    color: Color(0xFF3C4A3D),
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        SizedBox(width: 5),

                        GestureDetector(
                          onTap: () {
                            setState(() => isTap = true);
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              vertical: 8,
                              horizontal: 27.3,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(4),
                              color: isTap
                                  ? Color(0xFF00D66B)
                                  : Color(0xFFE8E8E8),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.event,
                                  size: 16,
                                  color: Color(0xFF3C4A3D),
                                ),
                                Text(
                                  'Day of Month',
                                  style: GoogleFonts.jetBrainsMono(
                                    color: Color(0xFF3C4A3D),
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 8),
                    Text(
                      'PAYOUT WEEKDAY ANCHOR',
                      style: GoogleFonts.jetBrainsMono(
                        color: Color(0xFF3C4A3D),
                        fontSize: 11,
                      ),
                    ),
                    SizedBox(height: 8),
                    SchedulePaymentday(),
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(
                        'Auto-shift Weekend/Holidays',
                        style: GoogleFonts.hankenGrotesk(
                          color: Color(0xFF1A1C1C),
                          fontSize: 12,
                          fontWeight: FontWeight.w700
                        ),
                      ),
                      subtitle: Text(
                        'Moves execution to preceding federal banking day',
                        style: GoogleFonts.hankenGrotesk(
                            color: Color(0xFF3C4A3D),
                            fontSize: 12,
                        ),
                      ),
                      trailing: Switch(
                          activeTrackColor: Color(0xFF006D33),
                          activeThumbColor: Colors.white,
                          inactiveTrackColor: Color(0xFFE8E8E8),
                          inactiveThumbColor: Colors.white,
                          trackOutlineColor: WidgetStatePropertyAll(
                            Colors.transparent,
                          ),
                          value: Enable, onChanged: (value){
                        setState(() {
                          value =Enable;
                        });
                      }),
                    ),
                    Divider(
                      height: 1,
                      thickness: 1,
                    ),
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(
                        'Grace Period Auto-Extension',
                        style: GoogleFonts.hankenGrotesk(
                            color: Color(0xFF1A1C1C),
                            fontSize: 12,
                            fontWeight: FontWeight.w700
                        ),
                      ),
                      subtitle: Text(
                        'Grants 24h remediation buffer prior to penalty swap',
                        style: GoogleFonts.hankenGrotesk(
                          color: Color(0xFF3C4A3D),
                          fontSize: 12,
                        ),
                      ),
                      trailing: Switch(
                          activeTrackColor: Color(0xFF006D33),
                          activeThumbColor: Colors.white,
                          inactiveTrackColor: Color(0xFFE8E8E8),
                          inactiveThumbColor: Colors.white,
                          trackOutlineColor: WidgetStatePropertyAll(
                            Colors.transparent,
                          ),
                          value: Enable, onChanged: (value){
                        setState(() {
                          value =Enable;
                        });
                      }),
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
