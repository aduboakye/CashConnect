import 'package:cashconnect_fanancial_suite/saiving%20vault/confirmGoal.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Updategoal extends StatefulWidget {
  const Updategoal({super.key});

  @override
  State<Updategoal> createState() => _UpdategoalState();
}

class _UpdategoalState extends State<Updategoal> {
  List<String> keypadkeys = [
    '1',
    '2',
    '3',
    '4',
    '5',
    '6',
    '7',
    '8',
    '9',
    '0',
    '.',
    '⌫',
  ];
  Widget keypad() {
    return GridView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: keypadkeys.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        mainAxisExtent: 60,
      ),
      itemBuilder: (context, index) {
        final key = keypadkeys[index];
        return TextButton(
          onPressed: () {
            debugPrint('key is press : $key');
          },
          style: TextButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            backgroundColor: Color(0xFFFFFFFF)
          ),
          child: Text(
            key,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1A1C1C),
            ),
          ),
        );
      },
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
          icon: Icon(Icons.arrow_back),
          color: Color(0xFF3C4A3D),
        ),
        title: Text(
          'Update Goal',
          style: GoogleFonts.hankenGrotesk(
            color: Color(0xFF1A1C1C),
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsetsGeometry.symmetric(vertical: 48,horizontal: 20),
          child: Column(
            children: [
              Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 48),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      IntrinsicWidth(
                        child: TextField(
                          textAlign: TextAlign.center,
                          textAlignVertical: TextAlignVertical.center,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          style: GoogleFonts.hankenGrotesk(
                            color: const Color(0xFF1A1C1C),
                            fontWeight: FontWeight.bold,
                            fontSize: 48,
                          ),
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            isDense: true,
                            contentPadding: EdgeInsets.zero,
                            prefixIconConstraints: const BoxConstraints(
                              minWidth: 36,
                              minHeight: 48,
                            ),
                            prefixIcon: const Icon(
                              Icons.attach_money,
                              color: Color(0xFF1A1C1C),
                              size: 40,
                            ),
                            hintText: '00',
                            hintStyle: GoogleFonts.hankenGrotesk(
                              color: const Color(0xFF1A1C1C),
                              fontWeight: FontWeight.bold,
                              fontSize: 48,
                            ),
                          ),
                        ),
                      ),
                      Text(
                        'New Savings Target',
                        style: GoogleFonts.hankenGrotesk(
                          color: const Color(0xFF5E5E5E),
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 24),

                      Container(
                        width: 350,
                        padding: const EdgeInsets.symmetric(
                          vertical: 16,
                          horizontal: 12,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF3F3F4),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'CURRENT BALANCE',
                                  style: GoogleFonts.hankenGrotesk(
                                      color: const Color(0xFF5E5E5E),
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700
                                  ),
                                ),
                                Text(
                                  r'$4,250.00',
                                  style: GoogleFonts.jetBrainsMono(
                                    color: const Color(0xFF1A1C1C),
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 8,),
                            LinearProgressIndicator(
                              value: 0.86,
                              borderRadius: BorderRadius.circular(12),
                              minHeight: 10,
                              color: Color(0xFF00D66B),
                              backgroundColor: Color(0xFFE2E2E2),
                            ),
                            SizedBox(height: 8,),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  '83% to goal',
                                  style: GoogleFonts.hankenGrotesk(
                                    color: const Color(0xFF006D33),
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700
                                  ),
                                ),
                                Text(
                                  r'Target: $15,000',
                                  style: GoogleFonts.hankenGrotesk(
                                    color: const Color(0xFF5E5E5E),
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700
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
              ),
              SizedBox(height: 24,),
              keypad(),
              SizedBox(height: 24,),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> const Confirmgoal()));
                },
                style: ElevatedButton.styleFrom(
                  fixedSize: const Size(348, 60),
                  backgroundColor: const Color(0xFFFAE500),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),

                child: Text(
                  'Confirm New Goal',
                  style: GoogleFonts.hankenGrotesk(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF1F1C00),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
