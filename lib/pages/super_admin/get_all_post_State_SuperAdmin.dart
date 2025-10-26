import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_app/bloc/Post/cubitgetPosts.dart';
import 'package:flutter_app/bloc/Post/stategetPosts.dart';
import 'package:flutter_app/componennt/Save_thing.dart';
import 'package:flutter_app/componennt/Speciality.dart';
import 'package:flutter_app/componennt/components.dart';
import 'package:flutter_app/model/getPostsByStatusModel.dart';
import 'package:flutter_app/pages/super_admin/PublicationsScreen_SuperAdmin.dart';
import 'package:flutter_app/pages/super_admin/home_screen_for_super_admin_SuperAdmin.dart';

import 'package:flutter_app/shared/network/local/Dio_Helper/Dio_Healper.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

class get_all_post_by_State_SuperAdmin extends StatefulWidget {
  const get_all_post_by_State_SuperAdmin({Key? key}) : super(key: key);

  @override
  State<get_all_post_by_State_SuperAdmin> createState() => _get_all_post_by_State_SuperAdminState();
}

class _get_all_post_by_State_SuperAdminState extends State<get_all_post_by_State_SuperAdmin> {
  @override
  int? _selectedSpecialityId;
  Widget build(BuildContext context) {
    double fem = MediaQuery.of(context).size.width;
    ////////***********************************
    return BlocProvider(
      create: (context) => GetAllPostsCubit()..getAllPosts(),
      child: Material(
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
                          child: InkWell(
                        child: Icon(
                          Icons.arrow_back_ios,
                          color: Colors.black87,
                        ),
                        onTap: () {
                          Navigator.of(context).pop();
                        },
                      )),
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
                top: 110,
                right: 90,
                left: 90,
                child: BlocConsumer<GetAllPostsCubit, GetAllPostState>(
                  listener: (context, state) {
                    // يمكن إضافة معالجة لرسائل الخطأ هنا
                  },
                  builder: (context, state) {
                    if (state is GetAllPostSLoadingState) {
                      return Center(child: CircularProgressIndicator());
                    }
                    else if (state is GetAllPostSuccessState) {
                      GetPostsByStatusModel model = GetAllPostsCubit.get(context).PostsByStatusModel;
                      // تحقق من أن النموذج والبوستات ليست null
                      if ( model.posts != null && model.posts!.isNotEmpty) {
                        return ConditionalBuilder(
                          condition: state is! GetAllPostSLoadingState,
                            builder: (context) => Container(
                              width: fem,
                              height: fem,
                              decoration: BoxDecoration(
                                color: Color(0xFFE9FBF8),
                                borderRadius: BorderRadius.circular(40),
                              ),
                              child: Padding(

                              padding: const EdgeInsets.fromLTRB(30, 50, 30, 30),
                              child: GridView.builder(
                                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 4,
                                  childAspectRatio: (fem / 4) / (fem / 3.2),
                                  crossAxisSpacing: 20,
                                  mainAxisSpacing: 20,
                                ),
                                itemCount: model.posts!.length,
                                itemBuilder: (context, index) {
                                  return Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(12),
                                      color: Color(0xFFFDFDFF),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Color(0x0F07003B),
                                          offset: Offset(0, 58),
                                          blurRadius: 38,
                                        ),
                                      ],
                                    ),
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.all(6.0),
                                          child: Row(
                                            children: [
                                              Padding(
                                                padding: const EdgeInsets.all(8.0),
                                                child: CircleAvatar(
                                                  radius: 20,
                                                  backgroundImage: model.posts![index].consultant?.image != null
                                                      ? NetworkImage(model.posts![index].consultant!.image!)
                                                      : const AssetImage("assets/images/16641807.png") as ImageProvider,
                                                ),
                                              ),
                                              SizedBox(height: 10),
                                              Padding(
                                                padding: const EdgeInsets.all(2.0),
                                                child: Text(
                                                  model.posts![index].consultant?.fullName ?? 'Unknown',
                                                  style: TextStyle(fontWeight: FontWeight.bold),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        // محتوى البوست
                                        SizedBox(height: 10),
                                        Text(
                                          model.posts![index].body ?? '',
                                          style: TextStyle(fontSize: 12),
                                        ),
                                        SizedBox(height: 10),
                                        Container(
                                          height: fem / 8.8,
                                          width: fem / 5,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(12),
                                            image: DecorationImage(
                                              fit: BoxFit.cover,
                                              image: NetworkImage(model.posts![index].image ?? ''),
                                            ),
                                          ),
                                        ),
                                        SizedBox(height: 10),
                                        if (model.posts![index].isAccepted == false) ...[

                                        ]
                                        else if (model.posts![index].isAccepted == true) ...[
                                          Column(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              _buildActionButton('Delete', () {
                                                DioHelper.getData(
                                                  url: 'DeleteApprovedPost/${model.posts![index].id}',
                                                  token: saveThing.token_login,
                                                ).then((value) {
                                                  if (value.statusCode == 200) {
                                                    print(value.data["message"]);
                                                    showtoast(
                                                      text: value.data["message"],
                                                      state: ToastStates.SUCCESS,
                                                    );
                                                    Navigator.push(
                                                      context,
                                                      MaterialPageRoute(
                                                          builder: (context) => home_for_super_admin()),
                                                    );
                                                  } else {
                                                    showtoast(
                                                      text: "Something went wrong",
                                                      state: ToastStates.SUCCESS,
                                                    );
                                                  }
                                                }).catchError((error) {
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
                                              }, 250, 30),
                                            ],
                                          ),
                                        ] else ...[
                                          Column(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Column(
                                                children: [
                                                  _buildActionButton('Reject', () {
                                                    DioHelper.getData(
                                                      url: 'RejectPendingPost/${model.posts![index].id}',
                                                      token: saveThing.token_login,
                                                    ).then((value) {
                                                      if (value.statusCode == 200) {
                                                        print(value.data["message"]);
                                                        showtoast(
                                                          text: value.data["message"],
                                                          state: ToastStates.SUCCESS,
                                                        );
                                                        Navigator.push(
                                                          context,
                                                          MaterialPageRoute(
                                                              builder: (context) => home_for_super_admin()),
                                                        );
                                                      } else {
                                                        showtoast(
                                                          text: "Something went wrong",
                                                          state: ToastStates.SUCCESS,
                                                        );
                                                      }
                                                    }).catchError((error) {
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
                                                  }, 280, 30),
                                                  Spacer(),
                                                  _buildActionButton('Approve', () {
                                                    DioHelper.getData(
                                                      url: 'ApprovePost/${model.posts![index].id}',
                                                      token: saveThing.token_login,
                                                    ).then((value) {
                                                      if (value.statusCode == 200) {
                                                        print(value.data["message"]);
                                                        showtoast(
                                                          text: value.data["message"],
                                                          state: ToastStates.SUCCESS,
                                                        );
                                                        Navigator.push(
                                                          context,
                                                          MaterialPageRoute(
                                                              builder: (context) => PublicationsScreen_SuperAdmin()),
                                                        );
                                                      } else {
                                                        showtoast(
                                                          text: "Something went wrong",
                                                          state: ToastStates.SUCCESS,
                                                        );
                                                      }
                                                    }).catchError((error) {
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
                                                  }, 280, 30),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ],
                                      ],
                                    ),
                                  );
                                },
                              ),
                                                          ),
                            ),
                          fallback: (BuildContext context) => Center(child: CircularProgressIndicator(color: Color(0xFF60E1CB))),

                        );
                      } else {
                        return ConditionalBuilder(
                            condition: state is! GetAllPostSLoadingState,
                            builder: (context) =>Container(child: Center(child: Text("No Post added",  style: GoogleFonts.getFont(
                              'Roboto Condensed',
                              fontWeight: FontWeight.w900,
                              fontSize: 45,
                              height: 1.1,
                              letterSpacing: -0.9,
                              color: Color(0xFF292525),
                            ),))),
                        fallback: (BuildContext context) => Center(child: CircularProgressIndicator(color: Colors.cyanAccent)),);

                    }
                    } else {
                      return ConditionalBuilder(
                          condition: state is! GetAllPostSLoadingState,
                          builder: (context) =>Container(child: Center(child: Text("Something went wrong!",  style: GoogleFonts.getFont(
                            'Roboto Condensed',
                            fontWeight: FontWeight.w900,
                            fontSize: 45,
                            height: 1.1,
                            letterSpacing: -0.9,
                            color: Color(0xFF292525),
                          ),))),
                        fallback: (BuildContext context) => Center(child: CircularProgressIndicator(color: Color(0xFF60E1CB))),
                      );
                    }
                  },
                ),
              ),


              // Stack(
              //   children: <Widget>[
              //     Row(
              //       children: <Widget>[
              //         Visibility(
              //           visible: showFilters,
              //           child: Container(
              //             width: 300,
              //             color: Colors.grey[200],
              //             padding: EdgeInsets.only(top: 60,bottom: 10,left: 10,right: 10),
              //             child: Column(
              //               crossAxisAlignment: CrossAxisAlignment.start,
              //               children: <Widget>[
              //                 SizedBox(height: 20),
              //                 DropdownButton<String>(
              //                   hint: Text('Select Specialization'),
              //                   value: selectedSpecialization,
              //                   onChanged: (String? newValue) {
              //                     setState(() {
              //                       selectedSpecialization = newValue;
              //                     });
              //                   },
              //                   items: filters['Specializations']!
              //                       .map<DropdownMenuItem<String>>((String value) {
              //                     return DropdownMenuItem<String>(
              //                       value: value,
              //                       child: Text(value),
              //                     );
              //                   }).toList(),
              //                 ),
              //                 DropdownButton<String>(
              //                   hint: Text('Select Price'),
              //                   value: selectedPrice,
              //                   onChanged: (String? newValue) {
              //                     setState(() {
              //                       selectedPrice = newValue;
              //                     });
              //                   },
              //                   items: filters['Price']!
              //                       .map<DropdownMenuItem<String>>((String value) {
              //                     return DropdownMenuItem<String>(
              //                       value: value,
              //                       child: Text(value),
              //                     );
              //                   }).toList(),
              //                 ),
              //                 SizedBox(height: 20),
              //                 ElevatedButton(
              //                   onPressed: applyFilters,
              //                   child: Text('Apply Filters'),
              //                 ),
              //               ],
              //             ),
              //           ),
              //         ),
              //         Expanded(
              //           child: Center(
              //             child: Text('Content goes here'),
              //           ),
              //         ),
              //       ],
              //     ),
              //     Positioned(
              //       top: 14,
              //       left: 16,
              //       child: FloatingActionButton(
              //         onPressed: toggleFilters,
              //         child: Icon(showFilters ? Icons.close : Icons.filter_list),
              //       ),
              //     ),
              //   ],
              // ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget _buildActionButton(
    String label, VoidCallback onPressed, double w, double h) {
  return Padding(
    padding: const EdgeInsets.all(8.0),
    child: Container(
      width: w,
      height: h,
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
        borderRadius: BorderRadius.circular(14.0),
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
  );
}
