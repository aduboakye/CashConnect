import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DepositFund extends StatefulWidget {
  const DepositFund({super.key});

  @override
  State<DepositFund> createState() => _DepositFundState();
}

class _DepositFundState extends State<DepositFund> {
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
              borderRadius: BorderRadius.circular(12)
            )
             ),
          child: Text(
            key,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w600,color: Color(0xFF1A1C1C)),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFFFFFF),
      appBar: AppBar(
        leading: IconButton(onPressed: () {}, icon: Icon(Icons.arrow_back)),
        centerTitle: false,
        title: Text(
          'Deposit Funds',
          style: GoogleFonts.hankenGrotesk(
            color: Color(0xFF1A1C1C),
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 95),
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

                      const SizedBox(height: 24),

                      Container(
                        padding: const EdgeInsets.symmetric(
                          vertical: 16,
                          horizontal: 12,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF3F3F4),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Available Balance: ',
                              style: GoogleFonts.hankenGrotesk(
                                color: const Color(0xFF5E5E5E),
                                fontSize: 16,
                              ),
                            ),
                            Text(
                              r'$4,250.00',
                              style: GoogleFonts.jetBrainsMono(
                                color: const Color(0xFF1A1C1C),
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              keypad(),
            ],
          ),
        ),
      ),
    );
  }
}
