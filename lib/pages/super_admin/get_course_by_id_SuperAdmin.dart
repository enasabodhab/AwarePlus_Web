import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_app/bloc/GetCourseById/StateGetCourseById.dart';
import 'package:flutter_app/bloc/GetCourseById/cubitGetCourseById.dart';
import 'package:flutter_app/componennt/Save_thing.dart';
import 'package:flutter_app/componennt/components.dart';
import 'package:flutter_app/model/GetCourseByIDModel.dart';

import 'package:flutter_app/pages/get_all_courses_by_Speciality.dart';
import 'package:flutter_app/pages/super_admin/home_screen_for_super_admin_SuperAdmin.dart';
import 'package:flutter_app/shared/network/local/Dio_Helper/Dio_Healper.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:multi_select_flutter/dialog/multi_select_dialog_field.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart';

class get_course_by_id_SuperAdmin extends StatelessWidget {
  const get_course_by_id_SuperAdmin({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double fem = MediaQuery.of(context).size.width;
    return BlocProvider(
      create:  (BuildContext context )=>GetCourseByIdCubit()..getCourseById(),
      child: BlocConsumer<GetCourseByIdCubit,StateGetCourseByIdState>(
        listener: (context,state){},
      builder: (context,state){
          if(GetCourseByIdCubit.get(context).GetCourseByIdModel==null){
            return  Container(child: Center(child: Text(" No Data Added To Course ",
              style: GoogleFonts.getFont(
              'DM Sans',
              fontWeight: FontWeight.w500,
              fontSize: 16,
              color: Color(0xFF60E1CB),
            ),),));

          }
        if (state is StateGetCourseByIdLoadingState) {
          return Center(child: CircularProgressIndicator(color: Color(0xFF60E1CB)));
        }
     if (state is StateGetCourseByIdSuccessState){
      var getCourseById= GetCourseByIdCubit.get(context);
      if(GetCourseByIdCubit.get(context).GetCourseByIdModel==null){
        return  Container(child: Center(child: Text(" No Data Added To Course ",
          style: GoogleFonts.getFont(
            'DM Sans',
            fontWeight: FontWeight.w500,
            fontSize: 16,
            color: Color(0xFF60E1CB),
          ),),));

      }
      return Material(
        child: Container(
          color: Color(0xFFFFFFFF),
          child: Stack(
            children: [
              Positioned(
                // bottom: 16,
                bottom: -80,
                left: 540,
                child: SizedBox(
                  width: fem/2,
                  height: fem/3.4,
                  child: SvgPicture.network(
                    'assets/vectors/container_x2.svg',
                  ),
                ),
              ),
              // Positioned(
              //   top: 500,
              //   //bottom: -10,
              //   left: 780,
              //   child:SizedBox(
              //     width: fem/2,
              //     height: fem/3,
              //     child: Column(
              //       mainAxisAlignment: MainAxisAlignment.start,
              //       crossAxisAlignment: CrossAxisAlignment.start,
              //       children: [
              //         Container(
              //           margin: EdgeInsets.fromLTRB(0, 0, 0, 22.1),
              //           child: Align(
              //             alignment: Alignment.topLeft,
              //             child: ClipRRect(
              //               borderRadius: BorderRadius.circular(1000),
              //               child: SizedBox(
              //                   width: 150.7,
              //                   height: 18,
              //                   child: Divider(height: 50,color:Color(0xFF60E1CB) ,)
              //               ),
              //             ),
              //           ),
              //         ),
              //         Container(
              //           margin: EdgeInsets.fromLTRB(0, 0, 0, 163.4),
              //           child: Text.rich(
              //             TextSpan(
              //               children: [
              //                 WidgetSpan(
              //                   child: Flex(
              //                     direction: Axis.horizontal,
              //                     children: [
              //                       Expanded(
              //                         child: Column(
              //                           crossAxisAlignment: CrossAxisAlignment.start,
              //                           mainAxisSize: MainAxisSize.min,
              //                           children: [
              //                             Text(
              //                               'Psychological counseling',
              //                               style: GoogleFonts.getFont(
              //                                 'Roboto Condensed',
              //                                 fontWeight: FontWeight.w900,
              //                                 fontSize: 35,
              //                                 height: 1.1,
              //                                 letterSpacing: -0.9,
              //                                 color: Color(0xFF292525),
              //                               ),
              //                             ),
              //                             Text(
              //                               ' joni babirs',
              //                               style: GoogleFonts.getFont(
              //                                 'Roboto Condensed',
              //                                 fontWeight: FontWeight.w900,
              //                                 fontSize: 30,
              //                                 height: 1.3,
              //                                 letterSpacing: -0.9,
              //                                 color: Color(0xFF60E1CB),
              //                               ),
              //                             ),
              //                           ],
              //                         ),
              //                       ),
              //                     ],
              //
              //                   ),
              //                 ),
              //               ],
              //             ),
              //           ),
              //         ),
              //
              //       ],
              //     ),
              //   ),
              // ),
              Container(
                //  margin: EdgeInsets.fromLTRB(0.1, 2, 0, 344.4),
                child: Container(
                  width: fem,
                  height: fem / 8,

                  decoration:  BoxDecoration(
                    //borderRadius: BorderRadius.only(bottomLeft: Radius.circular(50),bottomRight: Radius.circular(50),topLeft: Radius.circular(0),topRight: Radius.circular(0)),
                    // borderRadius:  BorderRadius.horizontal(right: Radius.circular(50),left: Radius.circular(60)),
                    color: Color(0xFF60E1CB),

                  ),
                  child: Stack(children: [
                    Positioned(
                      top: 0,
                      bottom: -70,
                      right: 33,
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
                      // bottom: 16,
                      top: 6,
                      right: 1330,
                      child: SizedBox(
                          child: InkWell(child: Icon(Icons.arrow_back_ios,color: Colors.black87,),onTap: (){
                            Navigator.of(context).pop();
                          },)
                      ),
                    ),




                    /////////////////////
                  ]),
                ),
              ),
              Positioned(
                // bottom: 16,
                top: 16,
                left: -300,
                child: SizedBox(
                  width: fem/2,
                  height: fem/3.4,
                  child: SvgPicture.network(
                    'assets/vectors/container_x2.svg',
                  ),
                ),
              ),
              Positioned(
                top: 30,
                //bottom: -10,
                left: 850,
                child: VideoItemData(context,getCourseById.GetCourseByIdModel)  ,
              ),
              Positioned(
                top: 60,
                right: 660,
                child: Center(
                  child: Container(
                      height: fem/2.3,
                      width: fem/3,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: Color(0xFFFDFDFF),
                        boxShadow: [
                          BoxShadow(
                            color:  Color(0xFF60E1CB),
                            offset: Offset(2, 5),
                            blurRadius: 10.5,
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
                  top: 60,
                  right: 660,
                  child: Container(
                      height: fem/2.3,
                      width: fem/3,
                      child: Center(
                        child: Form(
                          child: Form(
                            key: formKye,
                            child:ListView(
                              padding: const EdgeInsets.all(30),
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Padding(
                                      padding: EdgeInsets.only(left: 16, right: 16, top: 8, bottom: 3),
                                      child: Text(
                                        'Course Order',
                                        textAlign: TextAlign.center,
                                        style: GoogleFonts.robotoCondensed(
                                          fontWeight: FontWeight.w500,
                                          fontSize: 23,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                Center(
                                  child: Divider(height: 20, color: Color(0xFF60E1CB)),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(6.0),
                                  child: Row(
                                    children: [
                                      Text(
                                        'Course Name:  ',
                                        style: TextStyle(fontSize: 16, color: Colors.black54),
                                      ),
                                      Text(
                                        ' ${getCourseById.GetCourseByIdModel.courseName} ',
                                        style: TextStyle(fontSize: 16, color: Color(0xFF60E1CB)),
                                      ),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(6.0),
                                  child: Row(
                                    children: [
                                      Text(
                                        'Description:  ',
                                        style: TextStyle(fontSize: 16, color: Colors.black54),
                                      ),
                                      Text(
                                        ' ${getCourseById.GetCourseByIdModel.description}',
                                        style: TextStyle(fontSize: 16, color: Color(0xFF60E1CB)),
                                      ),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(6.0),
                                  child: Row(
                                    children: [
                                      Text(
                                        'Price:  ',
                                        style: TextStyle(fontSize: 16, color: Colors.black54),
                                      ),
                                      Text(
                                        '${getCourseById.GetCourseByIdModel.price} ',
                                        style: TextStyle(fontSize: 16, color: Color(0xFF60E1CB)),
                                      ),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(6.0),
                                  child: Row(
                                    children: [
                                      Text(
                                        'Consultant Name:  ',
                                        style: TextStyle(fontSize: 16, color: Colors.black54),
                                      ),
                                      Text(
                                        ' ${getCourseById.GetCourseByIdModel.consultantName} ',
                                        style: TextStyle(fontSize: 16, color: Color(0xFF60E1CB)),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(height: 20),

                                // Conditional Rows
                                if (getCourseById.GetCourseByIdModel.isAccepted == null) ...
                                [
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      _buildActionButton('Reject', () {
                                          DioHelper.putData(
                                              url:'AcceptCourses/${getCourseById.GetCourseByIdModel.id}/0',
                                              token: saveThing.token_login
                                          ).then((value){
                                            if (value.statusCode==200){
                                              print(value.data["message"]);
                                              showtoast(
                                                text: value.data["message"],
                                                state: ToastStates.SUCCESS,
                                              );
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(builder: (context) => home_for_super_admin()),
                                              );
                                            }else{
                                              showtoast(
                                                text: "Something went wrong",
                                                state: ToastStates.SUCCESS,
                                              );
                                            }
                                          }).catchError((error){

                                            if (error is DioException) {
                                              print("Dio error: ${error.message}");
                                              print("Error type: ${error.type}");
                                              showtoast(
                                                text: 'Something went wrong',
                                                state: ToastStates.ERORR,
                                              );
                                            } else {
                                              print("Unexpected error: ${error.toString()}");
                                            }
                                          });
                                          // Handle reject action
                                        },),
                                      SizedBox(height: 12),
                                      _buildActionButton('Accept', () {
                                        DioHelper.putData(
                                            url:'AcceptCourses/${getCourseById.GetCourseByIdModel.id}/1',
                                            token: saveThing.token_login
                                        ).then((value){
                                          if (value.statusCode==200){
                                            print(value.data["message"]);
                                            showtoast(
                                              text: value.data["message"],
                                              state: ToastStates.SUCCESS,
                                            );
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(builder: (context) => home_for_super_admin()),
                                            );
                                          }else{
                                            showtoast(
                                              text: "Something went wrong",
                                              state: ToastStates.SUCCESS,
                                            );
                                          }
                                        }).catchError((error){

                                          if (error is DioException) {
                                            print("Dio error: ${error.message}");
                                            print("Error type: ${error.type}");
                                            showtoast(
                                              text: 'Something went wrong',
                                              state: ToastStates.ERORR,
                                            );
                                          } else {
                                            print("Unexpected error: ${error.toString()}");
                                          }
                                        });
                                        // Handle reject action
                                      }),
                                      SizedBox(height: 12),
                                      _buildActionButton('Delete', () {
                                        DioHelper.deleteData(
                                            url:'DeleteCourse/${getCourseById.GetCourseByIdModel.id}',
                                            token: saveThing.token_login
                                        ).then((value){
                                          if (value.statusCode==200){
                                            print(value.data["message"]);
                                            showtoast(
                                              text: value.data["message"],
                                              state: ToastStates.SUCCESS,
                                            );
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(builder: (context) => home_for_super_admin()),
                                            );
                                          }else{
                                            showtoast(
                                              text: "Something went wrong",
                                              state: ToastStates.SUCCESS,
                                            );
                                          }
                                        }).catchError((error){

                                          if (error is DioException) {
                                            print("Dio error: ${error.message}");
                                            print("Error type: ${error.type}");
                                            showtoast(
                                              text: 'Something went wrong',
                                              state: ToastStates.ERORR,
                                            );
                                          } else {
                                            print("Unexpected error: ${error.toString()}");
                                          }
                                        });
                                        // Handle reject action
                                      }),
                                      SizedBox(height: 10),

                                    ],
                                  ),
                                ]
                                else if (getCourseById.GetCourseByIdModel.isAccepted == 0) ...[
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      SizedBox(height: 12),
                                      _buildActionButton('Delete', () {
                                        DioHelper.deleteData(
                                            url:'DeleteCourse/${getCourseById.GetCourseByIdModel.id}',
                                            token: saveThing.token_login
                                        ).then((value){
                                          if (value.statusCode==200){
                                            print(value.data["message"]);
                                            showtoast(
                                              text: value.data["message"],
                                              state: ToastStates.SUCCESS,
                                            );
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(builder: (context) => home_for_super_admin()),
                                            );
                                          }else{
                                            showtoast(
                                              text: "Something went wrong",
                                              state: ToastStates.SUCCESS,
                                            );
                                          }
                                        }).catchError((error){

                                          if (error is DioException) {
                                            print("Dio error: ${error.message}");
                                            print("Error type: ${error.type}");
                                            showtoast(
                                              text: 'Something went wrong',
                                              state: ToastStates.ERORR,
                                            );
                                          } else {
                                            print("Unexpected error: ${error.toString()}");
                                          }
                                        });
                                        // Handle reject action
                                      }),
                                      SizedBox(height: 12),
                                    ],
                                  ),
                                ]
                                else ...[
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      SizedBox(height: 12),
                                      _buildActionButton('Delete', () {
                                        DioHelper.deleteData(
                                            url:'DeleteCourse/${getCourseById.GetCourseByIdModel.id}',
                                            token: saveThing.token_login
                                        ).then((value){

                                          if (value.statusCode==200){
                                            print(value.data["message"]);
                                            showtoast(
                                              text: value.data["message"],
                                              state: ToastStates.SUCCESS,
                                            );
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(builder: (context) => home_for_super_admin()),
                                            );
                                          }else{
                                            showtoast(
                                              text: "Something went wrong",
                                              state: ToastStates.SUCCESS,
                                            );
                                          }
                                        }).catchError((error){

                                          if (error is DioException) {
                                            print("Dio error: ${error.message}");
                                            print("Error type: ${error.type}");
                                            showtoast(
                                              text: 'Something went wrong',
                                              state: ToastStates.ERORR,
                                            );
                                          } else {
                                            print("Unexpected error: ${error.toString()}");
                                          }
                                        });
                                        // Handle reject action
                                      }),
                                      SizedBox(height: 12),
                                    ],
                                  ),
                                ],
                              ].map((child) => Padding(
                                padding: EdgeInsets.symmetric(vertical: 8.0),
                                child: child,
                              )).toList(),
                            )




                            ,
                          ),
                        ),
                      )))],
          ),

        ),
      );
    }
    else if (state is StateGetCourseByIdErrorState) {
      return Center(child: Text('Error: ${state.error}'));
    } else {
      return Container(); // Handle other states if necessary
    }
        }

      ),
    );
  }
}
var formKye= GlobalKey< FormState>();
Widget VideoItemData(BuildContext context, GetCourseById model) {
  var mdw = MediaQuery.of(context).size.width;
  // التأكد من أن قائمة الفيديوهات ليست فارغة
  if (model.videos == null || model.videos!.isEmpty) {
    return Container(
      decoration: BoxDecoration(
        color: Color(0xFFE9FBF8),
        borderRadius: BorderRadius.circular(40),
      ),
      height: mdw /2.2,
      width: mdw/3,
      child: Center(
        child: Text(
          'لا يوجد فيديوهات مضافة',
          style: GoogleFonts.getFont(
            'Rubik',
            fontWeight: FontWeight.w500,
            fontSize: 18,
            color: const Color(0xFF0E0E0E),
          ),
        ),
      ),
    );
  }
  return SingleChildScrollView(
    child: Column(
      children: [
        Container(
          decoration: BoxDecoration(
            color: Color(0xFFE9FBF8),
            borderRadius: BorderRadius.circular(40),
          ),
          height: mdw /2.2,
          width: mdw/3,
          child: ListView.builder(
            itemCount:model.videos!.length ,
            itemBuilder: (context, index) {
              // تأكد من استخدام رابط صالح هنا
              String? videoId = YoutubePlayerController.convertUrlToId("${model.videos![index].url}");
              return ListTile(
                title: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: 'Video No.${model.videos?[index].videoNumber} : ',
                        style: GoogleFonts.getFont(
                          'Rubik',
                          fontWeight: FontWeight.w500,
                          fontSize: 16,
                          letterSpacing: -0.3,
                          color: Color(0x4D0EBE8f),
                        ),
                      ),
                      TextSpan(
                        text:  model.videos![index].videoName,
                        style: GoogleFonts.getFont(
                          'Rubik',
                          fontWeight: FontWeight.w400,
                          fontSize: 14,
                          letterSpacing: -0.3,
                        ),
                      ),
                    ],
                  ),
                ),
                subtitle: YoutubePlayerIFrame(
                  controller: YoutubePlayerController(
                    initialVideoId: videoId ?? '', // استخدم معرف الفيديو هنا
                    params: YoutubePlayerParams(
                      autoPlay: false,
                      mute: false,
                    ),
                  ),
                  // aspectRatio: 16 / 9,
                ),
              );
            },
          ),
        ),
      ],
    ),
  );
}

Widget _buildActionButton(String label, VoidCallback onPressed) {
  return Container(
    width: 300,
    height: 40.0,
    child: TextButton(
      onPressed: onPressed,
      child: Text(
        label,
        style: TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontFamily: 'FontMain',
        ),
      ),
    ),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(16.0),
      gradient: LinearGradient(
        colors: [
          Color(0xFF60E1CB),
          Color(0xFF60E1CB),
        ],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ),
    ),
  );
}