import 'dart:ui';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_app/bloc/Home/cubitHome.dart';
import 'package:flutter_app/bloc/Home/stateHome.dart';
import 'package:flutter_app/componennt/Save_thing.dart';
import 'package:flutter_app/pages/AddConsultant.dart';
import 'package:flutter_app/pages/ConsultantScreen.dart';
import 'package:flutter_app/pages/CoursesScreen.dart';
import 'package:flutter_app/pages/PublicationsScreen.dart';
import 'package:flutter_app/pages/RequestsScreen.dart';
import 'package:flutter_app/pages/my_home.dart';
import 'package:flutter_app/shared/network/local/Dio_Helper/Dio_Healper.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

import '../componennt/components.dart';
import 'flash_screen.dart';
class home extends StatelessWidget {
  const home({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    double fem = MediaQuery.of(context).size.width;
    return BlocProvider(
      create: (BuildContext context) => HomeCubit()..GetAllAdmin(),

      child: BlocConsumer<HomeCubit,HomeState>(
        listener: (context,state){},
        builder: (context,state){
       //  var cubit=DashBoardCubit.get(context);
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
                        Builder(
                          builder: (context) => IconButton(
                            icon: Icon(Icons.menu_sharp),
                            onPressed: () {
                              Scaffold.of(context).openDrawer();
                            },
                          ),
                        ),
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
                        ListTile(
                          leading: Icon(Icons.person_add),
                          title: Text('Add Consultant'),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => Add_Consultant()),
                            );
                          },
                        ),
                        // ListTile(
                        //   leading: Icon(Icons.admin_panel_settings),
                        //   title: Text('Add Admin'),
                        //   onTap: () {
                        //     Navigator.push(
                        //       context,
                        //       MaterialPageRoute(
                        //           builder: (context) => Container(  color: Color(0xFFFFFFFF),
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
                        //               Positioned(
                        //                 top: 400,
                        //                 left: -400,
                        //                 child: SizedBox(
                        //                   width: fem/6,
                        //                   height: fem/6,
                        //                   child: SvgPicture.network(
                        //                     'assets/vectors/container_x2.svg',
                        //                   ),
                        //                 ),
                        //               ),
                        //
                        //             ],
                        //           ),
                        //
                        //           )),
                        //     );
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
                ListTile(
                  leading: Icon(Icons.logout),
                  title: Text('Logout'),
                  onTap: () {
                    DioHelper.postData(
                      url: 'logout',
                      token: saveThing.token_login,
                    ).then((value) {
                      if (value.statusCode == 200 || value.statusCode == 201) {
                        showtoast(
                          text: value.data['message'],
                          state: ToastStates.SUCCESS,
                        );
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (context) => FlashScreen()),
                        );
                        print("Logout successful");
                      } else {
                        print("Error: ${value.data['message']}");
                        showtoast(
                          text: 'Something went wrong',
                          state: ToastStates.ERORR,
                        );
                      }
                    }).catchError((error) {
                      if (error is DioException) {
                        print("Dio error: ${error.message}");
                        print("Error type: ${error.type}");
                        showtoast(
                          text: 'Failed to logout: ${error.message}',
                          state: ToastStates.ERORR,
                        );
                      } else {
                        print("Unexpected error: ${error.toString()}");
                        showtoast(
                          text: 'Something went wrong',
                          state: ToastStates.ERORR,
                        );
                      }
                    });
                  },
                ),

                ],
                    ),
                  ],
                ),
              ),
              body: TabBarView(
                children: [
                  my_home(),
                  CoursesScreen(),
                  PublicationsScreen(),
                  ConsultantScreen(),
                  RequestsScreen(),
                ],
              ),
            ),
          );
        },

      ),
    );
  }
}
