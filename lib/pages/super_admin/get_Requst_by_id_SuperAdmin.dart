import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:flutter_app/bloc/ConsultantJoinOrderById/cubitConsultantJoinOrderById.dart';
import 'package:flutter_app/bloc/ConsultantJoinOrderById/stateConsultantJoinOrderById.dart';
import 'package:flutter_app/model/ConsultantJoinOrderByIDModel.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:multi_select_flutter/dialog/multi_select_dialog_field.dart';

class get_Requst_by_id_SuperAdmin extends StatelessWidget {
  const get_Requst_by_id_SuperAdmin({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double fem = MediaQuery.of(context).size.width;
    return  Material(
      child: BlocProvider(
        create:  (BuildContext context )=>ConsultantJoinOrderByIdCubit()..getConsultantJoinOrderById(),
        child: BlocConsumer<ConsultantJoinOrderByIdCubit,ConsultantJoinOrderByIdState>(
          listener: (context,state){},
            builder: (context,state){
              ConsultantJoinOrderByIDModel consultantJoinOrderByIDModel= ConsultantJoinOrderByIdCubit.get(context).consultantJoinOrderByIDModel;
            return ConditionalBuilder(
              condition: state is! ConsultantJoinOrderByIdLoadingState,
              builder: (context)=>
                Container(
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
                    Positioned(
                      bottom: -50,
                      left: 790,
                      child: Container(
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            // fit: BoxFit.cover,
                            image: NetworkImage(
                              'assets/images/an-illustration-depicts-a-mfree-vector.jpg',
                            ),
                          ),
                        ),
                        child: Container(
                          width: 500 ,
                          height: 600,
                        ),
                      ),
                    ),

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
                                              ' Consultant Order',
                                              textAlign: TextAlign.center,
                                              style: GoogleFonts.robotoCondensed(
                                                fontWeight: FontWeight.w500,
                                                fontSize: 23,
                                                color: Colors.black, // Set the color here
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
                                              'Name :  ',
                                              style: TextStyle(fontSize: 16, color: Colors.black54),
                                            ),
                                            Text(
                                              '  ${consultantJoinOrderByIDModel.name}  ',
                                              style: TextStyle(fontSize: 16, color: Color(0xFF60E1CB)),
                                            ),
                                          ],
                                        ),
                                      ),
                                      // SizedBox(height: 10), // Added to separate containers
                                      Padding(
                                        padding: const EdgeInsets.all(6.0),
                                        child: Row(
                                          children: [
                                            Text(
                                              'Email :  ',
                                              style: TextStyle(fontSize: 16, color: Colors.black54),
                                            ),
                                            Text(
                                              '   ${consultantJoinOrderByIDModel.email}  ',
                                              style: TextStyle(fontSize: 16, color: Color(0xFF60E1CB)),
                                            ),
                                          ],
                                        ),
                                      ),
                                      //SizedBox(height: 10), // Added to separate containers
                                      Padding(
                                        padding: const EdgeInsets.all(6.0),
                                        child: Row(
                                          children: [
                                            Text(
                                              'PhoneNumber :  ',
                                              style: TextStyle(fontSize: 16, color: Colors.black54),
                                            ),
                                            Text(
                                              '   ${consultantJoinOrderByIDModel.phoneNumber}  ',
                                              style: TextStyle(fontSize: 16, color: Color(0xFF60E1CB)),
                                            ),
                                          ],
                                        ),
                                      ),
                                      //  SizedBox(height: 10), // Added to separate containers
                                      Padding(
                                        padding: const EdgeInsets.all(6.0),
                                        child: Row(
                                          children: [
                                            Text(
                                              'Age :  ',
                                              style: TextStyle(fontSize: 16, color: Colors.black54),
                                            ),
                                            Text(
                                              '  ${consultantJoinOrderByIDModel.age} ',
                                              style: TextStyle(fontSize: 16, color: Color(0xFF60E1CB)),
                                            ),
                                          ],
                                        ),
                                      ),
                                      //SizedBox(height: 10), // Added to separate containers
                                      Padding(
                                        padding: const EdgeInsets.all(6.0),
                                        child: Row(
                                          children: [
                                            Text(
                                              'YearsOfExperience :  ',
                                              style: TextStyle(fontSize: 16, color: Colors.black54),
                                            ),
                                            Text(
                                              '   ${consultantJoinOrderByIDModel.yearsOfExperience}  ',
                                              style: TextStyle(fontSize: 16, color: Color(0xFF60E1CB)),
                                            ),
                                          ],
                                        ),
                                      ),
                                      //SizedBox(height: 10), // Added to separate containers
                                      Padding(
                                        padding: const EdgeInsets.all(6.0),
                                        child: Row(
                                          children: [
                                            Text(
                                              'Languages :  ',
                                              style: TextStyle(fontSize: 16, color: Colors.black54),
                                            ),
                                            Text(
                                              '   ${consultantJoinOrderByIDModel.languages}  ',
                                              style: TextStyle(fontSize: 16, color: Color(0xFF60E1CB)),
                                            ),
                                          ],
                                        ),
                                      ),
                                      // SizedBox(height: 10), // Added to separate containers
                                      Padding(
                                        padding: const EdgeInsets.all(6.0),
                                        child: Row(
                                          children: [
                                            Text(
                                              'Country :  ',
                                              style: TextStyle(fontSize: 16, color: Colors.black54),
                                            ),
                                            Text(
                                              '   ${consultantJoinOrderByIDModel.country}  ',
                                              style: TextStyle(fontSize: 16, color: Color(0xFF60E1CB)),
                                            ),
                                          ],
                                        ),
                                      ),
                                      //SizedBox(height: 20),
                                      Padding(
                                        padding: const EdgeInsets.all(6.0),
                                        child: Row(
                                          children: [
                                            Text(
                                              'AboutYou :  ',
                                              style: TextStyle(fontSize: 16, color: Colors.black54),
                                            ),
                                            Text(
                                              '   ${consultantJoinOrderByIDModel.aboutYou} ',
                                              style: TextStyle(fontSize: 14, color: Color(0xFF60E1CB)),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(6.0),
                                        child: Row(
                                          children: [
                                            Text(
                                              'Domain :  ',
                                              style: TextStyle(fontSize: 16, color: Colors.black54),
                                            ),
                                            Text(
                                              '   ${consultantJoinOrderByIDModel.domainNames} ',
                                              style: TextStyle(fontSize: 10, color: Color(0xFF60E1CB)),
                                            ),
                                          ],
                                        ),
                                      ),
                                      // SizedBox(height: 20),
                                      // Row(
                                      //   children: [
                                      //     Container(
                                      //       width: 100,
                                      //       height: 45.0,
                                      //       child: TextButton(
                                      //         onPressed: () {
                                      //           // Handle reject action
                                      //         },
                                      //         child: Text(
                                      //           'Reject',
                                      //           style: TextStyle(
                                      //             color: Colors.white,
                                      //             fontSize: 16,
                                      //             fontFamily: 'FontMain',
                                      //           ),
                                      //         ),
                                      //       ),
                                      //       decoration: BoxDecoration(
                                      //         borderRadius: BorderRadius.circular(12.0),
                                      //         gradient: LinearGradient(
                                      //           colors: [
                                      //             Color(0xFF60E1CB),
                                      //             Color(0xFF60E1CB),
                                      //           ],
                                      //           begin: Alignment.topCenter,
                                      //           end: Alignment.bottomCenter,
                                      //         ),
                                      //       ),
                                      //     ),
                                      //     Spacer(),
                                      //     Container(
                                      //       width: 100,
                                      //       height: 45.0,
                                      //       child: TextButton(
                                      //         onPressed: () {
                                      //           // Handle accept action
                                      //         },
                                      //         child: Text(
                                      //           'Accept',
                                      //           style: TextStyle(
                                      //             color: Colors.white,
                                      //             fontSize: 16,
                                      //             fontFamily: 'FontMain',
                                      //           ),
                                      //         ),
                                      //       ),
                                      //       decoration: BoxDecoration(
                                      //         borderRadius: BorderRadius.circular(12.0),
                                      //         gradient: LinearGradient(
                                      //           colors: [
                                      //             Color(0xFF60E1CB),
                                      //             Color(0xFF60E1CB),
                                      //           ],
                                      //           begin: Alignment.topCenter,
                                      //           end: Alignment.bottomCenter,
                                      //         ),
                                      //       ),
                                      //     ),
                                      //   ],
                                      // ),
                                    ].map((child) => Padding(padding: EdgeInsets.symmetric(vertical: 8.0), child: child)).toList(),
                                  )



                                  ,
                                ),
                              ),
                            )))],
                ),

              ),
              fallback: (BuildContext context) => Center(
                  child: CircularProgressIndicator(
                      color: Color(0xFF60E1CB))),

            );
            }
           ,
        ),
      ),
    );
  }
}
var formKye= GlobalKey< FormState>();
