import 'package:cashconnect_fanancial_suite/Expense%20Analytics/Expense_analytics_page.dart';
import 'package:cashconnect_fanancial_suite/TransferPage/cashpayTransferdashboard.dart';
import 'package:cashconnect_fanancial_suite/cashpay%20Dashboard/cashpay_dashboard.dart';
import 'package:cashconnect_fanancial_suite/saiving%20vault/saving_vault.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Transactionhistory extends StatefulWidget {
  const Transactionhistory({super.key});

  @override
  State<Transactionhistory> createState() => _HistorypageState();
}

class _HistorypageState extends State<Transactionhistory> {


  int selected = 0;
  Widget transactionHistory({
    required String title,
    required String subtitle,
    required String amount,
    required IconData icon,
    Color? color,
    required String date
  }) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 16,horizontal: 16),
      decoration: BoxDecoration(
        color: Color(0xFFFFFFFF),
        borderRadius: BorderRadius.circular(8)
      ),
      child: Column(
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
      
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    amount,
                    style: GoogleFonts.hankenGrotesk(
                      fontSize: 20,
                      color: color,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    date,
                    style: GoogleFonts.jetBrainsMono(
                      fontSize: 14,
                      color: color,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: (){
          Navigator.pop(context);
        }, icon: Icon(Icons.arrow_back)),
        title: Text(
          'Transaction History',
          style: GoogleFonts.hankenGrotesk(
            color: Color(0xFF1A1C1C),
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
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
                  SearchBar(

                    leading: Icon(Icons.search_rounded),
                    hintText: 'Search transactions...',
                    hintStyle: WidgetStatePropertyAll(
                      GoogleFonts.hankenGrotesk(color: Color(0xFF5E5E5E),fontSize: 16)
                    ),
                    elevation: WidgetStatePropertyAll(1),
                    shape: WidgetStatePropertyAll(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)
                      )
                    ),
                  ), 
                  SizedBox(height: 24),

                ],
              ),
            ),
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
               // border: Border.all(color: Color(0xFFBBCBB9)),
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
                      date: 'Oct 26'
                  ),
                  SizedBox(height: 12),
                  transactionHistory(
                    icon: Icons.airplanemode_active,
                    title: 'Starbucks',
                    subtitle: 'Oct 27, 08:30 AM • Food',
                    amount: r'-$100',
                      date: 'Oct 26'
                  ),
                  SizedBox(height: 12),
                  transactionHistory(
                    icon: Icons.apple,
                    title: 'Whole Foods',
                    subtitle: 'Oct 22, 17:45 PM • Groceries',
                    amount: r'-$70',
                      date: 'Oct 26'
                  ),
                  SizedBox(height: 12),
                  transactionHistory(
                    icon: Icons.apple,
                    title: 'TechCorp Inc.',
                    subtitle: 'Oct 28, 09:00 AM • Salary',
                    amount: r'+$1,299.00',
                    color: Color(0xFF006D33),
                      date: 'Oct 26'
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
                    subtitle: 'Travel',
                    amount: r'-$1,299.00',
                    date: 'Oct 26'
                  ),
                  SizedBox(height: 12),
                  transactionHistory(
                    icon: Icons.airplanemode_active,
                    title: 'Starbucks',
                    subtitle: 'Food',
                    amount: r'-$100',
                      date: 'Oct 26'
                  ),
                  SizedBox(height: 12),
                  transactionHistory(
                    icon: Icons.apple,
                    title: 'Whole Foods',
                    subtitle: 'Groceries',
                    amount: r'-$70',
                      date: 'Oct 26'
                  ),
                  SizedBox(height: 12),
                  transactionHistory(
                    icon: Icons.apple,
                    title: 'TechCorp Inc.',
                    subtitle: 'Salary',
                    amount: r'+$1,299.00',
                    color: Color(0xFF006D33),
                      date: 'Oct 26'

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
