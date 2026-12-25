import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

class Managemembers extends StatefulWidget {
  const Managemembers({super.key});

  @override
  State<Managemembers> createState() => _ManagemembersState();
}

class _ManagemembersState extends State<Managemembers> {
  List<String> dashboardnames = [
    'All (5)',
    'Joined (4)',
    'Pending (1)',
    'Admin / Host',
  ];
  int selectedInt = 0;
  Widget Dashboard() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(dashboardnames.length, (index) {
        final bool selected = selectedInt == index;
        return TextButton(
          onPressed: () {
            setState(() {
              selectedInt = index;
            });
          },
          style: TextButton.styleFrom(
            backgroundColor: selected ? Color(0xFF1A1C1C) : Color(0xFFFEEEEEE),
            foregroundColor: selected ? Color(0xFFF0F1F1) : Color(0xFF1A1C1C),
          ),
          child: Text(
            dashboardnames[index],
            style: GoogleFonts.hankenGrotesk(
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
        );
      }),
    );
  }

  Widget Memember({
    required String image,
    required String name,
    required String subname,
    required String bankname,
    required String descriptionName,
    required String payoutOrder,
    required String payoutDue,
    required String numbers,
    required IconData icon,
    Color? color,
    Color? descriptionNamecolor,
    bool choose = false,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 24, horizontal: 24),
      decoration: BoxDecoration(
        color: Color(0xFFFFFFFF),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(image, width: 48, height: 48),
                  ),
                  Positioned(
                    right: -3,
                    bottom: -5,
                    child: Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        color: Color(0xFF006D33),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(icon, size: 8.50, color: Colors.white),
                    ),
                  ),
                ],
              ),

              SizedBox(width: 4),

              Expanded(
                // Main correction
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.hankenGrotesk(
                        color: Color(0xFF1A1C1C),
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                      ),
                    ),

                    Container(
                      width: 55,
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: Color(0xFF00D66B),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        'Joined',
                        style: GoogleFonts.hankenGrotesk(
                          color: Color(0xFF005627),
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),

                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            subname,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.jetBrainsMono(
                              color: Color(0xFF5E5E5E),
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                        ),

                        SizedBox(width: 4),

                        Icon(Icons.circle, size: 8, color: Color(0xFF5E5E5E)),

                        SizedBox(width: 4),

                        Expanded(
                          flex: 2,
                          child: Text(
                            bankname,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.jetBrainsMono(
                              color: color ?? Color(0xFF5E5E5E),
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              SizedBox(width: 10),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '\$500',
                    style: GoogleFonts.jetBrainsMono(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1A1C1C),
                    ),
                  ),
                  Text(
                    descriptionName,
                    style: GoogleFonts.hankenGrotesk(
                      fontSize: 12,
                      color: Color(0xFF006D33),
                    ),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 5),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 5),
            decoration: BoxDecoration(
              color: Color(0xFFF3F3F4),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  height: 24,
                  width: 24,
                  decoration: BoxDecoration(
                    color: Color(0xFFE2E2E2),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      numbers,
                      style: GoogleFonts.hankenGrotesk(
                        color: Color(0xFF1A1C1C),
                        fontWeight: FontWeight.w700,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      payoutOrder,
                      style: GoogleFonts.hankenGrotesk(
                        color: Color(0xFF5E5E5E),
                        fontSize: 11,
                      ),
                    ),
                    Text(
                      payoutDue,
                      style: GoogleFonts.hankenGrotesk(
                        color: Color(0xFF5E5E5E),
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: Color(0xFFEEEEEE),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Center(
                    child: Icon(
                      Icons.more_vert_rounded,
                      color: Color(0xFF5E5E5E),
                    ),
                  ),
                ),
                Material(
                  color: Color(0xFFFFDAD6),
                  borderRadius: BorderRadius.circular(4),
                  child: InkWell(
                    onTap: () {},
                    borderRadius: BorderRadius.circular(4),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: 6,
                        horizontal: 16,
                      ),
                      child: Center(
                        child: Row(
                          children: [
                            Icon(
                              Icons.person_remove_alt_1_outlined,
                              color: Color(0xFFBA1A1A),
                              size: 15,
                            ),
                            SizedBox(width: 4),
                            Text(
                              'Remove',
                              style: GoogleFonts.hankenGrotesk(
                                color: Color(0xFFBA1A1A),
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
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
          icon: Icon(Icons.arrow_back, color: Color(0xFF1A1C1C)),
        ),
        centerTitle: false,
        title: Text(
          'Manage Members',
          style: GoogleFonts.hankenGrotesk(
            fontSize: 20,
            color: Color(0xFF1A1C1C),
            fontWeight: FontWeight.w700,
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
            children: [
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
                        vertical: 24,
                        horizontal: 24,
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              TextButton.icon(
                                onPressed: null,
                                style: TextButton.styleFrom(
                                  backgroundColor: Color(0xFF63FF94),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadiusGeometry.circular(
                                      12,
                                    ),
                                  ),
                                ),
                                icon: Icon(
                                  Icons.groups,
                                  color: Color(0xFF00210B),
                                ),
                                label: Text(
                                  'Susu Round\n#4',
                                  style: GoogleFonts.hankenGrotesk(
                                    color: Color(0xFF00210B),
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              TextButton(
                                onPressed: null,
                                style: TextButton.styleFrom(
                                  backgroundColor: Color(0x4DE2E2E2),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadiusGeometry.circular(
                                      12,
                                    ),
                                  ),
                                ),
                                child: Text(
                                  'Cycle\n2025',
                                  style: GoogleFonts.hankenGrotesk(
                                    color: Color(0xFFF0F1F1),
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              TextButton.icon(
                                onPressed: null,
                                style: TextButton.styleFrom(
                                  backgroundColor: Color(0xFF006D33),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadiusGeometry.circular(
                                      12,
                                    ),
                                  ),
                                ),
                                icon: Icon(
                                  Icons.link,
                                  color: Color(0xFFFFFFFF),
                                ),
                                label: Text(
                                  'Copy\nLink',
                                  style: GoogleFonts.hankenGrotesk(
                                    color: Color(0xFFFFFFFF),
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'NYC SUMMER TRIP 2025',
                                style: GoogleFonts.hankenGrotesk(
                                  color: Color(0xFFE2E2E2),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              Text(
                                '\$500.00',
                                style: GoogleFonts.jetBrainsMono(
                                  color: Color(0xFF63FF94),
                                  fontSize: 14,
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
                                  crossAxisAlignment:
                                      CrossAxisAlignment.baseline,
                                  textBaseline: TextBaseline.alphabetic,
                                  children: [
                                    Text(
                                      '\$2,500.00',
                                      style: GoogleFonts.hankenGrotesk(
                                        color: Color(0xFFFFFFFF),
                                        fontWeight: FontWeight.w900,
                                        fontSize: 24,
                                      ),
                                    ),
                                    SizedBox(width: 4),
                                    Text(
                                      'Target Pot',
                                      style: GoogleFonts.hankenGrotesk(
                                        color: Color(0xFFFFFFFF),
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                'per member',
                                style: GoogleFonts.hankenGrotesk(
                                  color: Color(0xFFE2E2E2),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Capacity Status',
                                style: GoogleFonts.hankenGrotesk(
                                  color: Color(0xFFE2E2E2),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              Text(
                                '4 / 5 Seats Filled (80%)',
                                style: GoogleFonts.jetBrainsMono(
                                  color: Color(0xFF63FF94),
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: Divider(
                                  thickness: 8,
                                  height: 8,
                                  color: Color(0xFF00D66B),
                                ),
                              ),

                              const SizedBox(width: 3),

                              Expanded(
                                child: Divider(
                                  radius: BorderRadius.circular(12),
                                  thickness: 8,
                                  height: 8,
                                  color: Color(0xFF00D66B),
                                ),
                              ),
                              const SizedBox(width: 3),

                              Expanded(
                                child: Divider(
                                  radius: BorderRadius.circular(12),
                                  thickness: 8,
                                  height: 8,
                                  color: Color(0xFF00D66B),
                                ),
                              ),
                              const SizedBox(width: 3),

                              Expanded(
                                child: Divider(
                                  radius: BorderRadius.circular(12),
                                  thickness: 8,
                                  height: 8,
                                  color: Color(0xFF00D66B),
                                ),
                              ),
                              const SizedBox(width: 3),

                              Expanded(
                                child: Divider(
                                  radius: BorderRadius.circular(12),
                                  thickness: 8,
                                  height: 8,
                                  color: const Color(0x4DE2E2E2),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 6),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                '4 Confirmed Active',
                                style: GoogleFonts.hankenGrotesk(
                                  color: Color(0xFFE2E2E2),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              Text(
                                '1 Awaiting Hand #5',
                                style: GoogleFonts.jetBrainsMono(
                                  color: Color(0xFFFAE500),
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
              SizedBox(height: 8),
              SearchBar(
                shape: WidgetStatePropertyAll(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                backgroundColor: WidgetStatePropertyAll(Color(0xFFFFFFFF)),
                elevation: WidgetStatePropertyAll(1),
                leading: Icon(Icons.search_rounded, color: Color(0xFF5E5E5E)),
                hintText: 'Search members by name, @cashtag...',
                hintStyle: WidgetStatePropertyAll(
                  GoogleFonts.hankenGrotesk(
                    color: Color(0xFF5E5E5E),
                    fontSize: 16,
                  ),
                ),
                trailing: [
                  Icon(
                    Icons.qr_code_scanner_outlined,
                    color: Color(0xFF5E5E5E),
                  ),
                ],
              ),
              SizedBox(height: 8),
              Dashboard(),
              SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    child: Row(
                      children: [
                        Text(
                          'Pool Members',
                          style: GoogleFonts.hankenGrotesk(
                            color: Color(0xFF1A1C1C),
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(width: 4),
                        Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: Color(0xFFEEEEEE),
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Text(
                              '5',
                              style: GoogleFonts.jetBrainsMono(
                                color: Color(0xFF5E5E5E),
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    'Payout Order: Hand #1 to #5',
                    style: GoogleFonts.hankenGrotesk(
                      color: Color(0xFF5E5E5E),
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8),
              Container(
                padding: EdgeInsets.symmetric(vertical: 24, horizontal: 24),
                decoration: BoxDecoration(
                  color: Color(0xFFFFFFFF),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,

                      children: [
                        Stack(
                          clipBehavior: Clip.none,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.asset(
                                'images/border.png',
                                width: 48,
                                height: 48,
                              ),
                            ),
                            Positioned(
                              right: -3,
                              bottom: -5,

                              child: Container(
                                width: 20,
                                height: 20,
                                decoration: BoxDecoration(
                                  color: Color(0xFF006D33),
                                  shape: BoxShape.circle,
                                ),
                                child: Center(
                                  child: Icon(
                                    MdiIcons.shieldAccountOutline,
                                    size: 8.50,
                                    color: Color(0xFFFFFFFF),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(width: 4),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  'Alex M.',
                                  style: GoogleFonts.hankenGrotesk(
                                    color: Color(0xFF1A1C1C),
                                    fontSize: 20,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 6,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Color(0xFFE8E8E8),
                                    borderRadius: BorderRadius.circular(12),
                                    shape: BoxShape.rectangle,
                                  ),
                                  child: Text(
                                    'YOU',
                                    style: GoogleFonts.hankenGrotesk(
                                      color: Color(0xFF005627),
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Container(
                              width: 55,
                              padding: EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: Color(0xFF00D66B),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                'Joined',
                                style: GoogleFonts.hankenGrotesk(
                                  color: Color(0xFF005627),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  '@alexm',
                                  style: GoogleFonts.jetBrainsMono(
                                    color: Color(0xFF5E5E5E),
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12,
                                  ),
                                ),
                                SizedBox(width: 5),
                                Container(
                                  child: Row(
                                    children: [
                                      Container(
                                        width: 12,
                                        height: 12,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: Color(0xFF006D33),
                                        ),
                                        child: Icon(
                                          Icons.check,
                                          color: Color(0xFFFFFFFF),
                                          size: 9,
                                        ),
                                      ),
                                      Text(
                                        'Auto-debit Active',
                                        style: GoogleFonts.jetBrainsMono(
                                          color: Color(0xFF006D33),
                                          fontWeight: FontWeight.bold,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(width: 10),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '\$500',
                              style: GoogleFonts.jetBrainsMono(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF1A1C1C),
                              ),
                            ),
                            Text(
                              'Share / mo',
                              style: GoogleFonts.hankenGrotesk(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF5E5E5E),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(height: 5),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: Color(0xFFF3F3F4),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            height: 24,
                            width: 24,
                            decoration: BoxDecoration(
                              color: Color(0xFF63FF94),
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: Text(
                                '1',
                                style: GoogleFonts.hankenGrotesk(
                                  color: Color(0xFF00210B),
                                  fontWeight: FontWeight.w700,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ),

                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Hand #1 (First Payout)',
                                style: GoogleFonts.hankenGrotesk(
                                  color: Color(0xFF5E5E5E),
                                  fontSize: 11,
                                ),
                              ),
                              Text(
                                'Nov 15, 2025',
                                style: GoogleFonts.hankenGrotesk(
                                  color: Color(0xFF5E5E5E),
                                  fontSize: 11,
                                ),
                              ),
                            ],
                          ),

                          Container(
                            padding: EdgeInsets.symmetric(
                              vertical: 6,
                              horizontal: 16,
                            ),
                            decoration: BoxDecoration(
                              color: Color(0xFFEEEEEE),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Center(
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.admin_panel_settings,
                                    color: Color(0xFF5E5E5E),
                                    size: 15,
                                  ),
                                  SizedBox(width: 4),
                                  Text(
                                    'Host / Admin',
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
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 8),
              Memember(
                image: 'images/border.png',
                name: 'Elena Rodriguez',
                subname: '@elena_r',
                bankname: 'Chase Checking',
                descriptionName: 'Escrow OK',
                payoutOrder: 'Hand #2 Payout',
                payoutDue: 'Dec 06, 2025',
                numbers: '2',
                icon: Icons.verified,
              ),
              SizedBox(height: 8),
              Memember(
                image: 'images/border.png',
                name: 'Sarah Jenkins',
                subname: '@elena_r',
                bankname: 'Wells Fargo •••• 1102',
                descriptionName: 'Auto-debit',
                payoutOrder: 'Hand #3 Payout',
                payoutDue: 'Dec 06, 2025',
                numbers: '3',
                icon: Icons.verified,
              ),
              SizedBox(height: 8),
              Memember(
                image: 'images/border.png',
                name: 'Sarah Jenkins',
                subname: '@elena_r',
                bankname: 'Pre-authorized Debit',
                descriptionName: 'KYC Verified',
                payoutOrder: 'Hand #4 Payoutt',
                payoutDue: 'Dec 06, 2025',
                numbers: '4',
                icon: Icons.verified,
              ),
              SizedBox(height: 8),
              Container(
                padding: EdgeInsets.symmetric(vertical: 24, horizontal: 24),
                decoration: BoxDecoration(
                  color: Color(0xFFFFFFFF),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        Stack(
                          clipBehavior: Clip.none,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.asset(
                                'images/border.png',
                                width: 48,
                                height: 48,
                              ),
                            ),
                            Positioned(
                              right: -3,
                              bottom: -5,
                              child: Container(
                                width: 20,
                                height: 20,
                                decoration: BoxDecoration(
                                  color: Color(0xFFFAE500),
                                  shape: BoxShape.circle,
                                ),
                                child: Center(
                                  child: Icon(
                                    Icons.schedule,
                                    size: 8.50,
                                    color: Color(0xFF1F1C00),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),

                        SizedBox(width: 4),

                        // Member information
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Flexible(
                                    child: Text(
                                      'Alex M.',
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: GoogleFonts.hankenGrotesk(
                                        color: Color(0xFF1A1C1C),
                                        fontSize: 20,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),

                                  SizedBox(width: 4),

                                  Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 6,
                                      vertical: 2,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Color(0xFFE8E8E8),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Text(
                                      'YOU',
                                      style: GoogleFonts.hankenGrotesk(
                                        color: Color(0xFF005627),
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),

                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: Color(0xFFFAE500),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.circle,
                                      size: 8,
                                      color: Color(0xFF1F1C00),
                                    ),

                                    SizedBox(width: 4),

                                    Flexible(
                                      child: Text(
                                        'Pending Invite',
                                        style: GoogleFonts.hankenGrotesk(
                                          color: Color(0xFF1F1C00),
                                          fontSize: 12,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              Wrap(
                                spacing: 5,
                                runSpacing: 2,
                                children: [
                                  Text(
                                    '@dkim',
                                    style: GoogleFonts.jetBrainsMono(
                                      color: Color(0xFF5E5E5E),
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12,
                                    ),
                                  ),
                                  Text(
                                    'SMS Sent 2d ago',
                                    style: GoogleFonts.jetBrainsMono(
                                      color: Color(0xFFCDBC00),
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),

                        SizedBox(width: 10),

                        // Reserved amount
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '\$500',
                              style: GoogleFonts.jetBrainsMono(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF1A1C1C),
                              ),
                            ),
                            Text(
                              'Reserved Slot',
                              style: GoogleFonts.hankenGrotesk(
                                fontSize: 12,
                                color: Color(0xFF695F00),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),

                    SizedBox(height: 5),

                    // Hand information and Revoke buttons
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: Color(0xFFF3F3F4),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Row(
                        children: [
                          Container(
                            height: 24,
                            width: 24,
                            decoration: BoxDecoration(
                              color: Color(0xFFDBC900),
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: Text(
                                '5',
                                style: GoogleFonts.hankenGrotesk(
                                  color: Color(0xFF00210B),
                                  fontWeight: FontWeight.w700,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ),

                          SizedBox(width: 8),

                          // Hand information
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Hand #5 (GrandFinale)',
                                  style: GoogleFonts.hankenGrotesk(
                                    color: Color(0xFF1A1C1C),
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                Text(
                                  'Jan 03, 2026 •\nUnconfirmed',
                                  style: GoogleFonts.hankenGrotesk(
                                    color: Color(0xFF5E5E5E),
                                    fontSize: 11,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          SizedBox(width: 8),

                          Expanded(
                            child: Row(
                              children: [
                                // First Revoke button
                                Expanded(
                                  child: Container(
                                    padding: EdgeInsets.symmetric(
                                      vertical: 6,
                                      horizontal: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Color(0xFF63FF94),
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: FittedBox(
                                      fit: BoxFit.scaleDown,
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(
                                            Icons.send_outlined,
                                            color: Color(0xFF00210B),
                                            size: 15,
                                          ),

                                          SizedBox(width: 4),

                                          Text(
                                            'Resend',
                                            style: GoogleFonts.hankenGrotesk(
                                              color: Color(0xFF00210B),
                                              fontSize: 12,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),

                                SizedBox(width: 4),

                                // Second Revoke button
                                Expanded(
                                  child: Container(
                                    padding: EdgeInsets.symmetric(
                                      vertical: 6,
                                      horizontal: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Color(0xFFFFDAD6),
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: FittedBox(
                                      fit: BoxFit.scaleDown,
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(
                                            Icons.close,
                                            color: Color(0xFFBA1A1A),
                                            size: 15,
                                          ),

                                          SizedBox(width: 4),

                                          Text(
                                            'Revoke',
                                            style: GoogleFonts.hankenGrotesk(
                                              color: Color(0xFFBA1A1A),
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
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 8),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 24),
                decoration: BoxDecoration(
                  color: Color(0xFFEEEEEE),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: Color(0xFF00D66B),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Center(
                            child: Icon(Icons.shield, color: Color(0xFF005627)),
                          ),
                        ),
                        SizedBox(width: 5),
                        Expanded(
                          child: Text(
                            'Admin Controls & Escrow Rules',
                            style: GoogleFonts.hankenGrotesk(
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF1A1C1C),
                              fontSize: 20,
                            ),
                          ),
                        ),
                      ],
                    ),

                    Text(
                      'Removing a member with locked escrow funds will automatically reassign their slot to the pool reserve and trigger a pro-rata refund back to their verified bank ccount.',
                      style: GoogleFonts.hankenGrotesk(
                        color: Color(0xFF3C4A3D),
                        fontSize: 16,
                      ),
                    ),
                    Material(
                      color: Color(0xFFEEEEEE),
                      child: InkWell(
                        onTap: (){},
                        child: Center(
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'View Susu Contract Terms',
                                style: GoogleFonts.hankenGrotesk(
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF006D33),
                                  fontSize: 12,
                                ),
                              ),
                              Icon(Icons.arrow_forward,color: Color(0xFF006D33),)
                            ],
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),
              SizedBox(height: 8,),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  fixedSize: const Size(348, 60),
                  backgroundColor: const Color(0xFFFAE500),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                //iconAlignment: IconAlignment.end,

                child:  Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.person_add_alt,
                      size: 20,
                      color: Color(0xFF1A1C1C),
                    ),
                    SizedBox(width: 4,),
                    Text(
                      'Add Pool Member',
                      style: GoogleFonts.hankenGrotesk(
                        fontSize: 20,
                        color: const Color(0xFF1F1C00),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(width: 4,),

                    const Icon(
                      Icons.arrow_forward,
                      size: 20,
                      color: Color(0xFF1A1C1C),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 12,),
              Text(
                'Slot #5 awaits confirmation • Max 5 pool members',
                style: GoogleFonts.jetBrainsMono(
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF5E5E5E),
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
