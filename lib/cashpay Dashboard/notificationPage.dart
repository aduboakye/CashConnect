import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Notificationpage extends StatefulWidget {
  const Notificationpage({super.key});

  @override
  State<Notificationpage> createState() => _NotificationpageState();
}

class _NotificationpageState extends State<Notificationpage> {
  Widget notificationBody({
    required IconData notificationIcon,
    required String notificationTitle,
    required String time,
    required String notificationBody,
    required Color notificationIconBackgroundcolor,
    Color? notificationIconcolor,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 24,
        vertical: 24,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFF3F3F4),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Notification icon
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: notificationIconBackgroundcolor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              notificationIcon,
              size: 24,
              color: notificationIconcolor,
            ),
          ),

          const SizedBox(width: 12),

          // Title and description
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  notificationTitle,
                  style: GoogleFonts.hankenGrotesk(
                    color: const Color(0xFF1A1C1C),
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  notificationBody,
                  style: GoogleFonts.hankenGrotesk(
                    color: const Color(0xFF3C4A3D),
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 8),

          // Notification time
          Text(
            time,
            style: GoogleFonts.jetBrainsMono(
              color: const Color(0xFF3C4A3D),
              fontSize: 12,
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
        leading: IconButton(onPressed: () {
          Navigator.pop(context);
        }, icon: Icon(Icons.arrow_back)),
        title: Text(
          'Notifications',
          style: GoogleFonts.hankenGrotesk(
            color: Color(0xFF1A1C1C),
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsetsGeometry.only(left: 20, right: 20, top: 48),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Today',
                style: GoogleFonts.hankenGrotesk(
                  color: Color(0xFF3C4A3D),
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
              notificationBody(
                notificationIcon: Icons.warning_amber,
                notificationIconcolor: Color(0xFF93000A),
                notificationTitle: 'Low Balance Alert',
                time: '2m ago',
                notificationBody:
                    'Your balance is below \$50.00. Consider topping up to avoid…',
                notificationIconBackgroundcolor: Color(0xFFFFDAD6),
              ),
              SizedBox(height: 12,),
              notificationBody(
                notificationIcon: Icons.loyalty_outlined,
                notificationIconcolor: Color(0xFF1F1C00),
                notificationTitle: 'New Offer Just for You',
                time: '1h ago',
                notificationBody:
                'Get 5% cashback at Starbucks this week. Activate now in your',
                notificationIconBackgroundcolor: Color(0xFFFAE500),
              ),
              SizedBox(height: 48,),
              notificationBody(
                notificationIcon: Icons.shield,
                notificationIconcolor: Color(0xFFF9F9F9),
                notificationTitle: 'Security Alert',
                time: 'Yesterday',
                notificationBody:
                "A new device logged into your account from San Francisco,… CA. Review your activity if this wasn't you.",
                notificationIconBackgroundcolor: Color(0xFF1A1C1C),
              ),
              SizedBox(height: 12,),
              notificationBody(
                notificationIcon: Icons.payments_outlined,
                notificationIconcolor: Color(0xFF005627),
                notificationTitle: 'New Offer Just for You',
                time: '1h ago',
                notificationBody:
                'Get 5% cashback at Starbucks this week. Activate now in your',
                notificationIconBackgroundcolor: Color(0xFF00D66B),
              ),

            ],
          ),
        ),
      ),
    );
  }
}
