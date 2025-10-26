import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_app/pages/super_admin/Admins.dart';
import 'package:flutter_app/pages/super_admin/ConsultantScreen_SuperAdmin.dart';
import 'package:flutter_app/pages/super_admin/CoursesScreen_SuperAdmin.dart';
import 'package:flutter_app/pages/super_admin/PublicationsScreen_SuperAdmin.dart';
import 'package:flutter_app/pages/super_admin/RequestsScreen_SuperAdmin.dart';

import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
class getAllAdmin_SuperAdmin extends StatelessWidget {
  const getAllAdmin_SuperAdmin({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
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
        body: TabBarView(
          children: [
            Admins(),
            CoursesScreen_SuperAdmin(),
            PublicationsScreen_SuperAdmin(),
            ConsultantScreen_SuperAdmin(),
            RequestsScreen_SuperAdmin(),

          ],
        ),

      ),
    );
  }
}
