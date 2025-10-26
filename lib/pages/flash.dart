import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_app/pages/Login_admin.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
class  flash extends StatelessWidget {
  const  flash({super.key});
  @override
  Widget build(BuildContext context) {
    double fem = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Color(0xFFFFFFFF),
      drawer: Drawer(
        child: Stack(
          children: [
            // تأثير التمويه في أعلى يسار Drawer
            Positioned(
              top: -50,
              left: -50,
              child: ImageFiltered(
                imageFilter: ImageFilter.blur(
                  sigmaX: 50.0,
                  sigmaY: 50.0,
                ),
                child: Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    color: Color(0x4D0EBE7E),
                    borderRadius: BorderRadius.circular(100),
                  ),
                ),
              ),
            ),
            // تأثير التمويه في أسفل يمين Drawer
            Positioned(
              bottom: -50,
              right: -50,
              child: ImageFiltered(
                imageFilter: ImageFilter.blur(
                  sigmaX: 50.0,
                  sigmaY: 50.0,
                ),
                child: Container(
                  width: 220,
                  height: 200,
                  decoration: BoxDecoration(
                    color: Color(0x4D0EBE7E),
                    borderRadius: BorderRadius.circular(100),
                  ),
                ),
              ),
            ),
            ListView(
              padding: EdgeInsets.zero,
              children: <Widget>[
                Container(
                  width: double.infinity,
                  height: 123,
                  child: DrawerHeader(
                    decoration: BoxDecoration(
                      // color: Colors.blue.withOpacity(0.8),
                    ),
                    child: Center(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            margin: EdgeInsets.only(left: 0.0),
                            width: 110,
                            height: 55,
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage('assets/images/image_2.png'),
                              ),
                            ),
                          ),
                          Container(
                            width: 32,
                            height: 40,
                            margin: EdgeInsets.only(right: 16.0),
                            child: SvgPicture.asset('assets/vectors/vecto.svg'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                // ListTile(
                //   leading: Icon(Icons.person_add),
                //   title: Text('Add Consultant'),
                //   onTap: () {
                //     // Navigate to Add Consultant screen
                //     Navigator.pop(context);
                //   },
                // ),
                // ListTile(
                //   leading: Icon(Icons.admin_panel_settings),
                //   title: Text('Add Admin'),
                //   onTap: () {
                //     // Navigate to Add Admin screen
                //   Navigator.push(
                //     context,
                //     MaterialPageRoute(
                //         builder: (context) => Container(  color: Color(0xFFFFFFFF),
                //           child: Stack(
                //             children: [
                //               Positioned(
                //                 bottom: -3,
                //                 left: 800,
                //                 child: Container(
                //                   decoration: BoxDecoration(
                //                     image: DecorationImage(
                //                       fit: BoxFit.cover,
                //                       image: NetworkImage(
                //                         'assets/images/vector.jpg',
                //                       ),
                //                     ),
                //                   ),
                //                   child: Container(
                //                     width: 690,
                //                     height: 474,
                //                   ),
                //                 ),
                //               ),
                //
                //             ],
                //           ),
                //
                //         )),
                //   );
                //   },
                // ),
                // ListTile(
                //   leading: Icon(Icons.people),
                //   title: Text('All Admins'),
                //   onTap: () {
                //     // Navigate to All Admins  Navigator.pop(context);
                //     Navigator.push(
                //       context,
                //       MaterialPageRoute(
                //           builder: (context) => getAllAdmin()),
                //     );
                //   },
                // ),
                // ListTile(
                //   leading: Icon(Icons.logout),
                //   title: Text('Logout'),
                //   onTap: () {
                //     // Perform logout
                //     Navigator.pop(context);
                //   },
                // ),
              ],
            ),
          ],
        ),
      ),
      body: Container(
        child: Stack(
          children: [
            Positioned(
              bottom: -10,
              left: -270,
              child: SizedBox(
                width: fem/2,
                height: fem/3.4,
                child: SvgPicture.network(
                  'assets/vectors/container_x2.svg',
                ),
              ),
            ),
            Positioned(
              left: 140,
              child: SizedBox(
                width: fem/2,
                height: fem/3,
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                Container(
                margin: EdgeInsets.fromLTRB(0, 0, 0, 22.1),
                child: Align(
                  alignment: Alignment.topLeft,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(1000),
                    child: SizedBox(
                      width: 120.7,
                      height: 20,
                      child: Divider(height: 18,color:Color(0xFF60E1CB) ,)
                    ),
                  ),
                ),
              ),
              Container(
                margin: EdgeInsets.fromLTRB(0, 0, 0, 163.4),
                child: RichText(
                  text: TextSpan(
                    text: 'Psychological counseling can be                  ',
                  style: GoogleFonts.getFont(
                  'Roboto Condensed',
                    fontWeight: FontWeight.w900,
                    fontSize: 45,
                    height: 1.1,
                    letterSpacing: -0.9,
                    color: Color(0xFF292525),
                  ),
                  children: [
                    TextSpan(
                      text: 'a new beginning for a better life',
                      style: GoogleFonts.getFont(
                        'Roboto Condensed',
                        fontWeight: FontWeight.w900,
                        fontSize: 38,
                        height: 1.3,
                        letterSpacing: -0.9,
                        color: Color(0xFF60E1CB),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Align(
              alignment: Alignment.topLeft,
              child: SizedBox(
                width: 390.1,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                    //  margin: EdgeInsets.fromLTRB(0, 0, 14.1, 0),
                      width: 188,
                      child:
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(1000),
                          color: Color(0xFF60E1CB),
                          boxShadow: [
                            BoxShadow(
                              color: Color(0x8F60E1CB),
                              offset: Offset(0, 46),
                              blurRadius: 26,
                            ),
                          ],
                        ),
                        child: Container(
                          width: 130,
                         height: 50,
                         // padding: EdgeInsets.fromLTRB(0, , 0, 22),
                          child:
                          Center(
                            child: TextButton(
                              onPressed: (){
                                Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => Login_admin()),
                              );},
                              child: Text(
                                'Get Started',
                                style: GoogleFonts.getFont(
                                  'Roboto Condensed',
                                  fontWeight: FontWeight.w700,
                                  fontSize: 16,
                                  height: 1.2,
                                  letterSpacing: 0.1,
                                  color: Color(0xFFFFFFFF),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Spacer(),
                    Container(
                      //margin: EdgeInsets.fromLTRB(0, 0, 14.1, 0),
                      width: 188,
                      child:
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(1000),
                          border: Border.all(color: Colors.black12),

                          boxShadow: [
                            BoxShadow(
                        color:Colors.black12,
                              offset: Offset(0, 14),
                              blurRadius: 19.5,
                            ),
                          ],
                        ),
                        child: Container(
                          width: 130,
                          height: 50,
                          // padding: EdgeInsets.fromLTRB(0, , 0, 22),
                          child:
                          Center(
                            child: TextButton(
                              onPressed: (){},
                              child: Text(
                                'Contact us ',
                                style: GoogleFonts.getFont(
                                  'Roboto Condensed',
                                  fontWeight: FontWeight.w700,
                                  fontSize: 16,
                                  height: 1.2,
                                  letterSpacing: 0.1,
                                  color: Color(0xFF60E1CB),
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
          ],
        ),
      ),
      ),
            Positioned(
              top: 20,
              child: Container(
                margin: EdgeInsets.fromLTRB(0, 0, 0, 22.1),
                child: Align(
                  alignment: Alignment.topLeft,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(1000),
                    child: SizedBox(
                      width: 120.7,
                      height: 4,
                      child: SvgPicture.network(
                        'assets/vectors/rectangle_52_x2.svg',
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 400,
              left: 1100,
              child: SizedBox(
                width: fem/6,
                height: fem/6,
                child: SvgPicture.network(
                  'assets/vectors/container_x2.svg',
                ),
              ),
            ),
            Positioned(
              right: 10,
              bottom: 70,
              child: Container(
                width: 550,
                height: 400,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    fit: BoxFit.cover,
                    image: NetworkImage(
                      'assets/images/image_1.png',
                    ),
                  ),
                ),
                child: Container(
                  width: 761,
                  height: 457,
                ),
              ),
            ),

          ],
        ),
      ),
    );
  }
}
