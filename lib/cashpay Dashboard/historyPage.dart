import 'package:cashconnect_fanancial_suite/Expense%20Analytics/Expense_analytics_page.dart';
import 'package:cashconnect_fanancial_suite/TransferPage/cashpayTransferdashboard.dart';
import 'package:cashconnect_fanancial_suite/cashpay%20Dashboard/cashpay_dashboard.dart';
import 'package:cashconnect_fanancial_suite/saiving%20vault/saving_vault.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Historypage extends StatefulWidget {
  const Historypage({super.key});

  @override
  State<Historypage> createState() => _HistorypageState();
}

class _HistorypageState extends State<Historypage> {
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
  Widget transactionHistory({
    required String title,
    required String subtitle,
    required String amount,
    required IconData icon,
    Color? color,
  }) {
    return Column(
      children: [
        Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: Color(0xFFEEEEEE),
                borderRadius: BorderRadius.circular(10),
              ),

              child: Icon(icon, color: Color(0xFF1A1C1C)),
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
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: GoogleFonts.hankenGrotesk(
                      fontSize: 12,
                      color: Color(0xFF3C4A3D),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 8),

            Text(
              amount,
              style: GoogleFonts.hankenGrotesk(
                fontSize: 20,
                color: color,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ],
    );
  }

  int SelectedInt = 0;

  List<String> historyOption = ['All', 'Income', 'Expenses'];

  Widget history() {
    return Row(
      spacing: 8,
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(historyOption.length, (index) {
        final bool isSelected = SelectedInt == index;
        final text = historyOption[index];

        return TextButton(
          onPressed: () {
            setState(() {
              SelectedInt = index;
            });
          },
          style: TextButton.styleFrom(
            backgroundColor: isSelected
                ? const Color(0xFF1A1C1C)
                : const Color(0xFFFFFFFF),

            foregroundColor: isSelected
                ? const Color(0xFFFFFFFF)
                : const Color(0xFF1A1C1C),

            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide(
                color: isSelected
                    ? Colors.transparent
                    : const Color(0xFFBBCBB9),
                width: 1,
              ),
            ),
          ),
          child: Text(
            text,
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
        leadingWidth: double.infinity,
        leading: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            'CashPay',
            style: GoogleFonts.hankenGrotesk(
              color: Color(0xFF006D33),
              fontWeight: FontWeight.bold,
              fontSize: 24,
            ),
          ),
        ),
        actionsPadding: EdgeInsets.symmetric(horizontal: 20),
        actions: [
          IconButton(
            onPressed: () {},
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
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: Image.asset(
              'images/border.png',
              width: 30,
              height: 30,
              fit: BoxFit.contain,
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
              MaterialPageRoute(
                builder: (context) => const CashpayDashboard(),
              ),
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
              MaterialPageRoute(
                builder: (context) => const SavingVault(),
              ),
            );
          }
          else if (index == 3) {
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
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Color(0xFFBBCBB9)),
              ),
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Column(
                children: [
                  SizedBox(
                    width: 348,
                    height: 49,
                    child: TextField(
                      textAlignVertical: TextAlignVertical.center,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: const Color(0xFFEEEEEE),

                        prefixIcon: const Icon(
                          Icons.search_rounded,
                          color: Color(0xFF6B7280),
                        ),

                        hintText: 'Search transactions...',
                        hintStyle: GoogleFonts.hankenGrotesk(
                          color: const Color(0xFF6B7280),
                          fontSize: 16,
                        ),

                        // Normal horizontal line
                        enabledBorder: const UnderlineInputBorder(
                          borderSide: BorderSide(
                            color: Color(0xFFBBCBB9),
                            width: 1,
                          ),
                        ),

                        // Horizontal line when tapped
                        focusedBorder: const UnderlineInputBorder(
                          borderSide: BorderSide(
                            color: Color(0xFFBBCBB9),
                            width: 2,
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 24),
                  history(),
                ],
              ),
            ),
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                border: Border.all(color: Color(0xFFBBCBB9)),
              ),
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Text(
                'OCTOBER 2026',
                style: GoogleFonts.hankenGrotesk(
                  color: Color(0xFF3C4A3D),
                  fontSize: 12,
                ),
              ),
            ),
            Container(
              decoration: BoxDecoration(),
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Column(
                children: [
                  transactionHistory(
                    icon: Icons.computer,
                    title: 'Delta Airlines',
                    subtitle: 'Oct 25, 14:15 PM • Travel',
                    amount: r'-$1,299.00',
                  ),
                  SizedBox(height: 12),
                  transactionHistory(
                    icon: Icons.airplanemode_active,
                    title: 'Starbucks',
                    subtitle: 'Oct 27, 08:30 AM • Food',
                    amount: r'-$100',
                  ),
                  SizedBox(height: 12),
                  transactionHistory(
                    icon: Icons.apple,
                    title: 'Whole Foods',
                    subtitle: 'Oct 22, 17:45 PM • Groceries',
                    amount: r'-$70',
                  ),
                  SizedBox(height: 12),
                  transactionHistory(
                    icon: Icons.apple,
                    title: 'TechCorp Inc.',
                    subtitle: 'Oct 28, 09:00 AM • Salary',
                    amount: r'+$1,299.00',
                    color: Color(0xFF006D33),
                  ),
                ],
              ),
            ),
            Container(
              width: double.infinity,
              decoration: BoxDecoration(color: Color(0xFFF9F9F9)),
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Text(
                'SEPTEMBER 2027',
                style: GoogleFonts.hankenGrotesk(
                  color: Color(0xFF3C4A3D),
                  fontSize: 12,
                ),
              ),
            ),
            Container(
              decoration: BoxDecoration(),
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Column(
                children: [
                  transactionHistory(
                    icon: Icons.computer,
                    title: 'Delta Airlines',
                    subtitle: 'Oct 25, 14:15 PM • Travel',
                    amount: r'-$1,299.00',
                  ),
                  SizedBox(height: 12),
                  transactionHistory(
                    icon: Icons.airplanemode_active,
                    title: 'Starbucks',
                    subtitle: 'Oct 27, 08:30 AM • Food',
                    amount: r'-$100',
                  ),
                  SizedBox(height: 12),
                  transactionHistory(
                    icon: Icons.apple,
                    title: 'Whole Foods',
                    subtitle: 'Oct 22, 17:45 PM • Groceries',
                    amount: r'-$70',
                  ),
                  SizedBox(height: 12),
                  transactionHistory(
                    icon: Icons.apple,
                    title: 'TechCorp Inc.',
                    subtitle: 'Oct 28, 09:00 AM • Salary',
                    amount: r'+$1,299.00',
                    color: Color(0xFF006D33),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
