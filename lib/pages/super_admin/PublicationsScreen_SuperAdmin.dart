import 'package:flutter/material.dart';
import 'package:flutter_app/componennt/Save_thing.dart';
import 'package:flutter_app/pages/get_All_coursrss_by_price.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

import 'get_all_post_State_SuperAdmin.dart';

class PublicationsScreen_SuperAdmin extends StatefulWidget {
  const PublicationsScreen_SuperAdmin({Key? key}) : super(key: key);

  @override
  State<PublicationsScreen_SuperAdmin> createState() => _PublicationsScreen_SuperAdminState();
}

class _PublicationsScreen_SuperAdminState extends State<PublicationsScreen_SuperAdmin> {


  @override
  Widget build(BuildContext context) {
    double fem = MediaQuery.of(context).size.width;
    return Material(
      child: Container(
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
                    top: 0,
                    bottom: -70,
                    right: 30,
                    child: Opacity(
                      opacity: 0.5,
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
                    top: 25,
                    left: 60,
                    right: 60,
                    child: Center(
                      child: Container(
                        //  margin: EdgeInsets.fromLTRB(0, 0, 0, 25),
                        child: Center(
                          child: Text(
                            'All Posts',
                            style: GoogleFonts.getFont(
                              'Roboto Condensed',
                              fontWeight: FontWeight.w900,
                              fontSize: 30,
                              height: 1.1,
                              letterSpacing: -0.9,
                              color: Color(0xFF292525),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 69,
                    left: 60,
                    right: 60,
                    child: Opacity(
                      opacity: 0.6,
                      child: Text(
                        'All Posts that consultants want to add',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.getFont(
                          'DM Sans',
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                          height: 1.6,
                          color: Color(0xFF292525),
                        ),
                      ),
                    ),
                  ),
      
                  /////////////////////
                ]),
              ),
            ),
            Positioned(
                top: 130,
                right: 160,
                left: 160,
                child: Container(
                  child: Row(
                    children: [
                      InkWell(
                        onTap: (){

                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => get_all_post_by_State_SuperAdmin()),
                          );
                          saveThing.state_Post='pending';
                          print(saveThing.state_Post);
                        },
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
                          width: fem/5,
                          child: Container(
                            padding: EdgeInsets.fromLTRB(0, 36.7, 0, 26.4),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Container(
                                  margin: EdgeInsets.fromLTRB(0, 0, 0.7, 36.5),
                                  child: Opacity(
                                    opacity: 0.1,
                                    child: Container(
                                      decoration: BoxDecoration(
                                        image: DecorationImage(
                                          image: AssetImage('assets/images/time.png'),
                                        ),
                                        //  color: Color(0xFF60E1CB),
                                        borderRadius: BorderRadius.circular(72.1),
                                      ),
                                      child: Container(
                                        width: 130.2,
                                        height: 130.2,
                                      ),
                                    ),
                                  ),
                                ),
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Text(
                                      'Pending',
                                      style: GoogleFonts.getFont(
                                        'Roboto Condensed',
                                        fontWeight: FontWeight.w700,
                                        fontSize: 22,
                                        height: 1.2,
                                        color: Color(0xFF292525),
                                      ),
                                    ),
                                    Container(
                                      margin: EdgeInsets.fromLTRB(2.6, 0, 2.6, 14.2),
                                      child: Text(
                                        '   ',
                                        style: GoogleFonts.getFont(
                                          'DM Sans',
                                          fontWeight: FontWeight.w500,
                                          fontSize: 16,
                                          color: Color(0xFF60E1CB),
                                        ),
                                      ),
                                    ),
                                    Container(
                                      decoration: BoxDecoration(
                                        color: Color(0xFF60E1CB),
                                        borderRadius: BorderRadius.circular(1000),
                                      ),
                                      child: Container(
                                        padding: EdgeInsets.fromLTRB(17.9, 4, 17.9, 4),
                                        child: Text(
                                          'Pending Posts',
                                          style: GoogleFonts.getFont(
                                            'DM Sans',
                                            fontWeight: FontWeight.w700,
                                            fontSize: 15,
                                            color: Color(0xFFFFFFFF),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Spacer(),
                      InkWell(
                        onTap: (){
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => get_all_post_by_State_SuperAdmin()),
                          );
                          saveThing.state_Post='accepted';
                          print(saveThing.state_course);
                        },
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
                          width: fem/5,
                          child: Container(
                            padding: EdgeInsets.fromLTRB(0, 36.7, 0, 26.4),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Container(
                                  margin: EdgeInsets.fromLTRB(0, 0, 0.7, 36.5),
                                  child: Opacity(
                                    opacity: 0.1,
                                    child: Container(
                                      decoration: BoxDecoration(
                                        image: DecorationImage(
                                          image: AssetImage('assets/images/check.png'),
                                        ),
                                        color: Color(0xFF60E1CB),
                                        borderRadius: BorderRadius.circular(72.1),
                                      ),
                                      child: Container(
                                        width: 130.2,
                                        height: 130.2,
                                      ),
                                    ),
                                  ),
                                ),
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Text(
                                      'Accepted',
                                      style: GoogleFonts.getFont(
                                        'Roboto Condensed',
                                        fontWeight: FontWeight.w700,
                                        fontSize: 22,
                                        height: 1.2,
                                        color: Color(0xFF292525),
                                      ),
                                    ),
                                    Container(
                                      margin: EdgeInsets.fromLTRB(2.6, 0, 2.6, 14.2),
                                      child: Text(
                                        '   ',
                                        style: GoogleFonts.getFont(
                                          'DM Sans',
                                          fontWeight: FontWeight.w500,
                                          fontSize: 16,
                                          color: Color(0xFF60E1CB),
                                        ),
                                      ),
                                    ),
                                    Container(
                                      decoration: BoxDecoration(
                                        color: Color(0xFF60E1CB),
                                        borderRadius: BorderRadius.circular(1000),
                                      ),
                                      child: Container(
                                        padding: EdgeInsets.fromLTRB(17.9, 4, 17.9, 4),
                                        child: Text(
                                          'Accepted Posts',
                                          style: GoogleFonts.getFont(
                                            'DM Sans',
                                            fontWeight: FontWeight.w700,
                                            fontSize: 15,
                                            color: Color(0xFFFFFFFF),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Spacer(),
                      InkWell(
                        onTap: (){
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => get_all_post_by_State_SuperAdmin()),
                          );
                          saveThing.state_Post='rejected';

                          print(saveThing.state_course);
                        },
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
                          width: fem/5,
                          child: Container(
                            padding: EdgeInsets.fromLTRB(0, 36.7, 0, 26.4),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Container(
                                  margin: EdgeInsets.fromLTRB(0, 0, 0.7, 36.5),
                                  child: Opacity(
                                    opacity: 0.1,
                                    child: Container(
                                      decoration: BoxDecoration(
                                        image: DecorationImage(
                                          image: AssetImage('assets/images/delete-chat.png'),
                                        ),
                                        color: Color(0xFF60E1CB),
                                        borderRadius: BorderRadius.circular(72.1),
                                      ),
                                      child: Container(
                                        width: 130.2,
                                        height: 130.2,
                                      ),
                                    ),
                                  ),
                                ),
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Text(
                                      'Rejected',
                                      style: GoogleFonts.getFont(
                                        'Roboto Condensed',
                                        fontWeight: FontWeight.w700,
                                        fontSize: 22,
                                        height: 1.2,
                                        color: Color(0xFF292525),
                                      ),
                                    ),
                                    Container(
                                      margin: EdgeInsets.fromLTRB(2.6, 0, 2.6, 14.2),
                                      child: Text(
                                        '   ',
                                        style: GoogleFonts.getFont(
                                          'DM Sans',
                                          fontWeight: FontWeight.w500,
                                          fontSize: 16,
                                          color: Color(0xFF60E1CB),
                                        ),
                                      ),
                                    ),
                                    Container(
                                      decoration: BoxDecoration(
                                        color: Color(0xFF60E1CB),
                                        borderRadius: BorderRadius.circular(1000),
                                      ),
                                      child: Container(
                                        padding: EdgeInsets.fromLTRB(17.9, 4, 17.9, 4),
                                        child: Text(
                                          'Rejected Posts',
                                          style: GoogleFonts.getFont(
                                            'DM Sans',
                                            fontWeight: FontWeight.w700,
                                            fontSize: 15,
                                            color: Color(0xFFFFFFFF),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                )
            ),
          ],
        ),
      ),
    );
  }
}
