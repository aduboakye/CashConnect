import 'package:cashconnect_fanancial_suite/Expense%20Analytics/Expense_analytics_page.dart';
import 'package:cashconnect_fanancial_suite/TransferPage/cashpayTransferdashboard.dart';
import 'package:cashconnect_fanancial_suite/cashpay%20Dashboard/cashpay_dashboard.dart';
import 'package:cashconnect_fanancial_suite/saiving%20vault/saving_vault.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Userprofilepage extends StatefulWidget {
  const Userprofilepage({super.key});

  @override
  State<Userprofilepage> createState() => _UserprofilepageState();
}

class _UserprofilepageState extends State<Userprofilepage> {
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
  Widget settings({
    required IconData icon,
    required String title,
    String? subtitle,
    bool selected = true,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFFFF),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: selected ? Color(0xFF006D33).withValues(alpha: 0.2) : Color(0xFFFAE500),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: selected ? Color(0xFF006D33) :Color(0xFF1A1C1C), size: 24),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.hankenGrotesk(
                    color: const Color(0xFF1A1C1C),
                    fontWeight: FontWeight.w700,
                    fontSize: 20,
                  ),
                ),

                if (subtitle != null) ...[
                  const SizedBox(height: 4),

                  Text(
                    subtitle,
                    style: GoogleFonts.hankenGrotesk(
                      color: const Color(0xFF3C4A3D),
                      fontWeight: FontWeight.w700,
                      fontSize: 12,
                    ),
                  ),
                ],
              ],
            ),
          ),

          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.keyboard_arrow_right,
              color: Color(0xFF3C4A3D),
              size: 24,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
        
              children: [
                Container(
                  padding: EdgeInsets.only(top: 32, bottom: 24),
                  child: Center(
                    child: Column(
                      children: [
                        Stack(
                          clipBehavior: Clip.none,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.asset('images/img_1.png'),
                            ),
                            Positioned(
                              bottom: -5,
                              right: 0,
                              child: Container(
                                width: 32,
                                height: 32,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: Color(0xFF00D66B),
                                ),
                                child: Center(
                                  child: IconButton(
                                    onPressed: () {},
                                    icon: Icon(
                                      Icons.edit,
                                      size: 16,
                                      color: Color(0xFF005627),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 16),
                        Text(
                          'Elena Rodriguez',
                          style: GoogleFonts.hankenGrotesk(
                            color: Color(0xFF1A1C1C),
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'elena.rodriguez@example.com',
                          style: GoogleFonts.hankenGrotesk(
                            color: Color(0xFF3C4A3D),
                            fontSize: 16,
                          ),
                        ),
                        SizedBox(height: 16),
                        Container(
                          width: 160,
                          padding: EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 16,
                          ),
                          decoration: BoxDecoration(
                            color: Color(0xFFFAE500),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.star,
                                color: Color(0xFF1F1C00),
                                size: 11.67,
                              ),
                              SizedBox(width: 7),
                              Text(
                                'Pro Tier Member',
                                style: GoogleFonts.hankenGrotesk(
                                  color: Color(0xFF1F1C00),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 24),
                settings(icon: Icons.security, title: 'Security & Privacy'),
                SizedBox(height: 12),
                settings(icon: Icons.notifications, title: 'Notifications'),
                SizedBox(height: 12),
                settings(icon: Icons.cookie, title: 'App Appearance'),
                SizedBox(height: 12),
                settings(icon: Icons.help, title: 'Help & Support'),
                SizedBox(height: 12),
                settings(icon: Icons.account_balance,
                    title: 'Linked Accounts',
                  subtitle: '2 Active Connections'
                ),
                SizedBox(height: 12),
                settings(icon: Icons.star,
                    title: 'Subscription Plan',
                    subtitle: 'Manage Pro Tier',
                  selected: false,
                ),
                SizedBox(height: 24),
                TextButton.icon(onPressed: (){}, 
                    icon: Icon(Icons.login,color: Color(0xFFBA1A1A),),
                  label: Text('Sign Out',style: GoogleFonts.hankenGrotesk(color: Color(0xFFBA1A1A),fontWeight: FontWeight.w700 ,fontSize: 12),),
                )

              ],
            ),
          ),
        ),
      ),
    );
  }
}
