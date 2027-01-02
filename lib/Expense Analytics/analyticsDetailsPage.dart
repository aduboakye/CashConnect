import 'package:cashconnect_fanancial_suite/Expense%20Analytics/Expense_analytics_page.dart';
import 'package:cashconnect_fanancial_suite/Expense%20Analytics/transactionHistory.dart';
import 'package:cashconnect_fanancial_suite/TransferPage/cashpayTransferdashboard.dart';
import 'package:cashconnect_fanancial_suite/cashpay%20Dashboard/cashpay_dashboard.dart';
import 'package:cashconnect_fanancial_suite/saiving%20vault/saving_vault.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:dotted_line/dotted_line.dart';

class Analyticsdetailspage extends StatefulWidget {
  const Analyticsdetailspage({super.key});

  @override
  State<Analyticsdetailspage> createState() => _AnalyticsdetailspageState();
}

class _AnalyticsdetailspageState extends State<Analyticsdetailspage> {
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
  final List<double> analysis = [18, 98, 45, 33, 93, 75, 3];
  final List<String> days = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];
  Widget AnalysisDetails({
    required IconData icon,
    required String Titlename,
    required String amount,
    required String percentage,
    required double progressingBarValue,
    required Color forecolor,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF9F9F9),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Color(0xFF3C4A3D).withValues(alpha: 0.2)),
      ),
      child: ListTile(
        contentPadding: EdgeInsets.zero,

        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: const Color(0xFFE8E8E8),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: const Color(0xFF3C4A3D), size: 24),
        ),

        title: Row(
          children: [
            Expanded(
              child: Text(
                Titlename,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.hankenGrotesk(
                  color: const Color(0xFF1A1C1C),
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),

            const SizedBox(width: 8),

            Text(
              amount,
              style: GoogleFonts.jetBrainsMono(
                color: const Color(0xFF1A1C1C),
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),

        subtitle: Row(
          children: [
            Expanded(
              child: LinearProgressIndicator(
                value: progressingBarValue,
                color: forecolor,
                backgroundColor: const Color(0xFFE8E8E8),
                minHeight: 4,
                borderRadius: BorderRadius.circular(5),
              ),
            ),

            const SizedBox(width: 8),

            Text(
              percentage,
              style: GoogleFonts.hankenGrotesk(
                color: const Color(0xFF1A1C1C),
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leadingWidth: double.infinity,
        leading: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: [
              IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: Icon(Icons.arrow_back),
                color: Color(0xFF006D33),
              ),
              Text(
                'CashPay',
                style: GoogleFonts.hankenGrotesk(
                  color: Color(0xFF006D33),
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        actionsPadding: EdgeInsets.symmetric(horizontal: 20),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.notifications_outlined),
          ),
          GestureDetector(
            onTap: () {},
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
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Analytics',
                style: GoogleFonts.hankenGrotesk(
                  color: Color(0xFF1A1C1C),
                  fontWeight: FontWeight.bold,
                  fontSize: 24,
                ),
              ),
              Text(
                'September 2024',
                style: GoogleFonts.hankenGrotesk(
                  color: Color(0xFF3C4A3D),
                  fontSize: 16,
                ),
              ),
              SizedBox(height: 24),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 24),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  gradient: RadialGradient(
                    radius: 0.5,
                    stops: [0.0, 1.0],
                    center: Alignment.topLeft,
                    colors: [Color(0xFF518060), Color(0xFF1A1C1C)],
                  ),
                ),
                child: Column(
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'TOTAL MONTHLY SPEND',
                              style: GoogleFonts.hankenGrotesk(
                                color: Color(0xFFE2E2E2),
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              '\$3,429.50',
                              style: GoogleFonts.hankenGrotesk(
                                color: Color(0xFFFFFFFF),
                                fontSize: 48,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ],
                        ),
                        Expanded(
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: Color(0xFFE2E2E2).withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.arrow_downward,
                                  color: Color(0xFFFAE500),
                                  size: 16,
                                ),
                                Text(
                                  '-4.2%',
                                  style: GoogleFonts.jetBrainsMono(
                                    color: Color(0xFFFFFFFF),
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          child: Text(
                            'vs last month (\$3,580)',
                            style: GoogleFonts.hankenGrotesk(
                              color: Color(0xFFE2E2E2),
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        Container(
                          child: Row(
                            children: [
                              Icon(
                                Icons.circle,
                                size: 10,
                                color: Color(0xFF00D66B),
                              ),
                              SizedBox(width: 4),
                              Icon(
                                Icons.circle,
                                size: 10,
                                color: Color(0xFFE2E2E2).withValues(alpha: 0.2),
                              ),
                              SizedBox(width: 4),

                              Icon(
                                Icons.circle,
                                size: 10,
                                color: Color(0xFFE2E2E2).withValues(alpha: 0.2),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24),
              Container(
                padding: EdgeInsets.symmetric(vertical: 12, horizontal: 12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: Color(0xFF3C4A3D).withValues(alpha: 0.2),
                  ),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'This Week',
                          style: GoogleFonts.hankenGrotesk(
                            color: Color(0xFF1A1C1C),
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          '\$482.10',
                          style: GoogleFonts.jetBrainsMono(
                            color: Color(0xFF3C4A3D),
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 12),
                    DottedLine(
                      direction: Axis.horizontal,
                      lineLength: double.infinity,
                      lineThickness: 1,
                      dashLength: 4,
                      dashGapLength: 4,
                      dashColor: Color(0xFFBBCBB9),
                    ),
                    SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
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
                            children: List.generate(analysis.length, (index) {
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
                                      borderRadius: BorderRadius.circular(5),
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
              SizedBox(height: 12),
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // First container
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: const Color(
                              0xFF3C4A3D,
                            ).withValues(alpha: 0.2),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 32,
                              height: 32,
                              decoration: BoxDecoration(
                                color: const Color(
                                  0xFF00D66B,
                                ).withValues(alpha: 0.2),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(
                                Icons.restaurant,
                                color: Color(0xFF00D66B),
                                size: 18,
                              ),
                            ),

                            const SizedBox(height: 8),

                            Text(
                              'Highest Spend',
                              style: GoogleFonts.hankenGrotesk(
                                color: const Color(0xFF3C4A3D),
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                              ),
                            ),

                            Text(
                              'Dining',
                              style: GoogleFonts.hankenGrotesk(
                                color: const Color(0xFF1A1C1C),
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                              ),
                            ),

                            const SizedBox(height: 8),

                            Text(
                              r'$840.20',
                              style: GoogleFonts.jetBrainsMono(
                                color: const Color(0xFF3C4A3D),
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // Space between the containers
                    const SizedBox(width: 12),

                    // Second container
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: const Color(
                              0xFF3C4A3D,
                            ).withValues(alpha: 0.2),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 32,
                              height: 32,
                              decoration: BoxDecoration(
                                color: const Color(
                                  0xFFFAE500,
                                ).withValues(alpha: 0.2),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(
                                Icons.account_balance_wallet,
                                color: Color(0xFFCDBC00),
                                size: 18,
                              ),
                            ),

                            const SizedBox(height: 8),

                            Text(
                              'Budget Left',
                              style: GoogleFonts.hankenGrotesk(
                                color: const Color(0xFF3C4A3D),
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                              ),
                            ),

                            Text(
                              r'$570.50',
                              style: GoogleFonts.hankenGrotesk(
                                color: const Color(0xFF1A1C1C),
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                              ),
                            ),

                            const SizedBox(height: 8),

                            const Spacer(),

                            LinearProgressIndicator(
                              value: 0.6,
                              minHeight: 6,
                              color: const Color(0xFFCDBC00),
                              borderRadius: BorderRadius.circular(6),
                              backgroundColor: const Color(0xFFE2E2E2),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'By Category',
                    style: GoogleFonts.hankenGrotesk(
                      color: const Color(0xFF1A1C1C),
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      //TODDO Navigation
                    },
                    child: Text(
                      'See All',
                      style: GoogleFonts.hankenGrotesk(
                        color: const Color(0xFF006D33),
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12),
              AnalysisDetails(
                icon: Icons.restaurant,
                Titlename: 'Dining',
                amount: r'$840.20',
                percentage: '60%',
                progressingBarValue: 0.6,
                forecolor: const Color(0xFF00D66B),
              ),

              const SizedBox(height: 12),

              AnalysisDetails(
                icon: Icons.shopping_bag_outlined,
                Titlename: 'Shopping',
                amount: r'$450.00',
                percentage: '40%',
                progressingBarValue: 0.4,
                forecolor: const Color(0xFFFAE500),
              ),

              const SizedBox(height: 12),

              AnalysisDetails(
                icon: Icons.directions_car_outlined,
                Titlename: 'Transportation',
                amount: r'$250.00',
                percentage: '25%',
                progressingBarValue: 0.25,
                forecolor: const Color(0xFF006D33),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
