import 'package:flutter/material.dart';
import 'package:flutter_app/componennt/components.dart';
import 'package:flutter_app/pages/CoursesScreen.dart';
import 'package:flutter_app/pages/Login_admin.dart';
import 'package:flutter_app/pages/flash.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:ui'; // لإضافة تأثير التمويه
import 'AddConsultant.dart';
import 'ConsultantScreen.dart';
import 'PublicationsScreen.dart';
import 'RequestsScreen.dart';
class FlashScreen extends StatefulWidget {
  @override
  State<FlashScreen> createState() => _FlashScreenState();
}
class _FlashScreenState extends State<FlashScreen> {

  @override
  Widget build(BuildContext context) {
    double fem = MediaQuery.of(context).size.width;
    return DefaultTabController(
      length: 5,
      child: Scaffold(
        backgroundColor: Color(0xFFFFFFFF),
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(100.0),
          child: AppBar(
            backgroundColor: Colors.white,
            flexibleSpace: SafeArea(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  SizedBox(width: 8,),
                  // Builder(
                  //   builder: (context) => IconButton(
                  //     icon: Icon(Icons.menu_sharp),
                  //     onPressed: () {
                  //       Scaffold.of(context).openDrawer();
                  //     },
                  //   ),
                  // ),
                  SizedBox(width: 530,),
                  Flexible(
                    child: TabBar(
                      indicatorColor: Color(0xFF60E1CB),
                      indicatorWeight: 2.0,
                      labelColor: Color(0xFF000000),
                      unselectedLabelColor: Color(0xFF60E1CB),
                      dividerColor: Color(0xFFFFFFFF),
                      isScrollable: true,
                      tabs: [
                        Tab(
                          child: Text(
                            'Home',
                            style: GoogleFonts.robotoCondensed(
                              fontWeight: FontWeight.w500,
                              fontSize: 16,
                            ),

                          ),
                        ),
                        Tab(
                          child: Text(
                            'Courses',
                            style: GoogleFonts.robotoCondensed(
                              fontWeight: FontWeight.w500,
                              fontSize: 16,
                            ),
                          ),
                        ),
                        Tab(
                          child: Text(
                            'Publications',
                            style: GoogleFonts.robotoCondensed(
                              fontWeight: FontWeight.w500,
                              fontSize: 16,
                            ),
                          ),
                        ),
                        Tab(
                          child: Text(
                            'Consultant',
                            style: GoogleFonts.robotoCondensed(
                              fontWeight: FontWeight.w500,
                              fontSize: 16,
                            ),
                          ),
                        ),
                        Tab(
                          child: Text(
                            'Requests',
                            style: GoogleFonts.robotoCondensed(
                              fontWeight: FontWeight.w500,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        margin: EdgeInsets.only(left: 16.0),
                        width: 99,
                        height: 48,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage('assets/images/image_2.png'),
                          ),
                        ),
                      ),
                      Container(
                        width: 28,
                        height: 33,
                        margin: EdgeInsets.only(right: 16.0),
                        child: SvgPicture.asset('assets/vectors/vecto.svg'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
        // drawer: Drawer(
        //   child: Stack(
        //     children: [
        //       // تأثير التمويه في أعلى يسار Drawer
        //       Positioned(
        //         top: -50,
        //         left: -50,
        //         child: ImageFiltered(
        //           imageFilter: ImageFilter.blur(
        //             sigmaX: 50.0,
        //             sigmaY: 50.0,
        //           ),
        //           child: Container(
        //             width: 200,
        //             height: 200,
        //             decoration: BoxDecoration(
        //               color: Color(0x4D0EBE7E),
        //               borderRadius: BorderRadius.circular(100),
        //             ),
        //           ),
        //         ),
        //       ),
        //       // تأثير التمويه في أسفل يمين Drawer
        //       Positioned(
        //         bottom: -50,
        //         right: -50,
        //         child: ImageFiltered(
        //           imageFilter: ImageFilter.blur(
        //             sigmaX: 50.0,
        //             sigmaY: 50.0,
        //           ),
        //           child: Container(
        //             width: 220,
        //             height: 200,
        //             decoration: BoxDecoration(
        //               color: Color(0x4D0EBE7E),
        //               borderRadius: BorderRadius.circular(100),
        //             ),
        //           ),
        //         ),
        //       ),
        //       // ListView(
        //       //   padding: EdgeInsets.zero,
        //       //   children: <Widget>[
        //       //     Container(
        //       //       width: double.infinity,
        //       //       height: 123,
        //       //       child: DrawerHeader(
        //       //         decoration: BoxDecoration(
        //       //           // color: Colors.blue.withOpacity(0.8),
        //       //         ),
        //       //         child: Center(
        //       //           child: Row(
        //       //             crossAxisAlignment: CrossAxisAlignment.start,
        //       //             children: [
        //       //               Container(
        //       //                 margin: EdgeInsets.only(left: 0.0),
        //       //                 width: 110,
        //       //                 height: 55,
        //       //                 decoration: BoxDecoration(
        //       //                   image: DecorationImage(
        //       //                     image: AssetImage('assets/images/image_2.png'),
        //       //                   ),
        //       //                 ),
        //       //               ),
        //       //               Container(
        //       //                 width: 32,
        //       //                 height: 40,
        //       //                 margin: EdgeInsets.only(right: 16.0),
        //       //                 child: SvgPicture.asset('assets/vectors/vecto.svg'),
        //       //               ),
        //       //             ],
        //       //           ),
        //       //         ),
        //       //       ),
        //       //     ),
        //       //     ListTile(
        //       //       leading: Icon(Icons.person_add),
        //       //       title: Text('Add Consultant'),
        //       //       onTap: () {
        //       //         // Navigate to Add Consultant screen
        //       //         Navigator.push(
        //       //           context,
        //       //           MaterialPageRoute(
        //       //               builder: (context) => Add_Consultant()),
        //       //         );
        //       //       },
        //       //     ),
        //       //     ListTile(
        //       //       leading: Icon(Icons.admin_panel_settings),
        //       //       title: Text('Add Admin'),
        //       //       onTap: () {
        //       //         // Navigate to Add Admin screen
        //       //         Navigator.push(
        //       //           context,
        //       //           MaterialPageRoute(
        //       //               builder: (context) => AddAdmin()),
        //       //         );
        //       //       },
        //       //     ),
        //       //     ListTile(
        //       //       leading: Icon(Icons.people),
        //       //       title: Text('All Admins'),
        //       //       onTap: () {
        //       //         // Navigate to All Admins  Navigator.pop(context);
        //       //         Navigator.push(
        //       //           context,
        //       //           MaterialPageRoute(
        //       //               builder: (context) => getAllAdmin()),
        //       //         );
        //       //       },
        //       //     ),
        //       //     ListTile(
        //       //       leading: Icon(Icons.logout),
        //       //       title: Text('Logout'),
        //       //       onTap: () {
        //       //         // Perform logout
        //       //         Navigator.pop(context);
        //       //       },
        //       //     ),
        //       //   ],
        //       // ),
        //     ],
        //   ),
        // ),
        body: TabBarView(
          children: [
            flash(),
            CoursesScreen(),
            PublicationsScreen(),
            ConsultantScreen(),
            RequestsScreen(),

          ],
        ),
      ),
    );
  }
}
