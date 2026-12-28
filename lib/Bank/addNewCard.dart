import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Addnewcard extends StatefulWidget {
  const Addnewcard({super.key});

  @override
  State<Addnewcard> createState() => _AddnewcardState();
}

class _AddnewcardState extends State<Addnewcard> {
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
            backgroundColor: Color(0xFFFFFFFF),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(4),
            ),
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
        ),
        centerTitle: false,
        title: Text(
          'Add New Card',
          style: GoogleFonts.hankenGrotesk(
            color: Color(0xFF1A1C1C),
            fontSize: 20,
            fontWeight: FontWeight.w900,
          ),
        ),
        actionsPadding: EdgeInsets.symmetric(horizontal: 20),
        actions: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Color(0xFF006D33),
            ),
            child: Icon(
              Icons.person_outline,
              color: Color(0xFFFFFFFF),
              size: 15,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsetsGeometry.symmetric(horizontal: 20),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  color: const Color(0xFF2F3131),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      left: 206,
                      top: -48,
                      child: Container(
                        width: 192,
                        height: 192,
                        decoration: BoxDecoration(
                          gradient: RadialGradient(
                            radius: 0.5,
                            colors: [
                              Color(0xFF006D33).withValues(alpha: 0.5),
                              Color(0x00006D33),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsetsGeometry.symmetric(
                        horizontal: 24,
                        vertical: 24,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                child: Row(
                                  children: [
                                    Container(
                                      width: 44,
                                      height: 32,
                                      padding: const EdgeInsets.all(5),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFE6C84A),
                                        borderRadius: BorderRadius.circular(5),
                                      ),
                                      child: Container(
                                        decoration: const BoxDecoration(
                                          color: Color(0xFFCFAE3C),
                                          border: Border.symmetric(
                                            horizontal: BorderSide(
                                              color: Color(0xFFB08F2A),
                                              width: 2,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    const RotatedBox(
                                      quarterTurns: 1,
                                      child: Icon(
                                        Icons.contactless_outlined,
                                        color: Colors.white70,
                                        size: 28,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                child: Row(
                                  children: [
                                    Container(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 4,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Color(
                                          0xFFFFFFFF,
                                        ).withValues(alpha: 0.2),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Text(
                                        'VISA',
                                        style: GoogleFonts.hankenGrotesk(
                                          color: Color(0xFFFFFFFF),
                                          fontSize: 20,
                                          fontWeight: FontWeight.w900,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 16),
                          Text(
                            'CARD NUMBER',
                            style: GoogleFonts.jetBrainsMono(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFFF0F1F1),
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            '4532 8921 7340 4288',
                            style: GoogleFonts.jetBrainsMono(
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFFFFFFFF),
                            ),
                          ),
                          SizedBox(height: 16),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'CARD NUMBER',
                                style: GoogleFonts.jetBrainsMono(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFFF0F1F1),
                                ),
                              ),
                              SizedBox(height: 4),

                              Container(
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'EXPIRES',
                                      style: GoogleFonts.jetBrainsMono(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w600,
                                        color: Color(0xFFF0F1F1),
                                      ),
                                    ),
                                    SizedBox(width: 12),
                                    Text(
                                      'CVC',
                                      style: GoogleFonts.jetBrainsMono(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w600,
                                        color: Color(0xFFF0F1F1),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'ELENA RODRIGUEZ',
                                style: GoogleFonts.jetBrainsMono(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFFFFFFFF),
                                ),
                              ),
                              Container(
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      '08/28',
                                      style: GoogleFonts.jetBrainsMono(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                        color: Color(0xFFFFFFFF),
                                      ),
                                    ),
                                    SizedBox(width: 12),
                                    Text(
                                      '•••',
                                      style: GoogleFonts.jetBrainsMono(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                        color: Color(0xFFFFFFFF),
                                      ),
                                    ),
                                  ],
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
              SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFF3F3F4),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: ListTile(
                  contentPadding: EdgeInsets.zero,
                  horizontalTitleGap: 8,
                  minLeadingWidth: 36,

                  leading: Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: const Color(0xFF00D66B).withValues(alpha: 0.20),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: const Icon(
                      Icons.verified_user_outlined,
                      color: Color(0xFF005627),
                    ),
                  ),

                  title: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'PCI-DSS Level 1 & Micro-Tokenized',
                      maxLines: 1,
                      style: GoogleFonts.hankenGrotesk(
                        color: const Color(0xFF1A1C1C),
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),

                  subtitle: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Zero plaintext card numbers saved on device',
                      maxLines: 1,
                      style: GoogleFonts.jetBrainsMono(
                        color: const Color(0xFF3C4A3D),
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 24),
              /*Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,

                children: [
                  Text(
                    'CARD NUMBER',
                    style: GoogleFonts.hankenGrotesk(
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF3C4A3D),
                      fontSize: 12,
                    ),
                  ),
                  Container(
                    child: Row(
                      children: [
                        Icon(Icons.circle,size: 10,color: Color(0xFF006D33)),
                        SizedBox(width: 4,),
                        //Text('Autodetected: Visa Debit',style: GoogleFonts.jetBrainsMono(color: Color(0xFF006D33),fontSize: 11,fontWeight: FontWeight.bold),)

                      ],
                    ),
                  )
                ],
              ),*/
              Container(
                padding: EdgeInsetsGeometry.symmetric(
                  horizontal: 24,
                  vertical: 24,
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,

                          children: [
                            Text(
                              'CARD NUMBER',
                              style: GoogleFonts.hankenGrotesk(
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF3C4A3D),
                                fontSize: 12,
                              ),
                            ),
                            Container(
                              child: Row(
                                children: [
                                  Icon(Icons.circle,size: 10,color: Color(0xFF006D33)),
                                  SizedBox(width: 4,),
                                  Text('Autodetected: Visa Debit',style: GoogleFonts.jetBrainsMono(color: Color(0xFF006D33),fontSize: 11,fontWeight: FontWeight.bold),)

                                ],
                              ),
                            )
                          ],
                        ),
                        SizedBox(height: 3,),
                        TextField(
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: const Color(
                              0xFFF3F3F4,
                            ).withValues(alpha: 0.2),
                            prefixIcon: const Icon(
                              Icons.credit_card,
                              color: Color(0xFF3C4A3D),
                            ),
                            suffixIcon: const Icon(
                              Icons.camera_alt_outlined,
                              color: Color(0xFF006D33),
                            ),
                            hintText: '4532 8921 0000 4288',
                            hintStyle: GoogleFonts.jetBrainsMono(
                              color: const Color(
                                0xFF5E5E5E,
                              ).withValues(alpha: 0.2),
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),

                            // Normal border
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(4),
                              borderSide: const BorderSide(
                                color: Color(0xFFE2E2E2),
                                width: 1.5,
                              ),
                            ),

                            // Border when clicked
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(4),
                              borderSide: const BorderSide(
                                color: Color(0xFF006D33),
                                width: 1.5,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 24),
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Text(
                                    'EXPIRES',
                                    style: GoogleFonts.hankenGrotesk(
                                      color: Color(0xFF3C4A3D),
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  SizedBox(height: 3),

                                  TextField(
                                    decoration: InputDecoration(
                                      prefixIcon: Icon(
                                        Icons.calendar_today,
                                        color: Color(0xFF3C4A3D),
                                      ),
                                      filled: true,
                                      fillColor: const Color(
                                        0xFFF3F3F4,
                                      ).withValues(alpha: 0.2),

                                      hintText: 'MM/YY',
                                      hintStyle: GoogleFonts.jetBrainsMono(
                                        color: const Color(
                                          0xFF5E5E5E,
                                        ).withValues(alpha: 0.2),
                                        fontWeight: FontWeight.w600,
                                        fontSize: 14,
                                      ),

                                      // Normal border
                                      enabledBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(4),
                                        borderSide: const BorderSide(
                                          color: Color(0xFFE2E2E2),
                                          width: 1.5,
                                        ),
                                      ),

                                      // Border when clicked
                                      focusedBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(4),
                                        borderSide: const BorderSide(
                                          color: Color(0xFF006D33),
                                          width: 1.5,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        'SECURITY',
                                        style: GoogleFonts.hankenGrotesk(
                                          color: Color(0xFF3C4A3D),
                                          fontSize: 12,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      Icon(
                                        Icons.info_outline,
                                        color: Color(0xFF3C4A3D),
                                        size: 16,
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 3),
                                  TextField(
                                    decoration: InputDecoration(
                                      prefixIcon: Icon(
                                        Icons.lock_outline,
                                        color: Color(0xFF3C4A3D),
                                      ),
                                      filled: true,
                                      fillColor: const Color(
                                        0xFFF3F3F4,
                                      ).withValues(alpha: 0.2),
                                      suffixIconConstraints:
                                          const BoxConstraints(
                                            minWidth: 0,
                                            minHeight: 0,
                                          ),

                                      suffixIcon: Padding(
                                        padding: const EdgeInsets.only(
                                          right: 12,
                                        ),
                                        child: Center(
                                          widthFactor: 1,
                                          child: Text(
                                            'CVV',
                                            style: GoogleFonts.jetBrainsMono(
                                              color: const Color(0xFF3C4A3D),
                                              fontSize: 11,
                                            ),
                                          ),
                                        ),
                                      ),
                                      hintText: '•••',
                                      hintStyle: GoogleFonts.jetBrainsMono(
                                        color: const Color(
                                          0xFF5E5E5E,
                                        ).withValues(alpha: 0.2),
                                        fontWeight: FontWeight.w600,
                                        fontSize: 14,
                                      ),

                                      // Normal border
                                      enabledBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(4),
                                        borderSide: const BorderSide(
                                          color: Color(0xFFE2E2E2),
                                          width: 1.5,
                                        ),
                                      ),

                                      // Border when clicked
                                      focusedBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(4),
                                        borderSide: const BorderSide(
                                          color: Color(0xFF006D33),
                                          width: 1.5,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 24),
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Text(
                                    'POSTAL CODE',
                                    style: GoogleFonts.hankenGrotesk(
                                      color: Color(0xFF3C4A3D),
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  SizedBox(height: 3),

                                  TextField(
                                    decoration: InputDecoration(
                                      prefixIcon: Icon(
                                        Icons.location_on_outlined,
                                        color: Color(0xFF3C4A3D),
                                      ),
                                      filled: true,
                                      fillColor: const Color(
                                        0xFFF3F3F4,
                                      ).withValues(alpha: 0.2),

                                      hintText: '94107',
                                      hintStyle: GoogleFonts.jetBrainsMono(
                                        color: const Color(
                                          0xFF5E5E5E,
                                        ).withValues(alpha: 0.2),
                                        fontWeight: FontWeight.w600,
                                        fontSize: 14,
                                      ),

                                      // Normal border
                                      enabledBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(4),
                                        borderSide: const BorderSide(
                                          color: Color(0xFFE2E2E2),
                                          width: 1.5,
                                        ),
                                      ),

                                      // Border when clicked
                                      focusedBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(4),
                                        borderSide: const BorderSide(
                                          color: Color(0xFF006D33),
                                          width: 1.5,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Text(
                                    'COUNTRY',
                                    style: GoogleFonts.hankenGrotesk(
                                      color: Color(0xFF3C4A3D),
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  SizedBox(height: 3),
                                  TextField(
                                    decoration: InputDecoration(
                                      filled: true,
                                      fillColor: const Color(
                                        0xFFF3F3F4,
                                      ).withValues(alpha: 0.2),


                                      suffixIcon: Icon(
                                        Icons.keyboard_arrow_down,
                                      ),
                                      hintText: 'United States',
                                      hintStyle: GoogleFonts.jetBrainsMono(
                                        color: const Color(
                                          0xFF5E5E5E,
                                        ).withValues(alpha: 0.2),
                                        fontWeight: FontWeight.w600,
                                        fontSize: 14,
                                      ),

                                      // Normal border
                                      enabledBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(4),
                                        borderSide: const BorderSide(
                                          color: Color(0xFFE2E2E2),
                                          width: 1.5,
                                        ),
                                      ),

                                      // Border when clicked
                                      focusedBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(4),
                                        borderSide: const BorderSide(
                                          color: Color(0xFF006D33),
                                          width: 1.5,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 12,),
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF3F3F4),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: ListTile(
                            contentPadding: EdgeInsets.zero,
                            horizontalTitleGap: 8,
                            minLeadingWidth: 36,

                            leading: Container(
                              width: 28,
                              height: 28,
                              decoration: BoxDecoration(
                                color: const Color(0xFF006D33),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(
                                Icons.check,
                                color: Color(0xFFFFFFFF),
                              ),
                            ),

                            title: FittedBox(
                              fit: BoxFit.scaleDown,
                              alignment: Alignment.centerLeft,
                              child: Text(
                                'Use Legal Name',
                                maxLines: 1,
                                style: GoogleFonts.hankenGrotesk(
                                  color: const Color(0xFF1A1C1C),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),

                            subtitle: FittedBox(
                              fit: BoxFit.scaleDown,
                              alignment: Alignment.centerLeft,
                              child: Text(
                                'Elena Rodriguez',
                                maxLines: 1,
                                style: GoogleFonts.jetBrainsMono(
                                  color: const Color(0xFF3C4A3D),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            trailing: TextButton(onPressed: (){}, child: Text(
                              'Edit',
                              maxLines: 1,
                              style: GoogleFonts.jetBrainsMono(
                                color: const Color(0xFF006D33),
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ), ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24,),
              keypad(),
              SizedBox(height: 24,),
              ElevatedButton.icon(
                onPressed: () {

                },
                style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(12)
                    ),
                    fixedSize: Size(348, 76),
                    backgroundColor: Color(0xFFFAE500)
                ),
                icon: Icon(Icons.arrow_forward,color: Color(0xFF1F1C00),),
                iconAlignment: IconAlignment.end,
                label: Text(
                  'Save & Link Card',
                  style: GoogleFonts.hankenGrotesk(
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1F1C00),
                    fontSize: 20,
                  ),
                ),
              ),
              SizedBox(height: 8,),
              Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.lock_outline,
                      color: Color(0xFF006D33),
                      size: 17,
                    ),

                    const SizedBox(width: 3),

                    Flexible(
                      child: Text(
                        'Securely verified via zero-dollar instant micro- auth',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.hankenGrotesk(
                          color: const Color(0xFF3C4A3D),
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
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
