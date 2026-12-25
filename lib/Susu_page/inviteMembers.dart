import 'package:cashconnect_fanancial_suite/Susu_page/assignPayoutorder.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Invitemembers extends StatefulWidget {
  const Invitemembers({super.key});

  @override
  State<Invitemembers> createState() => _InvitemembersState();
}

class _InvitemembersState extends State<Invitemembers> {
  int selectMember = 0;
  Widget RECENTMEMBERS({
    required String name,
    required String subname,
    bool selected = false,
    Color? UserProfilecolor,
    required String UserProfilename,
    required VoidCallback onTap,
  }) {
    return StatefulBuilder(
      builder: (context, setState) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),

          child: Row(
            children: [
              Container(
                width: 24,
                height: 24,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: UserProfilecolor,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  UserProfilename,
                  style: GoogleFonts.hankenGrotesk(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(width: 8),

              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.hankenGrotesk(
                        color: const Color(0xFF1F2937),
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Text(
                      subname,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.hankenGrotesk(
                        color: const Color(0xFF9CA3AF),
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 4),

              GestureDetector(
                onTap: () {
                  setState(() {
                    selected = !selected;
                  });

                  onTap();
                },
                behavior: HitTestBehavior.opaque,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF3F4F6),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        selected ? Icons.check : Icons.add,
                        color: selected
                            ? const Color(0xFF008744)
                            : const Color(0xFF1F2937),
                        size: 16,
                      ),

                      const SizedBox(width: 4),

                      Text(
                        selected ? 'In Group' : 'Add',
                        style: GoogleFonts.hankenGrotesk(
                          color: selected
                              ? const Color(0xFF008744)
                              : const Color(0xFF1F2937),
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  List<String> memberNames = ['Sarah', 'Michael', 'David', 'Jessica', 'Daniel'];

  List<String> profileNames = ['SJ', 'MJ', 'DK', 'JA', 'DB'];

  List<Color> profileColors = [
    Color(0xFF006D33),
    Color(0xFF6366F1),
    Color(0xFFF59E0B),
    Color(0xFFEC4899),
    Color(0xFF3B82F6),
  ];

  Set<int> selectedMembers = {};
  Widget SUGGESTEDMEMBERS({
    required String name,
    Color? UserProfilecolor,
    required String UserProfilename,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Badge(
            alignment: Alignment.bottomRight,
            backgroundColor: Colors.transparent,
            padding: EdgeInsets.zero,
            label: Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected ? const Color(0xFF00D66B) : Colors.white,
              ),
              child: Icon(
                isSelected ? Icons.check : Icons.add,
                color: isSelected ? Colors.white : const Color(0xFF374151),
                size: 14,
              ),
            ),

            child: Container(
              width: 48,
              height: 48,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: UserProfilecolor,
                border: Border.all(
                  color: isSelected
                      ? const Color(0xFF00D66B)
                      : Colors.transparent,
                  width: 3,
                ),
              ),
              child: Text(
                UserProfilename,
                style: GoogleFonts.hankenGrotesk(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          const SizedBox(height: 6),

          Text(
            name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.hankenGrotesk(
              color: const Color(0xFF1F2937),
              fontSize: 10,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget SELECTEDMEMBER({
    required String name,
    Color? UserProfilecolor,
    required String UserProfilename,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFFF3F4F6),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 24,
            height: 24,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: UserProfilecolor,
              shape: BoxShape.circle,
            ),
            child: Text(
              UserProfilename,
              style: GoogleFonts.hankenGrotesk(
                color: Colors.white,
                fontSize: 10,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(width: 4),

          Flexible(
            child: Text(
              name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.hankenGrotesk(
                color: const Color(0xFF1F2937),
                fontSize: 10,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(width: 4),

          IconButton(
            onPressed: () {

            },
            style: IconButton.styleFrom(
              padding: EdgeInsets.zero,
              minimumSize: const Size(20, 20),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            icon: const Icon(Icons.close, color: Color(0xFF9CA3AF), size: 14),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leadingWidth: 100,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            style: TextButton.styleFrom(
              shape: CircleBorder(),
              backgroundColor: Color(0xFFE5E7EB),
            ),
            child: Icon(Icons.arrow_back),
          ),
        ),
        title: Column(
          children: [
            Text(
              'Invite Members',
              style: GoogleFonts.hankenGrotesk(
                color: Color(0xFF0C1D14),
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'Add friends to NYC Trip 2024',
              style: GoogleFonts.hankenGrotesk(
                color: Color(0xFF6B7280),
                fontSize: 12,
              ),
            ),
          ],
        ),
        actionsPadding: EdgeInsetsGeometry.symmetric(horizontal: 16),
        actions: [
          Container(
            padding: EdgeInsetsGeometry.symmetric(vertical: 4, horizontal: 8),
            decoration: BoxDecoration(color: Color(0xFFECFDF5)),
            child: Row(
              //
              children: [
                Text(
                  '2',
                  style: GoogleFonts.hankenGrotesk(
                    color: Color(0xFF006D33),
                    fontWeight: FontWeight.w700,
                    fontSize: 12,
                  ),
                ),
                Text(
                  '/2',
                  style: GoogleFonts.hankenGrotesk(
                    color: Color(0xFF9CA3AF),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> const Assignpayoutorder()));
                },
                style: ElevatedButton.styleFrom(
                  fixedSize: const Size(348, 60),
                  backgroundColor: const Color(0xFFFAE500),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                icon: const Icon(
                  Icons.arrow_forward,
                  color: Color(0xFF1F1C00),
                ),
                iconAlignment: IconAlignment.end,
                label: Text(
                  'Confirm Members & Continue',
                  style: GoogleFonts.hankenGrotesk(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF1F1C00),
                  ),
                ),
              ),

              const SizedBox(height: 8),

              Text(
                'Invited members can instantly view and split shared group expenses.',
                textAlign: TextAlign.center,
                style: GoogleFonts.hankenGrotesk(
                  fontSize: 11,
                  color: const Color(0xFF9CA3AF),
                ),
              ),
            ],
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsetsGeometry.symmetric(horizontal: 20, vertical: 12),
          child: Column(
            children: [
              SearchBar(
                shape: WidgetStatePropertyAll(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(16),
                  ),
                ),
                backgroundColor: WidgetStatePropertyAll(Color(0xFFF3F4F6)),
                leading: Icon(Icons.search, size: 20, color: Color(0xFF9CA3AF)),
                hintText: 'Search name, @username, or phone',
                hintStyle: WidgetStatePropertyAll(
                  GoogleFonts.hankenGrotesk(
                    color: Color(0xFF9CA3AF),
                    fontSize: 14,
                  ),
                ),
                elevation: WidgetStatePropertyAll(1),
                trailing: [
                  Icon(
                    Icons.grid_view_outlined,
                    color: Color(0xFF6B7280),
                    size: 20,
                  ),
                ],
              ),
              SizedBox(height: 12),
              Container(
                padding: EdgeInsets.symmetric(vertical: 12, horizontal: 12),
                decoration: BoxDecoration(
                  color: Color(0xFFFFFFFF),
                  borderRadius: BorderRadiusGeometry.circular(12),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'SELECTED MEMBERS',
                          style: GoogleFonts.hankenGrotesk(
                            color: Color(0xFF6B7280),
                            fontSize: 12,
                          ),
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: Color(0xFFD1FAE5),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            '4/20 MAX',
                            style: GoogleFonts.hankenGrotesk(
                              color: Color(0xFF008744),
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 8),
                    Wrap(
                      direction: Axis.horizontal,
                      alignment: WrapAlignment.start,
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        SELECTEDMEMBER(
                          name: 'Sarah Jenkins',
                          UserProfilename: 'SJ',
                          UserProfilecolor: const Color(0xFF006D33),
                        ),
                        SELECTEDMEMBER(
                          name: 'Michael',
                          UserProfilename: 'MJ',
                          UserProfilecolor: Colors.blue,
                        ),
                        SELECTEDMEMBER(
                          name: 'David',
                          UserProfilename: 'DK',
                          UserProfilecolor: Colors.orange,
                        ),
                        SELECTEDMEMBER(
                          name: 'Adu Boakye',
                          UserProfilename: 'AB',
                          UserProfilecolor: Colors.purple,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'SUGGESTED MEMBERS',
                    style: GoogleFonts.hankenGrotesk(
                      color: Color(0xFF6B7280),
                      fontSize: 12,
                    ),
                  ),
                  Text(
                    'view All',
                    style: GoogleFonts.hankenGrotesk(
                      color: Color(0xFF008744),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8),
              Wrap(
                direction: Axis.horizontal,
                spacing: 16,
                runSpacing: 12,
                children: List.generate(memberNames.length, (index) {
                  return SUGGESTEDMEMBERS(
                    name: memberNames[index],
                    UserProfilename: profileNames[index],
                    UserProfilecolor: profileColors[index],

                    isSelected: selectedMembers.contains(index),

                    onTap: () {
                      setState(() {
                        if (selectedMembers.contains(index)) {
                          selectedMembers.remove(index);
                        } else {
                          selectedMembers.add(index);
                        }
                      });
                    },
                  );
                }),
              ),
              SizedBox(height: 16),
              Container(
                padding: EdgeInsets.symmetric(vertical: 14, horizontal: 14),
                decoration: BoxDecoration(
                  color: Color(0xFFE4F1EE),
                  border: Border.all(color: Color(0xFFD1FAE5)),

                  borderRadius: BorderRadius.circular(16),
                ),
                child: ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Color(0xFFFFFFFF),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Color(0xFFD1FAE5)),
                    ),
                    child: Icon(Icons.insert_link, color: Color(0xFF008744)),
                  ),
                  title: Text(
                    'Invite via Link',
                    style: GoogleFonts.hankenGrotesk(
                      color: Color(0xFF111827),
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  subtitle: Text(
                    'Share via WhatsApp, SMS, or QR',
                    style: GoogleFonts.hankenGrotesk(
                      color: Color(0xFF6B7280),
                      fontSize: 12,
                    ),
                  ),
                  trailing: Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Color(0xFFFFFFFF),
                      //shape: OvalBorder(),
                      borderRadius: BorderRadius.circular(9999),
                      border: Border.all(color: Color(0xFF6EE7B7)),
                    ),
                    child: Text(
                      'Copy Link',
                      style: GoogleFonts.hankenGrotesk(
                        color: Color(0xFF111827),
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'ALL CONTACTS',
                    style: GoogleFonts.hankenGrotesk(
                      color: Color(0xFF6B7280),
                      fontSize: 12,
                    ),
                  ),
                  Text(
                    'sorted by recents',
                    style: GoogleFonts.hankenGrotesk(
                      color: Color(0xFF6B7280),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8),
              Container(
                padding: EdgeInsets.symmetric(vertical: 12, horizontal: 12),
                decoration: BoxDecoration(
                  color: Color(0xFFFFFFFF),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    RECENTMEMBERS(
                      name: 'Sarah Jenkins',
                      subname: '@sarahj',
                      UserProfilename: 'SJ',
                      UserProfilecolor: Colors.purple,
                      onTap: () {},
                    ),

                    const SizedBox(height: 12),

                    RECENTMEMBERS(
                      name: 'Michael Johnson',
                      subname: '@michaelj',
                      UserProfilename: 'MJ',
                      UserProfilecolor: Colors.blue,
                      onTap: () {},
                    ),

                    const SizedBox(height: 12),

                    RECENTMEMBERS(
                      name: 'David King',
                      subname: '@davidk',
                      UserProfilename: 'DK',
                      UserProfilecolor: Colors.orange,
                      onTap: () {},
                    ),
                    const SizedBox(height: 12),

                    RECENTMEMBERS(
                      name: 'David King',
                      subname: '@davidk',
                      UserProfilename: 'DK',
                      UserProfilecolor: Colors.orange,
                      onTap: () {},
                    ),
                    const SizedBox(height: 12),

                    RECENTMEMBERS(
                      name: 'David King',
                      subname: '@davidk',
                      UserProfilename: 'DK',
                      UserProfilecolor: Colors.orange,
                      onTap: () {},
                    ),
                    const SizedBox(height: 12),

                    RECENTMEMBERS(
                      name: 'David King',
                      subname: '@davidk',
                      UserProfilename: 'DK',
                      UserProfilecolor: Colors.orange,
                      onTap: () {},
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
