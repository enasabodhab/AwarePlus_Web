import 'dart:ui';

import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_app/bloc/cubit/login_cubit.dart';
import 'package:flutter_app/bloc/cubit/login_state.dart';
import 'package:flutter_app/componennt/Save_thing.dart';
import 'package:flutter_app/componennt/components.dart';
import 'package:flutter_app/pages/home.dart';
import 'package:flutter_app/pages/super_admin/home_screen_for_super_admin_SuperAdmin.dart';
import 'package:flutter_app/shared/network/local/Dio_Helper/Dio_Healper.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_svg/flutter_svg.dart';


class login extends StatefulWidget{
  login({Key? key}) : super(key: key);

  @override
  State<login> createState() => _loginState();
}

class _loginState extends State<login> {
  final emailController = TextEditingController();

  final passwordController = TextEditingController();

  final formKey = GlobalKey<FormState>();

  bool isPassword = true;

  Widget build(BuildContext context) {
    double fem = MediaQuery.of(context).size.width;
    return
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
      //       ListView(
      //         padding: EdgeInsets.zero,
      //         children: <Widget>[
      //           Container(
      //             width: double.infinity,
      //             height: 123,
      //             child: DrawerHeader(
      //               decoration: BoxDecoration(
      //                 // color: Colors.blue.withOpacity(0.8),
      //               ),
      //               child: Center(
      //                 child: Row(
      //                   crossAxisAlignment: CrossAxisAlignment.start,
      //                   children: [
      //                     Container(
      //                       margin: EdgeInsets.only(left: 0.0),
      //                       width: 110,
      //                       height: 55,
      //                       decoration: BoxDecoration(
      //                         image: DecorationImage(
      //                           image: AssetImage('assets/images/image_2.png'),
      //                         ),
      //                       ),
      //                     ),
      //                     Container(
      //                       width: 32,
      //                       height: 40,
      //                       margin: EdgeInsets.only(right: 16.0),
      //                       child: SvgPicture.asset('assets/vectors/vecto.svg'),
      //                     ),
      //                   ],
      //                 ),
      //               ),
      //             ),
      //           ),
      //           ListTile(
      //             leading: Icon(Icons.person_add),
      //             title: Text('Add Consultant'),
      //             onTap: () {
      //               // Navigate to Add Consultant screen
      //               Navigator.pop(context);
      //             },
      //           ),
      //           ListTile(
      //             leading: Icon(Icons.admin_panel_settings),
      //             title: Text('Add Admin'),
      //             onTap: () {
      //               // Navigate to Add Admin screen
      //               Navigator.pop(context);
      //             },
      //           ),
      //           ListTile(
      //             leading: Icon(Icons.people),
      //             title: Text('All Admins'),
      //             onTap: () {
      //               // Navigate to All Admins screen
      //               Navigator.pop(context);
      //             },
      //           ),
      //           ListTile(
      //             leading: Icon(Icons.logout),
      //             title: Text('Logout'),
      //             onTap: () {
      //               // Perform logout
      //               Navigator.pop(context);
      //             },
      //           ),
      //         ],
      //       ),
      //     ],
      //   ),
      // ),
      BlocProvider(
        create: (BuildContext context) => LoginCubit(),
        child: BlocConsumer<LoginCubit,LoginState>(
          listener: (context, state) {},
          builder: (context, state){
            return Container(
              // margin: EdgeInsets.fromLTRB(186.6, 0, 0, 196.8),
              child: Stack(
                children: [
                  Container(
                    width: fem,
                    height: fem/6,
                    decoration: BoxDecoration(
                      color: Color(0xFF60E1CB),
                    ),
                    child: Stack(
                      children: [
                        Positioned(
                          top: 0,
                          child: Opacity(
                            opacity:1,
                            child: SizedBox(
                              width: fem,
                              height: fem/4,
                              child: SvgPicture.network(
                                'assets/vectors/mask_group_1_x2.svg',
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          top: 0,
                          child: Opacity(
                            opacity: 1,
                            child: SizedBox(
                              width: fem,
                              height: fem/4,
                              child: SvgPicture.network(
                                'assets/vectors/mask_group_x2.svg',
                              ),
                            ),
                          ),
                        ),












































                        //////////////////////////////////////


                      ],
                    ),
                  ),
                  Positioned(
                    top: 120,
                    // bottom: 30,
                    left: 230,
                    right: 850,
                    child: Center(
                      child: Container(
                          height: fem/3.5,
                         // width: fem/4,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: Color(0xFFFDFDFF),
                            boxShadow: [
                              BoxShadow(
                                color: Color(0xFF60E1CB),
                                offset: Offset(0, 14),
                                blurRadius: 19.5,
                              ),
                            ],
                          ),
                          child: SizedBox(
                              child: Container(
                                //  padding: EdgeInsets.fromLTRB(0, 0, 0, 47.6),
                                  child: Stack(
                                    // mainAxisAlignment: MainAxisAlignment.end,
                                    // crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [

                                        Positioned(
                                          // left: 350,
                                          // right: 350,
                                          bottom: 0,

                                          child: Center(
                                            child: Container(
                                              //  margin: EdgeInsets.fromLTRB(0, 0, 0, 41.6),
                                              decoration: BoxDecoration(
                                                color: Color(0xFF60E1CB),
                                                borderRadius: BorderRadius.only(
                                                  bottomRight: Radius.circular(12),
                                                  bottomLeft: Radius.circular(12),
                                                ),
                                                boxShadow: [
                                                  BoxShadow(
                                                    color: Color(0x0F07003B),
                                                    offset: Offset(0, 58),
                                                    blurRadius: 30,
                                                  ),
                                                ],
                                              ),
                                              child: Container(
                                                width: 870.4,
                                                height: 12.1,
                                              ),
                                            ),
                                          ),
                                        ),]
                                  ) ))),
                    ),
                  ),
                  Positioned(
                    top: 140,
                    // bottom: 30,
                    left: 230,
                    right: 850,
                    child: Center(
                      child: Form(
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(50, 0, 50, 0),
                          child: Form(
                            key: formKey,
                            child: SingleChildScrollView(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Padding(
                                        padding: EdgeInsets.only(left: 16,right: 16,top: 8,bottom: 10),
                                        child: Text('Login',
                                          textAlign: TextAlign.center,
                                          style: GoogleFonts.robotoCondensed(
                                            fontWeight: FontWeight.w500,
                                            fontSize: 25,
                                          ),),
                                      ),
                                    ],
                                  ),
                                  Center(child: Divider(height: 20,color: Color(0xFF60E1CB),)),
                                  SizedBox(height:46),
                                  TextFormField(
                                    cursorRadius:Radius.circular(40),
                                    // cursorColor:Color(0xff298b99),
                                    controller:emailController  ,
                                    keyboardType: TextInputType.emailAddress,
                                    onFieldSubmitted: ( String value)//value=string
                                    {
                                      print(value) ;
                                    },
                                    onChanged: (String value )
                                    {
                                      print(value);
                                    },
                                    validator: (value){
                                      if(value!.isEmpty)
                                      {
                                        return' email address must not empty';
                                      }
                                      return null;
                                    },
                                    decoration:InputDecoration(
                                        labelText: "Email Adress",
                                        prefixIcon:
                                        Icon (
                                          Icons.email,color: Color(0xFF60E1CB),
                                        ),
                                        border:OutlineInputBorder(
                                        )
                                    ) ,
                                  ),
                                  SizedBox(
                                    height: 16,
                                  ),
                                  TextFormField(
                                      cursorColor:Color(0xFF60E1CB),
                                      controller:passwordController ,
                                      keyboardType: TextInputType.visiblePassword,
                                      obscureText: isPassword ,
                                      onFieldSubmitted: ( String value)//value=string
                                      {
                                        print(value) ;
                                      },
                                      onChanged: (String value )
                                      {
                                        print(value);
                                      },
                                      validator: (value){
                                        if(value!.isEmpty)
                                        {
                                          return'password is too short';
                                        }
                                        return null;
                                      },
                                      decoration:InputDecoration(
                                          labelText: "pass word",
                                          prefixIcon: Icon (
                                              Icons.lock,color:Color(0xFF60E1CB)
                                          ),
                                          suffixIcon:IconButton(
                                            icon:Icon(
                                                color: Color(0xFF60E1CB),
                                                isPassword?Icons.visibility:Icons.visibility_off
                                            ),
                                            onPressed:(){
                                              setState(() {
                                                isPassword=!isPassword;
                                              });
                                            } ,
                                          ) ,
                                          border:OutlineInputBorder()
                                      )
                                  ),
                                  SizedBox(
                                    height: 50,
                                  ),
                                  ConditionalBuilder(
                                    condition: state is! LoginLodingState,
                                      builder: (context)=>
                                          defultButton(
                                          text: "login",
                                          width: double.infinity,
                                          background: Color(0xFF60E1CB),
                                          isUpperCase: true,
                                          radius: 20.0,
                                          function: (){
                                            if (formKey.currentState!.validate()) {
                                              print(emailController.text);
                                              print(passwordController.text);
                                              print("aaaaaaaaaa");

                                              FormData formData = FormData.fromMap({
                                                'email': emailController.text,
                                                'password': passwordController.text,
                                              });

                                              DioHelper.postData(
                                                url: 'login',
                                                data: formData,
                                              ).then((value) {
                                                print("Response status code: ${value.statusCode}");
                                                print("Response data: ${value.data}");

                                                if (value.statusCode == 200 && value.data['status'] == 'success') {
                                                  print("hello admin");
                                                  print(value.data);
                                                  showtoast(
                                                    text: value.data['status'] ,
                                                    state: ToastStates.SUCCESS,
                                                  );
                                                  // حفظ التوكن
                                                  saveThing.token_login = value.data['authorisation']['token'];
                                                  print(saveThing.token_login);

                                                  // التحقق من role_id
                                                  int roleId = value.data['user']['role_id'];
                                                  if (roleId == 1) {
                                                    // showtoast(
                                                    //   text: 'Logged in Successfully',
                                                    //   state: ToastStates.SUCCESS,
                                                    // );
                                                    Navigator.push(
                                                      context,
                                                      MaterialPageRoute(builder: (context) => home_for_super_admin()),
                                                    );
                                                  } else if (roleId == 2) {
                                                    showtoast(
                                                      text: 'Logged in Successfully',
                                                      state: ToastStates.SUCCESS,
                                                    );
                                                    Navigator.push(
                                                      context,
                                                      MaterialPageRoute(builder: (context) => home()),
                                                    );
                                                  } else {
                                                    print("Unknown role_id: $roleId");
                                                  }
                                                } else {
                                                  if (value.statusCode == 401)
                                                  {
                                                  showtoast(
                                                  text: value.data['error'] ,
                                                  state: ToastStates.SUCCESS,
                                                  );

                                                  }
                                                  print("Error: ${value.data['message']}");
                                                }
                                              }).catchError((error) {
                                                showtoast(
                                                  text: '${error.response?.data['error']}',
                                                  state: ToastStates.SUCCESS,
                                                );
                                                if (error is DioException) {
                                                  print("Dio error: ${error.message}");
                                                  print("Error type: ${error.type}");

                                                } else {
                                                  print("Unexpected error: ${error.toString()}");
                                                }
                                              });
                                            }



                                          }






                                      ),
                                    fallback:(context) => Center(child: CircularProgressIndicator(color: Color(0xFF60E1CB),)) ,




                                  ),

                                  // SizedBox(
                                  //   height: 20,
                                  // ),
                                  //
                                  // Row(
                                  //     mainAxisAlignment:MainAxisAlignment.center,
                                  //     children: [
                                  //       Text('you don\'t have?',
                                  //         style: TextStyle(
                                  //             fontFamily: 'FontMain2'
                                  //         ),),
                                  //       TextButton(
                                  //           onPressed: () {
                                  //             // Navigator.push(
                                  //             //   context,
                                  //             //   MaterialPageRoute(
                                  //             //       builder: (context) => register_for_user()),
                                  //             // );
                                  //           },
                                  //           child: Text('Register now',style: TextStyle(
                                  //               fontFamily: 'FontMain1',
                                  //               color: Color(0xFF0EBE7F)
                                  //           ),)),
                                  //     ]),
                                  // SizedBox(
                                  //   height: 20,
                                  // ),
                                  // Center(
                                  //   child: TextButton(
                                  //       onPressed: () {
                                  //         // Navigator.push(
                                  //         //   context,
                                  //         //   MaterialPageRoute(
                                  //         //       builder: (context) => register_for_user()),
                                  //         // );
                                  //       },
                                  //       child: Text(' are you a consultant ?',style: TextStyle(
                                  //         fontFamily: 'FontMain1',
                                  //         color: Colors.grey, fontSize: 12,
                                  //
                                  //       ),)),
                                  // ),
                                  // Center(
                                  //   child: SizedBox(height: 30,
                                  //     width: 200,
                                  //     child: Divider(
                                  //       color: Colors.black26,
                                  //     ),),
                                  // ),




                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    right: -90,
                    top: 100,
                    child: Container(
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          fit: BoxFit.cover,
                          image: NetworkImage(
                            'assets/images/working_remotely.png',
                          ),
                        ),
                      ),
                      child: Container(
                        width: 690,
                        height: 474,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: -3,
                    left: -400,
                    child: SizedBox(
                      width: fem/2,
                      height: fem/3.4,
                      child: SvgPicture.network(
                        'assets/vectors/container_x2.svg',
                      ),
                    ),
                  ),
                ],
              ),
            );
          },

        ),
      );


  }
}


