import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

class my_home_SuprtAdmin extends StatelessWidget {
  const my_home_SuprtAdmin({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double fem = MediaQuery.of(context).size.width;
    return Container(
        child: Stack(
            children: [
          Container(
        //  margin: EdgeInsets.fromLTRB(0.1, 2, 0, 344.4),
        child: Container(
          width: fem,
          height: fem / 6,
          decoration: BoxDecoration(
            color: Color(0xFF60E1CB),
          ),
          child: Stack(children: [
            Positioned(
              top: -50,
              bottom: -70,
              right: 30,
              child: Opacity(
                opacity: 1,
                child: SizedBox(
                  width: fem,
                  height: fem / 9,
                  child: SvgPicture.network(
                    'assets/vectors/mask_group_1_x2.svg',
                  ),
                ),
              ),
            ),
            Positioned(
              top: 0,
              bottom: -100,
              left: 300,
              child: Transform.translate(
                offset: Offset(45, -45),
                child: Opacity(
                  opacity: 1,
                  child: SizedBox(
                    width: fem,
                    height: fem / 6,
                    child: SvgPicture.network(
                      'assets/vectors/vector_2_x2.svg',
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              top: 0,
              bottom: -100,
              left: -500,
              child: Transform.translate(
                offset: Offset(90, -90),
                child: Opacity(
                  opacity: 1,
                  child: SizedBox(
                    width: fem,
                    height: fem / 6,
                    child: SvgPicture.network(
                      'assets/vectors/vector_2_x2.svg',
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              top: 10,
              left: 60,
              right: 60,
              child: Center(
                child: Container(
                  //  margin: EdgeInsets.fromLTRB(0, 0, 0, 25),
                  child: Center(
                    child: Text(
                      'All Domains',
                      style: GoogleFonts.getFont(
                        'Roboto Condensed',
                        fontWeight: FontWeight.w900,
                        fontSize: 28,
                        height: 1.1,
                        letterSpacing: -0.9,
                        color: Color(0xFF292525),
                      ),
                    ),
                  ),
                ),
              ),
            ),

            /////////////////////
          ]),
        ),
      ),
          Positioned(
            top: 60,
            right: 70,
            left: 70,
            child: Container(
                width: fem,
                height: fem/2.6,
                decoration: BoxDecoration(
                  color: Color(0xFFE9FBF8),
                  borderRadius: BorderRadius.circular(40),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: SizedBox(
                    width: 1750.2,
                    child:  Column (children: [
                      Row(children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: Color(0xFFFDFDFF),
                              boxShadow: [
                                BoxShadow(
                                  color: Color(0x1F07003B),
                                  offset: Offset(0, 24),
                                  blurRadius: 28,
                                ),
                              ],
                            ),
                            width: fem/7,
                            height: fem/6,
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Container(
                                        width: 110,
                                        height: 110,
                                        child: Opacity(
                                          opacity: 0.3,
                                          child: Container(
                                            decoration: BoxDecoration(
                                              image: DecorationImage(
                                                image: NetworkImage('assets/images/family.png',scale: 0.3),
                                              ),
                                              color: Color(0xFF60E1CB),
                                              borderRadius: BorderRadius.circular(1300),
                                            ),
                                            child: Container(
                                              width: 130.2,
                                              height: 130.2,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 30,),
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Container(
                                        width: 153.2,
                                        height: 36,
                                        decoration: BoxDecoration(
                                          color: Color(0xFF60E1CB),
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                        child: Center(
                                          child: Container(

                                            child: Text(
                                              'Family and marital',
                                              style: GoogleFonts.getFont(
                                                'DM Sans',
                                                fontWeight: FontWeight.w700,
                                                fontSize: 14,
                                                color: Color(0xFFFFFFFF),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                        Spacer(),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: Color(0xFFFDFDFF),
                              boxShadow: [
                                BoxShadow(
                                  color: Color(0x1F07003B),
                                  offset: Offset(0, 24),
                                  blurRadius: 28,
                                ),
                              ],
                            ),
                            width: fem/7,
                            height: fem/6,
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(

                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Container(
                                        width: 110,
                                        height: 110,
                                        child: Opacity(
                                          opacity: 0.3,
                                          child: Container(
                                            decoration: BoxDecoration(
                                              image: DecorationImage(
                                                image: AssetImage('assets/images/blocked.png'),
                                              ),
                                              color: Color(0xFF60E1CB),
                                              borderRadius: BorderRadius.circular(1300),
                                            ),
                                            child: Container(
                                              width: 130.2,
                                              height: 130.2,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 30,),
                                    Padding(
                                      padding: const EdgeInsets.all(7.0),
                                      child: Container(
                                        width: 158.2,
                                        height: 36,
                                        decoration: BoxDecoration(
                                          color: Color(0xFF60E1CB),
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                        child: Center(
                                          child: Container(
                                            child: Text(
                                              'Trauma therapy',
                                              style: GoogleFonts.getFont(
                                                'DM Sans',
                                                fontWeight: FontWeight.w700,
                                                fontSize: 14,
                                                color: Color(0xFFFFFFFF),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                        Spacer(),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: Color(0xFFFDFDFF),
                              boxShadow: [
                                BoxShadow(
                                  color: Color(0x1F07003B),
                                  offset: Offset(0, 24),
                                  blurRadius: 28,
                                ),
                              ],
                            ),
                            width: fem/7,
                            height: fem/6,
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(

                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Container(
                                        width: 110,
                                        height: 110,
                                        child: Opacity(
                                          opacity: 0.3,
                                          child: Container(
                                            decoration: BoxDecoration(
                                              image: DecorationImage(
                                                image: AssetImage('assets/images/social-interaction.png'),
                                              ),
                                              color: Color(0xFF60E1CB),
                                              borderRadius: BorderRadius.circular(1300),
                                            ),
                                            child: Container(
                                              width: 130.2,
                                              height: 130.2,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 30,),
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Container(
                                        width: 150.2,
                                        height: 33,
                                        decoration: BoxDecoration(
                                          color: Color(0xFF60E1CB),
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Center(
                                            child: Container(

                                              child: Text(
                                                'Social relations',
                                                style: GoogleFonts.getFont(
                                                  'DM Sans',
                                                  fontWeight: FontWeight.w700,
                                                  fontSize: 15,
                                                  color: Color(0xFFFFFFFF),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                        Spacer(),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: Color(0xFFFDFDFF),
                              boxShadow: [
                                BoxShadow(
                                  color: Color(0x1F07003B),
                                  offset: Offset(0, 24),
                                  blurRadius: 28,
                                ),
                              ],
                            ),
                            width: fem/7,
                            height: fem/6,
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(

                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.all(6.0),
                                      child: Container(
                                        width: 110,
                                        height: 110,
                                        child: Opacity(
                                          opacity: 0.3,
                                          child: Container(
                                            decoration: BoxDecoration(
                                              image: DecorationImage(
                                                image: AssetImage('assets/images/problemsolving.png'),
                                              ),
                                              color: Color(0xFF60E1CB),
                                              borderRadius: BorderRadius.circular(1300),
                                            ),
                                            child: Container(
                                              width: 150.2,
                                              height: 130.2,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 30,),
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Container(
                                        width: 210.2,
                                        height: 33,
                                        decoration: BoxDecoration(
                                          color: Color(0xFF60E1CB),
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                        child: Center(
                                          child: Container(
                                            child: Padding(
                                              padding: const EdgeInsets.all(4.0),
                                              child: Text(
                                                'Psychological disorders',
                                                style: GoogleFonts.getFont(
                                                  'DM Sans',
                                                  fontWeight: FontWeight.w700,
                                                  fontSize: 12,
                                                  color: Color(0xFFFFFFFF),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                        Spacer(),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: Color(0xFFFDFDFF),
                              boxShadow: [
                                BoxShadow(
                                  color: Color(0x1F07003B),
                                  offset: Offset(0, 24),
                                  blurRadius: 28,
                                ),
                              ],
                            ),
                            width: fem/7,
                            height: fem/6,
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(

                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Container(
                                        width: 110,
                                        height: 110,
                                        child: Opacity(
                                          opacity: 0.3,
                                          child: Container(
                                            decoration: BoxDecoration(
                                              image: DecorationImage(
                                                image: AssetImage('assets/images/puzzle.png'),
                                              ),
                                              color: Color(0xFF60E1CB),
                                              borderRadius: BorderRadius.circular(1300),
                                            ),
                                            child: Container(
                                              width: 130.2,
                                              height: 130.2,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 30,),
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Container(
                                        width: 150.2,
                                        height: 33,
                                        decoration: BoxDecoration(
                                          color: Color(0xFF60E1CB),
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Center(
                                            child: Container(

                                              child: Text(
                                                'Addiction treatment',
                                                style: GoogleFonts.getFont(
                                                  'DM Sans',
                                                  fontWeight: FontWeight.w700,
                                                  fontSize: 12,
                                                  color: Color(0xFFFFFFFF),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                        Spacer()


                      ],),
                      SizedBox(height: 12,),
                      Row(children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: Color(0xFFFDFDFF),
                              boxShadow: [
                                BoxShadow(
                                  color: Color(0x1F07003B),
                                  offset: Offset(0, 24),
                                  blurRadius: 28,
                                ),
                              ],
                            ),
                            width: fem/7,
                            height: fem/6,
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(

                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Container(
                                        width: 110,
                                        height: 110,
                                        child: Opacity(
                                          opacity: 0.3,
                                          child: Container(
                                            decoration: BoxDecoration(
                                              image: DecorationImage(
                                                image: AssetImage('assets/images/positivepsychology.png'),
                                              ),
                                              color: Color(0xFF60E1CB),
                                              borderRadius: BorderRadius.circular(1300),
                                            ),
                                            child: Container(
                                              width: 130.2,
                                              height: 130.2,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 30,),
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Container(
                                        width: 166.2,
                                        height: 33,
                                        decoration: BoxDecoration(
                                          color: Color(0xFF60E1CB),
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Center(
                                            child: Container(

                                              child: Text(
                                                'anxiety & depression',
                                                style: GoogleFonts.getFont(
                                                  'DM Sans',
                                                  fontWeight: FontWeight.w700,
                                                  fontSize: 12,
                                                  color: Color(0xFFFFFFFF),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                        Spacer(),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: Color(0xFFFDFDFF),
                              boxShadow: [
                                BoxShadow(
                                  color: Color(0x1F07003B),
                                  offset: Offset(0, 24),
                                  blurRadius: 28,
                                ),
                              ],
                            ),
                            width: fem/7,
                            height: fem/6,
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                width: 110,
                                height: 110,
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Container(
                                        width: 110,
                                        height: 110,
                                        child: Opacity(
                                          opacity: 0.3,
                                          child: Container(
                                            decoration: BoxDecoration(
                                              image: DecorationImage(
                                                image: AssetImage('assets/images/5760194.png'),
                                              ),
                                              color: Color(0xFF60E1CB),
                                              borderRadius: BorderRadius.circular(1300),
                                            ),
                                            child: Container(
                                              width: 130.2,
                                              height: 130.2,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 30,),
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Container(
                                        width: 159.2,
                                        height: 33,
                                        decoration: BoxDecoration(
                                          color: Color(0xFF60E1CB),
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Center(
                                            child: Container(

                                              child: Text(
                                                'childhood problems',
                                                style: GoogleFonts.getFont(
                                                  'DM Sans',
                                                  fontWeight: FontWeight.w700,
                                                  fontSize: 12,
                                                  color: Color(0xFFFFFFFF),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                        Spacer(),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: Color(0xFFFDFDFF),
                              boxShadow: [
                                BoxShadow(
                                  color: Color(0x1F07003B),
                                  offset: Offset(0, 24),
                                  blurRadius: 28,
                                ),
                              ],
                            ),
                            width: fem/7,
                            height: fem/6,
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Container(
                                        width: 110,
                                        height: 110,
                                        child: Opacity(
                                          opacity: 0.3,
                                          child: Container(
                                            decoration: BoxDecoration(
                                              image: DecorationImage(
                                                image: AssetImage('assets/images/16459954.png'),
                                              ),
                                              color: Color(0xFF60E1CB),
                                              borderRadius: BorderRadius.circular(1300),
                                            ),
                                            child: Container(
                                              width: 130.2,
                                              height: 130.2,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 30,),
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Container(
                                        width: 156.2,
                                        height: 33,
                                        decoration: BoxDecoration(
                                          color: Color(0xFF60E1CB),
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Center(
                                            child: Container(

                                              child: Text(
                                                'adolescence problems',
                                                style: GoogleFonts.getFont(
                                                  'DM Sans',
                                                  fontWeight: FontWeight.w700,
                                                  fontSize: 12,
                                                  color: Color(0xFFFFFFFF),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                        Spacer(),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: Color(0xFFFDFDFF),
                              boxShadow: [
                                BoxShadow(
                                  color: Color(0x1F07003B),
                                  offset: Offset(0, 24),
                                  blurRadius: 28,
                                ),
                              ],
                            ),
                            width: fem/7,
                            height: fem/6,
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(

                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Container(
                                        width: 110,
                                        height: 110,
                                        child: Opacity(
                                          opacity: 0.3,
                                          child: Container(
                                            decoration: BoxDecoration(
                                              image: DecorationImage(
                                                image: AssetImage('assets/images/17048027.png'),
                                              ),
                                              color: Color(0xFF60E1CB),
                                              borderRadius: BorderRadius.circular(1300),
                                            ),
                                            child: Container(
                                              width: 130.2,
                                              height: 130.2,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 30,),
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Container(
                                        width: 150.2,
                                        height: 33,
                                        decoration: BoxDecoration(
                                          color: Color(0xFF60E1CB),
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Center(
                                            child: Container(

                                              child: Text(
                                                'Study life',
                                                style: GoogleFonts.getFont(
                                                  'DM Sans',
                                                  fontWeight: FontWeight.w700,
                                                  fontSize: 15,
                                                  color: Color(0xFFFFFFFF),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                        Spacer(),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: Color(0xFFFDFDFF),
                              boxShadow: [
                                BoxShadow(
                                  color: Color(0x1F07003B),
                                  offset: Offset(0, 24),
                                  blurRadius: 28,
                                ),
                              ],
                            ),
                            width: fem/7,
                            height: fem/6,
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(

                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Container(
                                        width: 110,
                                        height: 110,
                                        child: Opacity(
                                          opacity: 0.3,
                                          child: Container(
                                            decoration: BoxDecoration(
                                              image: DecorationImage(
                                                image: AssetImage('assets/images/promotion.png'),
                                              ),
                                              color: Color(0xFF60E1CB),
                                              borderRadius: BorderRadius.circular(1300),
                                            ),
                                            child: Container(
                                              width: 130.2,
                                              height: 130.2,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 30,),
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Container(
                                        width: 150.2,
                                        height: 33,
                                        decoration: BoxDecoration(
                                          color: Color(0xFF60E1CB),
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Center(
                                            child: Container(

                                              child: Text(
                                                'Career',
                                                style: GoogleFonts.getFont(
                                                  'DM Sans',
                                                  fontWeight: FontWeight.w700,
                                                  fontSize: 15,
                                                  color: Color(0xFFFFFFFF),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                        Spacer()


                      ],),



                    ],),
                  ),
                )),
          )
    ]));
  }
}
