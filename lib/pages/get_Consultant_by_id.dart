import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:dio/dio.dart';
import 'package:flutter_app/componennt/Save_thing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_app/model/get_about_consultant_model.dart';
import 'package:flutter_app/pages/ConsultantScreen.dart';
import 'package:flutter_app/pages/home.dart';
import 'package:flutter_app/shared/network/local/Dio_Helper/Dio_Healper.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:multi_select_flutter/dialog/multi_select_dialog_field.dart';

import '../bloc/GetAllCoursesinDashboard/stateGetAllCoursesinDashboard.dart';
import '../bloc/GetConsultantById/cubitGetConsultantById.dart';
import '../bloc/GetConsultantById/stateGetConsultantById.dart';
import '../componennt/Save_thing.dart';
import '../componennt/components.dart';
import '../model/GetConsultantByIDModel.dart';
import '../model/get_reviews_consultant_model.dart';
class get_consultant_by_id extends StatefulWidget{
  @override
  State<get_consultant_by_id> createState() => _get_consultant_by_idState();
}

class _get_consultant_by_idState extends State<get_consultant_by_id>with TickerProviderStateMixin{

  late TabController _tabController;
  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double fem = MediaQuery.of(context).size.width;
    return  BlocProvider(
      create:  (BuildContext context )=>ConsultantByIdCubit()..getConsultantById(),
      child: BlocConsumer<ConsultantByIdCubit,stateGetConsultantById>(
        listener: (context,state){},
          builder: (context,state){
            GetConsultantByIdModel getConsultantByIdModel= ConsultantByIdCubit.get(context).getConsultantByIdModel;
            GetAboutConsultantModel? getAboutConsultantModel= ConsultantByIdCubit.get(context).aboutConsultantModel;
            //List<GetReviewsConsultantModel> getReviewsConsultantModel=ConsultantByIdCubit.get(context).ratings;
            return  ConditionalBuilder(
              condition: state is! GetConsultantByIdLoadingState,
              builder: (context)=> Material(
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
                        Positioned(
                          bottom: -50,
                          left: 790,
                          child: Container(
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                // fit: BoxFit.cover,
                                image: NetworkImage(
                                  'assets/images/interview-concept-illustration_114360-1482.jpg',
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
                          right: 670,
                          child: Center(
                            child: Container(
                                height: fem/2.2,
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
                          right: 670,
                          child: Center(
                            child: Container(
                              height: fem / 2.2,
                              width: fem / 3,
                              child: Center(
                                child: DefaultTabController(
                                  length: 3,
                                  child: Center(
                                    child: Column(
                                      children: <Widget>[
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Padding(
                                              padding: const EdgeInsets.all(20.0),
                                              child: CircleAvatar(
                                                radius: 50,
                                                backgroundImage: getConsultantByIdModel.data!.image == saveThing.baseUrl
                                                    ? AssetImage("assets/images/16641807.png") as ImageProvider
                                                    : NetworkImage("${getConsultantByIdModel.data!.image}"),
                                              ),
                                            )


                                          ],
                                        ),
                                        SizedBox(height: 20),
                                        // Padding(
                                        //   padding: EdgeInsets.only(left: 35, right: 35, top: 10, bottom: 3),
                                        //   child: Center(
                                        //     child: Divider(height: 80,color: Color(0xFF60E1CB)),
                                        //   ),
                                        // ),
                                        TabBar(
                                          tabs: [
                                            Tab(text: 'About'),
                                            // Tab(text: 'Rating'),
                                          ],
                                          indicatorColor: Color(0xFF60E1CB),
                                          labelColor: Color(0xFF60E1CB),
                                          unselectedLabelColor: Colors.grey,
                                        ),
                                        Expanded(
                                          child: TabBarView(
                                            children: [
                                              Container(
                                                child: Container(
                                                  child: Padding(
                                                    padding: EdgeInsets.only(left: 35, right: 35, top: 10, bottom: 3),
                                                    child: ListView(
                                                      children: [
                                                        Padding(
                                                          padding: const EdgeInsets.all(6.0),
                                                          child: Row(
                                                            children: [
                                                              Text(
                                                                'Name :  ',
                                                                style: TextStyle(fontSize: 16, color: Colors.black54),
                                                              ),
                                                              Text(
                                                                '  ${getConsultantByIdModel.data!.fullName} ',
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
                                                                'Bio :  ',
                                                                style: TextStyle(fontSize: 16, color: Colors.black54),
                                                              ),
                                                              Text(
                                                                '  ${getConsultantByIdModel.data!.aboutYou} ',
                                                                style: TextStyle(fontSize: 12, color: Color(0xFF60E1CB)),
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
                                                                '  ${getConsultantByIdModel.data!.phoneNumber}  ',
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
                                                              Row(
                                                                children: [
                                                                  Text(
                                                                    'Age :  ',
                                                                    style: TextStyle(fontSize: 16, color: Colors.black54),
                                                                  ),
                                                                  Text(
                                                                    '${getConsultantByIdModel.data!.age} ',
                                                                    style: TextStyle(fontSize: 16, color: Color(0xFF60E1CB)),
                                                                  ),
                                                                ],
                                                              ),
                                                              Spacer(),
                                                              Row(
                                                                children: [
                                                                  Text(
                                                                    'Years Of Experience :  ',
                                                                    style: TextStyle(fontSize: 16, color: Colors.black54),
                                                                  ),
                                                                  Text(
                                                                    '${getConsultantByIdModel.data!.yearsOfExperience} ',
                                                                    style: TextStyle(fontSize: 16, color: Color(0xFF60E1CB)),
                                                                  ),
                                                                ],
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
                                                                'domains :  ',
                                                                style: TextStyle(fontSize: 16, color: Colors.black54),
                                                              ),
                                                              Text(
                                                                ' ${getConsultantByIdModel.data!.domainNames}  ',
                                                                style: TextStyle(fontSize: 10, color: Color(0xFF60E1CB)),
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
                                                                'available Time:  ',
                                                                style: TextStyle(fontSize: 16, color: Colors.black54),
                                                              ),
                                                              Text(
                                                                '${getConsultantByIdModel.data!.availableTime}',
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
                                                                '${getConsultantByIdModel.data!.country}',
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
                                                                'languages:  ',
                                                                style: TextStyle(fontSize: 16, color: Colors.black54),
                                                              ),
                                                              Text(
                                                                '${getAboutConsultantModel!.languages}',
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
                                                                'session price :  ',
                                                                style: TextStyle(fontSize: 16, color: Colors.black54),
                                                              ),
                                                              Text(
                                                                '${getAboutConsultantModel!.session_price} ',
                                                                style: TextStyle(fontSize: 14, color: Color(0xFF60E1CB)),
                                                              ),
                                                            ],
                                                          ),
                                                        ),


                                                        SizedBox(height: 40),
                                                        Container(
                                                          width: 200,
                                                          height: 45.0,
                                                          child: TextButton(
                                                            onPressed: () {
                                                              saveThing.consultantId =getConsultantByIdModel.data!.id;
                                                              DioHelper.deleteData(
                                                                  url:'DeleteConsultant/${getConsultantByIdModel.data!.id}',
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
                                                                    MaterialPageRoute(builder: (context) => home()),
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
                                                            },
                                                            child: Text(
                                                              'delete',
                                                              style: TextStyle(
                                                                color: Colors.white,
                                                                fontSize: 16,
                                                                fontFamily: 'FontMain',
                                                              ),
                                                            ),
                                                          ),
                                                          decoration: BoxDecoration(
                                                            borderRadius: BorderRadius.circular(12.0),
                                                            gradient: LinearGradient(
                                                              colors: [
                                                                Color(0xFF60E1CB),
                                                                Color(0xFF60E1CB),
                                                              ],
                                                              begin: Alignment.topCenter,
                                                              end: Alignment.bottomCenter,
                                                            ),
                                                          ),
                                                        ),
                                                        SizedBox(height: 20),
                                                      ].map((child) => Padding(padding: EdgeInsets.symmetric(vertical: 4.0), child: child)).toList(),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              // buildRatingSection()
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ])
              ),
                        ),
              fallback: (BuildContext context) => Center(
                  child: CircularProgressIndicator(
                      color: Color(0xFF60E1CB))),

            );
      }

      ),
    );
  }
  // Widget buildRatingSection() {
  //   return BlocConsumer<ConsultantByIdCubit,stateGetConsultantById>(
  //     listener: (context, state) {
  //
  //     },
  //     builder: (context, state) {
  //       return ListView.builder(
  //         scrollDirection: Axis.vertical,
  //         shrinkWrap: true,
  //         itemCount: ConsultantByIdCubit.get(context).ratings.length,
  //         itemBuilder: (context, index) =>buildRatingItem(ConsultantByIdCubit.get(context).ratings[index]),
  //
  //       );
  //     },
  //   );
  // }
  // Widget buildRatingItem(GetReviewsConsultantModel model){
  //   return Card(
  //     child: Padding(
  //       padding: const EdgeInsets.all(16.0),
  //       child: SingleChildScrollView(
  //         child: Column(
  //           crossAxisAlignment: CrossAxisAlignment.start,
  //           children: [
  //
  //             Column(
  //               crossAxisAlignment: CrossAxisAlignment.start,
  //               children: [
  //                 Text(
  //                   '${model.review}',
  //                   style: TextStyle(
  //                     fontSize: 16,
  //                   ),
  //                 ),
  //                 SizedBox(height: 8),
  //
  //                 Text(
  //                   'By ${model.user_name}',
  //                   style: TextStyle(
  //                     fontSize: 12,
  //                     fontStyle: FontStyle.italic,
  //                     color: Colors.grey,
  //                   ),
  //                 ),
  //               ],
  //             ),
  //             // SizedBox(height: 8),
  //             // buildDivider(),
  //             SizedBox(height: 8),
  //
  //
  //           ],
  //         ),
  //       ),
  //     ),
  //   );
  // }
  Widget _buildRichText(String label, String value, Color textColor) {
    return Padding(
      padding: EdgeInsets.only(bottom: 6),
      child: Container(
        width: double.infinity,
        // Full width
        // height: 150,
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(4), // Circular border radius
          border: Border.all(
            color: Colors.white, // Border color
            width: 2, // Border width
          ),
        ),
        child: Text.rich(
          TextSpan(
            children: [
              WidgetSpan(
                child: Flex(
                  direction: Axis.horizontal,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            '$label',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.green,
                            ),
                          ),
                          Text(
                            '$value',
                            style: TextStyle(
                              fontSize: 16,
                              color: textColor,
                            ),
                          ),
                        ],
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
}}