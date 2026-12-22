import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class EdituserprofilePage extends StatefulWidget {
  const EdituserprofilePage({super.key});

  @override
  State<EdituserprofilePage> createState() => _EdituserprofilePageState();
}

class _EdituserprofilePageState extends State<EdituserprofilePage> {
  bool Enable = true;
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
          icon: Icon(Icons.arrow_back),
          color: Color(0xFF1A1C1C),
        ),
        title: Text(
          'Edit Contact',
          style: GoogleFonts.hankenGrotesk(
            color: Color(0xFF1A1C1C),
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
        centerTitle: false,
        actionsPadding: EdgeInsets.symmetric(horizontal: 20),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.delete_outlined)),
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
        child: Padding(
          padding: EdgeInsetsGeometry.symmetric(horizontal: 20),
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
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),

                            child: Image.asset(
                              'images/userprofile.png',
                              width: 64,
                              height: 64,
                            ),
                          ),
                          Positioned(
                            bottom: -10,
                            right: -10,
                            child: Container(
                              width: 36,
                              height: 36,
                              decoration: BoxDecoration(
                                color: Color(0xFF006D33),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(
                                Icons.camera_alt_outlined,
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
                          Icon(
                            Icons.edit_outlined,
                            color: Color(0xFF006D33),
                            size: 12,
                          ),
                          SizedBox(width: 3),
                          Text(
                            'Change Photo',
                            style: GoogleFonts.hankenGrotesk(
                              color: Color(0xFF006D33),
                              fontSize: 12,
                              //fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Member since Oct 2022',
                            style: GoogleFonts.jetBrainsMono(
                              color: Color(0xFF3C4A3D),
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(width: 4),
                          Icon(
                            Icons.circle,
                            size: 10,
                            color: Color(0xFFBBCBB9),
                          ),
                          SizedBox(width: 4),
                          Icon(
                            Icons.verified,
                            size: 10,
                            color: Color(0xFF006D33),
                          ),
                          Text(
                            'Tier 2 Verified',
                            style: GoogleFonts.hankenGrotesk(
                              color: Color(0xFF5E5E5E),
                              fontSize: 12,
                              //fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(vertical: 24, horizontal: 24),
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
                          'IDENTITY DETAILS',
                          style: GoogleFonts.hankenGrotesk(
                            color: Color(0xFF3C4A3D),
                            fontSize: 12,
                            //fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'ID: #CP-8492',
                          style: GoogleFonts.hankenGrotesk(
                            color: Color(0xFF3C4A3D),
                            fontSize: 12,
                            //fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 8),
                    Container(
                      decoration: BoxDecoration(
                        color: Color(0xFFF3F3F4),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: ListTile(
                        //contentPadding: EdgeInsets.zero,
                        title: Text(
                          'Full Legal Name',
                          style: GoogleFonts.hankenGrotesk(
                            color: Color(0xFF3C4A3D),
                            fontSize: 12,
                            //fontWeight: FontWeight.bold,
                          ),
                        ),
                        subtitle: Text(
                          'Sarah Jenkins',
                          style: GoogleFonts.hankenGrotesk(
                            color: Color(0xFF1A1C1C),
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        trailing: Icon(
                          Icons.badge_outlined,
                          color: Color(0xFF3C4A3D),
                          size: 16,
                        ),
                      ),
                    ),
                    SizedBox(height: 8),
                    Container(
                      decoration: BoxDecoration(
                        color: Color(0xFFF3F3F4),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: ListTile(
                        //contentPadding: EdgeInsets.zero,
                        title: Text(
                          'Cashtag Handle',
                          style: GoogleFonts.hankenGrotesk(
                            color: Color(0xFF3C4A3D),
                            fontSize: 12,
                            //fontWeight: FontWeight.bold,
                          ),
                        ),
                        subtitle: Row(
                          children: [
                            Icon(
                              Icons.attach_money,
                              color: Color(0xFF006D33),
                              size: 18,
                              fontWeight: FontWeight.bold,
                            ),
                            Text(
                              'sarahj',
                              style: GoogleFonts.jetBrainsMono(
                                color: Color(0xFF1A1C1C),
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                        trailing: Container(
                          padding: EdgeInsets.symmetric(
                            vertical: 2,
                            horizontal: 6,
                          ),
                          width: 90,
                          decoration: BoxDecoration(
                            color: Color(0xFFA2DCBF),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 15,
                                height: 15,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Color(0xFF006D33),
                                ),
                                child: Center(
                                  child: Icon(
                                    Icons.check,
                                    color: Color(0xFFFFFFFF),
                                    size: 10,
                                  ),
                                ),
                              ),
                              Text(
                                'CLAIMED',
                                style: GoogleFonts.jetBrainsMono(
                                  color: Color(0xFF005627),
                                  fontSize: 14,
                                  //fontWeight: FontWeight.w700,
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
              SizedBox(height: 8),
              Container(
                padding: EdgeInsets.symmetric(vertical: 24, horizontal: 24),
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
                          'DIRECT ROUTING & CHANNELS',
                          style: GoogleFonts.hankenGrotesk(
                            color: Color(0xFF3C4A3D),
                            fontSize: 12,
                            //fontWeight: FontWeight.bold,
                          ),
                        ),
                        Icon(
                          Icons.lock_outline_rounded,
                          color: Color(0xFF3C4A3D),
                          size: 15,
                        ),
                      ],
                    ),
                    SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF3F3F4),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Primary Mobile Phone',
                                  style: GoogleFonts.hankenGrotesk(
                                    color: const Color(0xFF3C4A3D),
                                    fontSize: 12,
                                  ),
                                ),

                                const SizedBox(height: 4),

                                FittedBox(
                                  fit: BoxFit.scaleDown,
                                  alignment: Alignment.centerLeft,
                                  child: Text(
                                    '+1 (555) 019-2849',
                                    style: GoogleFonts.jetBrainsMono(
                                      color: const Color(0xFF1A1C1C),
                                      fontSize: 18,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(width: 8),

                          Container(
                            padding: const EdgeInsets.symmetric(
                              vertical: 4,
                              horizontal: 6,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFA2DCBF),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  Icons.verified_user_outlined,
                                  color: Color(0xFF005627),
                                  size: 12,
                                ),

                                const SizedBox(width: 4),

                                Text(
                                  'SMS Verified',
                                  style: GoogleFonts.jetBrainsMono(
                                    color: const Color(0xFF005627),
                                    fontSize: 10,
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
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF3F3F4),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Primary Email Address',
                                  style: GoogleFonts.hankenGrotesk(
                                    color: const Color(0xFF3C4A3D),
                                    fontSize: 12,
                                  ),
                                ),

                                const SizedBox(height: 4),

                                FittedBox(
                                  fit: BoxFit.scaleDown,
                                  alignment: Alignment.centerLeft,
                                  child: Text(
                                    'sarah.j@email.com',
                                    style: GoogleFonts.jetBrainsMono(
                                      color: const Color(0xFF1A1C1C),
                                      fontSize: 18,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(width: 8),

                          Container(
                            padding: const EdgeInsets.symmetric(
                              vertical: 4,
                              horizontal: 6,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFA2DCBF),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  Icons.check,
                                  color: Color(0xFF005627),
                                  size: 12,
                                ),

                                const SizedBox(width: 4),

                                Text(
                                  'Verified',
                                  style: GoogleFonts.jetBrainsMono(
                                    color: const Color(0xFF005627),
                                    fontSize: 10,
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
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF3F3F4),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Personal Nickname / Relationship Note',
                                  style: GoogleFonts.hankenGrotesk(
                                    color: const Color(0xFF3C4A3D),
                                    fontSize: 12,
                                  ),
                                ),

                                const SizedBox(height: 4),

                                FittedBox(
                                  fit: BoxFit.scaleDown,
                                  alignment: Alignment.centerLeft,
                                  child: Text(
                                    'Friend / Roommate',
                                    style: GoogleFonts.jetBrainsMono(
                                      color: const Color(0xFF1A1C1C),
                                      fontSize: 18,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                                Center(
                                  child: FittedBox(
                                    fit: BoxFit.scaleDown,
                                    alignment: Alignment.centerLeft,
                                    child: Text(
                                      textAlign: TextAlign.center,
                                      'Discard Edits',
                                      style: GoogleFonts.jetBrainsMono(
                                        color: const Color(0xFF5E5E5E),
                                        fontSize: 18,
                                        //fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(width: 8),

                          Container(
                            padding: const EdgeInsets.symmetric(
                              vertical: 4,
                              horizontal: 6,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFA2DCBF),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(Icons.edit_note_outlined),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Visible only to you for quick split requests.',
                      style: GoogleFonts.jetBrainsMono(
                        color: const Color(0xFF3C4A3D),
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 8),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 24),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: Color(0xFFFFFFFF),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'PREFERENCES & AUTOMATION',
                      style: GoogleFonts.hankenGrotesk(
                        color: const Color(0xFF3C4A3D),
                        fontSize: 12,
                      ),
                    ),
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Container(
                        width: 34.94,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Color(0xFFEDDF81),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          Icons.star,
                          color: Color(0xFF695F00),
                          size: 22,
                        ),
                      ),
                      title: Text(
                        'Favorite Contact',
                        style: GoogleFonts.hankenGrotesk(
                          fontSize: 18,
                          color: Color(0xFF1A1C1C),
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      subtitle: Text(
                        'Pin to quick send tray on home dashboard',
                        style: GoogleFonts.hankenGrotesk(
                          fontSize: 12,
                          color: Color(0xFF3C4A3D),
                          // fontWeight: FontWeight.w700,
                        ),
                      ),
                      trailing: Switch(
                        value: Enable,
                        activeThumbColor: Colors.white,
                        activeTrackColor: const Color(0xFF006D33),
                        inactiveThumbColor: Colors.white,
                        inactiveTrackColor: const Color(0xFFE8E8E8),
                        onChanged: (value) {
                          setState(() {
                            Enable = value;
                          });
                        },
                      ),
                    ),
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Container(
                        width: 34.94,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Color(0xFFACDDB4),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          Icons.notifications_active_outlined,
                          color: Color(0xFF006D33),
                          size: 22,
                        ),
                      ),
                      title: Text(
                        'Notify on Direct Transfers',
                        style: GoogleFonts.hankenGrotesk(
                          fontSize: 18,
                          color: Color(0xFF1A1C1C),
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      subtitle: Text(
                        'Push alerts when money arrives from \$sarahj',
                        style: GoogleFonts.hankenGrotesk(
                          fontSize: 12,
                          color: Color(0xFF3C4A3D),
                          // fontWeight: FontWeight.w700,
                        ),
                      ),
                      trailing: Switch(
                        value: Enable,
                        activeThumbColor: Colors.white,
                        activeTrackColor: const Color(0xFF006D33),
                        inactiveThumbColor: Colors.white,
                        inactiveTrackColor: const Color(0xFFE8E8E8),
                        onChanged: (value) {
                          setState(() {
                            Enable = value;
                          });
                        },
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 8),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 24),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: Color(0xFFEEEEEE),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Container(
                        width: 34.94,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Color(0xFFFFFFFF),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          Icons.swap_horiz_outlined,
                          color: Color(0xFF1A1C1C),
                          size: 22,
                        ),
                      ),
                      title: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '14 Lifetime',
                            style: GoogleFonts.hankenGrotesk(
                              fontSize: 18,
                              color: Color(0xFF1A1C1C),
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            'Transactions',
                            style: GoogleFonts.hankenGrotesk(
                              fontSize: 18,
                              color: Color(0xFF1A1C1C),
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                      subtitle: Text(
                        r'Last activity: $42.50 dinner split yesterday',
                        style: GoogleFonts.hankenGrotesk(
                          fontSize: 12,
                          color: Color(0xFF3C4A3D),
                          // fontWeight: FontWeight.w700,
                        ),
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'History',
                            style: GoogleFonts.hankenGrotesk(
                              fontSize: 12,
                              color: const Color(0xFF006D33),
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(width: 4),
                          const Icon(
                            Icons.arrow_forward_ios_outlined,
                            color: Color(0xFF006D33),
                            size: 14,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              Column(
                children: [
                  TextButton.icon(
                    onPressed: () {},
                    icon: Icon(
                      Icons.block,
                      color: Color(0xFFBA1A1A),
                      size: 16,
                      fontWeight: FontWeight.bold,
                    ),
                    label: Text(
                      'Remove or Block Contact',
                      style: GoogleFonts.hankenGrotesk(
                        fontSize: 16,
                        color: const Color(0xFFBA1A1A),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),

                  Text(
                    'Blocking stops future split requests and payments.',
                    style: GoogleFonts.jetBrainsMono(
                      fontSize: 14,
                      color: const Color(0xFF3C4A3D),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: 24,),
                  ElevatedButton.icon(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)
                        ),
                        fixedSize: Size(350,76),
                        backgroundColor: Color(0xFFFAE500)

                    ),
                    icon: Icon(Icons.check,fontWeight: FontWeight.bold,color: Color(0xFF1F1C00),size: 22,),
                    label: Text(
                      'Save Changes',
                      style: GoogleFonts.hankenGrotesk(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1F1C00),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
