import 'package:cashconnect_fanancial_suite/Bank/transferFund.dart';
import 'package:cashconnect_fanancial_suite/Expense%20Analytics/Expense_analytics_page.dart';
import 'package:cashconnect_fanancial_suite/Pay/tapTopay.dart';
import 'package:cashconnect_fanancial_suite/Susu_page/susuHub_homepage.dart';
import 'package:cashconnect_fanancial_suite/cashpay%20Dashboard/historyPage.dart';
import 'package:cashconnect_fanancial_suite/cashpay%20Dashboard/notificationPage.dart';
import 'package:cashconnect_fanancial_suite/cashpay%20Dashboard/userProfilePage.dart';
import 'package:cashconnect_fanancial_suite/saiving%20vault/saving_vault.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cashconnect_fanancial_suite/TransferPage/cashpayTransferdashboard.dart';

class CashpayDashboard extends StatefulWidget {
  const CashpayDashboard({super.key});

  @override
  State<CashpayDashboard> createState() => _CashpayDashboardState();
}

class _CashpayDashboardState extends State<CashpayDashboard> {
  Widget textbutton({required String text, required IconData icon}) {
    return TextButton.icon(
      style: TextButton.styleFrom(
        backgroundColor: Color(0xFFEEEEEE),
        padding: EdgeInsets.symmetric(vertical: 4, horizontal: 10),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(12),
        ),
      ),
      onPressed: () {},
      label: Text(
        text,
        style: GoogleFonts.hankenGrotesk(
          fontSize: 11,
          color: Color(0xFF1A1C1C),
        ),
      ),
      icon: Icon(icon, color: Color(0xFF006D33)),
    );
  }

  Widget _actionButton({required IconData icon1, required IconData icon2}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        IconButton(
          onPressed: () {},
          icon: Icon(icon1, size: 18),
          style: IconButton.styleFrom(
            backgroundColor: const Color(0xFF00D66B),
            foregroundColor: Colors.white,
            minimumSize: const Size(32, 32), // smaller than the default 48
            padding: EdgeInsets.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        const SizedBox(width: 8),

        IconButton(
          onPressed: () {},
          icon: Icon(icon2, size: 18),
          style: IconButton.styleFrom(
            backgroundColor: const Color(0xFF00D66B),
            foregroundColor: Colors.white,
            minimumSize: const Size(32, 32), // smaller than the default 48
            padding: EdgeInsets.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ],
    );
  }

  final List<double> analysis = [18, 98, 45, 33, 93, 75, 3];
  final List<String> days = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];
  final List<Color> colors = [
    Color(0xFF006D33),
    Color(0xFFCDBC00),
    Color(0xFFE2E2E2),
  ];

  Widget navicon({required IconData icon, required int index}) {
    return Container(
      width: 56,
      height: 38.4,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: colors[index],
      ),
      child: Icon(icon, color: Colors.black),
    );
  }

  int selected = 0;
  Widget history({
    required String title,
    required String subtitle,
    required String amount,
    required IconData icon,
    Color color = Colors.black45,
  }) {
    return Column(
      children: [
        Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(10),
              ),

              child: Icon(icon, color: color),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.hankenGrotesk(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: GoogleFonts.jetBrainsMono(
                      fontSize: 11,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 8),

            Text(
              amount,
              style: GoogleFonts.jetBrainsMono(
                fontSize: 14,
                color: color,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,

        title: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'CashPay',
                style: TextStyle(
                  color: Color(0xFF006D33),
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(width: 20),
              IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const Notificationpage(),
                    ),
                  );
                },
                icon: Badge(
                  backgroundColor: const Color(0xFF00D66B),
                  smallSize: 9,
                  alignment: Alignment.topRight,
                  child: const Icon(
                    Icons.notifications_outlined,
                    size: 28,
                    color: Color(0xFF1A1C1C),
                  ),
                ),
              ),
              SizedBox(width: 2),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const Userprofilepage(),
                    ),
                  );
                },
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: Image.asset(
                    'images/border.png',
                    width: 30,
                    height: 30,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selected,

        type: BottomNavigationBarType.fixed,

        onTap: (index) {
          setState(() {
            selected = index;
          });
          if (index == 0) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const CashpayDashboard()),
            );
          } else if (index == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const Cashpaytransferdashboard(),
              ),
            );
          } else if (index == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const SavingVault()),
            );
          } else if (index == 3) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const ExpenseAnalyticsPage(),
              ),
            );
          }
        },
        unselectedItemColor: Colors.black54,

        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: 'Home',
            activeIcon: navicon(icon: Icons.dashboard, index: 0),
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.swap_horiz),
            label: 'Transfer',
            activeIcon: navicon(icon: Icons.swap_horiz, index: 2),
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.savings),
            label: 'savings',
            activeIcon: navicon(icon: Icons.savings, index: 1),
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.payments_rounded),
            label: 'Expenses',
            activeIcon: navicon(icon: Icons.payments_rounded, index: 1),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 12),
                Center(
                  child: Container(
                    width: 320,
                    height: 174,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 20,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Total Balance',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey,
                              ),
                            ),
                            Icon(
                              Icons.account_balance_wallet,
                              size: 24,
                              color: Colors.white,
                            ),
                          ],
                        ),

                        Center(
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              '\$124,569.00',
                              style: GoogleFonts.hankenGrotesk(
                                fontSize: 48,
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),

                        const Row(
                          children: [
                            Icon(
                              Icons.trending_up,
                              size: 14,
                              color: Color(0xFF006D33),
                            ),
                            SizedBox(width: 2),
                            Text(
                              '2.4% this week',
                              style: TextStyle(color: Color(0xFF006D33)),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 24),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          width: 90,
                          height: 90.4,
                          decoration: BoxDecoration(
                            color: const Color(0xFFF3F3F4),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                width: 40,
                                height: 46.4,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color:Color(0xFFE6E6F0),
                                ),
                                child: IconButton(
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            const Transferfund(),
                                      ),
                                    );
                                  },
                                  icon: Icon(
                                    Icons.add,
                                    color: Color(0xFF006D33),
                                  ),
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                'Desposit',
                                style: GoogleFonts.hankenGrotesk(
                                  fontSize: 12,
                                  color: Color(0xFF1A1C1C),
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 20),
                        Container(
                          width: 90,
                          height: 90.4,
                          decoration: BoxDecoration(
                            color: const Color(0xFFF3F3F4),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                width: 40,
                                height: 46.4,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: const Color(0xFFE6E6F0),
                                ),
                                child: IconButton(
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            Cashpaytransferdashboard(),
                                      ),
                                    );
                                  },
                                  icon: Icon(
                                    Icons.swap_horiz,
                                    color: Color(0xFF006D33),
                                  ),
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                'Transfer',
                                style: GoogleFonts.hankenGrotesk(
                                  fontSize: 12,
                                  color: Color(0xFF1A1C1C),
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 20),
                        Container(
                          width: 90,
                          height: 90.4,
                          decoration: BoxDecoration(
                            color: const Color(0xFFF3F3F4),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                width: 40,
                                height: 46.4,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: Color(0xFFE6E6F0),
                                ),
                                child: IconButton(
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => SavingVault(),
                                      ),
                                    );
                                  },
                                  icon: Icon(
                                    Icons.savings,
                                    color: Color(0xFF006D33),
                                  ),
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                'Save',
                                style: GoogleFonts.hankenGrotesk(
                                  fontSize: 12,
                                  color: Color(0xFF1A1C1C),
                                  fontWeight: FontWeight.w700,
                                ),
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
                        Container(
                          width: 90,
                          height: 90.4,
                          decoration: BoxDecoration(
                            color: const Color(0xFFF3F3F4),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                width: 40,
                                height: 46.4,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: Color(0xFFE6E6F0),
                                ),
                                child: IconButton(
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => const Taptopay(),
                                      ),
                                    );
                                  },
                                  icon: Icon(
                                    Icons.contactless_outlined,
                                    color: Color(0xFF006D33),
                                  ),
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                'Tap',
                                style: GoogleFonts.hankenGrotesk(
                                  fontSize: 12,
                                  color: Color(0xFF1A1C1C),
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 20),
                        Container(
                          width: 90,
                          height: 90.4,
                          decoration: BoxDecoration(
                            color: const Color(0xFFF3F3F4),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                width: 40,
                                height: 46.4,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: Color(0xFFE6E6F0),
                                ),
                                child: IconButton(
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => SusuhubHomepage(),
                                      ),
                                    );
                                  },
                                  icon: Icon(
                                    Icons.diversity_3,
                                    color: Color(0xFF006D33),
                                  ),
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                'Susu',
                                style: GoogleFonts.hankenGrotesk(
                                  fontSize: 12,
                                  color: Color(0xFF1A1C1C),
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 20),
                        Container(
                          width: 90,
                          height: 90.4,
                          decoration: BoxDecoration(
                            color: const Color(0xFFF3F3F4),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                width: 40,
                                height: 46.4,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: Color(0xFFE6E6F0),
                                ),
                                child: IconButton(
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            ExpenseAnalyticsPage(),
                                      ),
                                    );
                                  },
                                  icon: Icon(
                                    Icons.payments_rounded,
                                    color: Color(0xFF006D33),
                                  ),
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                'Expenses',
                                style: GoogleFonts.hankenGrotesk(
                                  fontSize: 12,
                                  color: Color(0xFF1A1C1C),
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                SizedBox(height: 24),
                Center(
                  child: Container(
                    width: 320,
                    //height: 184,
                    padding: EdgeInsets.symmetric(horizontal: 24, vertical: 24),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF3F3F4),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Weekly Expenses',
                              style: GoogleFonts.hankenGrotesk(
                                fontSize: 20,
                                color: Color(0xFF1A1C1C),
                              ),
                            ),
                            Text(
                              '\$1,240.50',
                              style: GoogleFonts.hankenGrotesk(
                                fontSize: 14,
                                color: Color(0xFF3C4A3D),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 24),

                        //SizedBox(height: 24,),
                        SizedBox(
                          width: double.infinity,
                          // height: 96,
                          child: Column(
                            children: [
                              Align(
                                alignment: Alignment.center,
                                child: Container(
                                  width: 28.81,
                                  height: 19,
                                  padding: EdgeInsets.symmetric(
                                    vertical: 2,
                                    horizontal: 6,
                                  ),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(2),
                                    color: Color(0xFF1A1C1C),
                                  ),
                                  child: FittedBox(
                                    child: Text(
                                      'Wed',
                                      style: GoogleFonts.hankenGrotesk(
                                        fontSize: 15,
                                        color: Color(0xFFF9F9F9),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: List.generate(analysis.length, (
                                  index,
                                ) {
                                  return Expanded(
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 5,
                                      ),
                                      child: Container(
                                        height: analysis[index],
                                        decoration: BoxDecoration(
                                          color: index == 3
                                              ? Colors.amber
                                              : Colors.green,
                                          borderRadius: BorderRadius.circular(
                                            5,
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                }),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 2),
                        Row(
                          children: List.generate(days.length, (index) {
                            return Expanded(
                              child: Padding(
                                padding: EdgeInsetsGeometry.symmetric(
                                  horizontal: 5,
                                ),
                                child: Center(
                                  child: Text(
                                    days[index],
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey,
                                    ),
                                  ),
                                ),
                              ),
                            );
                          }),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 24),
                Center(
                  child: Container(
                    width: 320,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF3F3F4),
                      borderRadius: BorderRadius.circular(8),
                    ),

                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Recent Activity',
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: Colors.black45,
                              ),
                            ),
                            SizedBox(width: 8),
                            GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => Historypage(),
                                  ),
                                );
                              },
                              child: Text(
                                'See All',
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                          ],
                        ),
                        Divider(color: Color(0xFFE2E2E2)),
                        history(
                          icon: Icons.computer,
                          title: 'Dell',
                          subtitle: 'Oct 24, 2023',
                          amount: r'-$1,299.00',
                        ),
                        Divider(color: Color(0xFFE2E2E2)),
                        history(
                          icon: Icons.airplanemode_active,
                          title: 'JFK',
                          subtitle: 'Oct 24, 2023',
                          amount: r'-$1,299.00',
                        ),
                        Divider(color: Color(0xFFE2E2E2)),
                        history(
                          icon: Icons.apple,
                          title: 'Apple Store',
                          subtitle: 'Oct 24, 2023',
                          amount: r'-$1,299.00',
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
