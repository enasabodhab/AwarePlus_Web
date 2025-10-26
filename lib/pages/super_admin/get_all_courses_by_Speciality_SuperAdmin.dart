import 'package:cached_network_image/cached_network_image.dart';
import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:flutter_app/bloc/GetAllCoursesinDashboard/cubitGetAllCoursesinDashboard.dart';
import 'package:flutter_app/bloc/GetAllCoursesinDashboard/stateGetAllCoursesinDashboard.dart';
import 'package:flutter_app/componennt/Save_thing.dart';
import 'package:flutter_app/componennt/Speciality.dart';
import 'package:flutter_app/pages/get_course_by_id.dart';
import 'package:flutter_app/pages/super_admin/get_course_by_id_SuperAdmin.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

class get_all_courses_by_Speciality_SuperAdmin extends StatelessWidget {
  final List<Speciality2> _specialities = [
    Speciality2(id: 0, name: "All"),
    Speciality2(id: 1, name: "Family"),
    Speciality2(id: 2, name: "Trauma therapy"),
    Speciality2(id: 3, name: "relations "),
    Speciality2(
      id: 4,
      name: "disorders",
    ),
    Speciality2(
      id: 5,
      name: "Addiction",
    ),
    Speciality2(
      id: 6,
      name: "anxiety&depression",
    ),
    Speciality2(
      id: 7,
      name: "childhood",
    ),
    Speciality2(
      id: 8,
      name: "adolescence",
    ),
    Speciality2(
      id: 9,
      name: "Study life",
    ),
    Speciality2(
      id: 10,
      name: "Career",
    ),
  ];
  Widget build(BuildContext context) {
    double fem = MediaQuery.of(context).size.width;
    // final List<Speciality2> _specialities = [
    //   Speciality2(id: 1, name: "Cardiology"),
    //   Speciality2(id: 2, name: "Dermatology"),
    //   Speciality2(id: 3, name: "Neurology"),
    //   Speciality2(
    //     id: 4,
    //     name: "Pediatrics",
    //   ),
    //   Speciality2(
    //     id: 5,
    //     name: "Psychiatry",
    //   ),
    //   Speciality2(
    //     id: 6,
    //     name: "Oncology",
    //   ),
    //   Speciality2(
    //     id: 7,
    //     name: "Radiology",
    //   ),
    //   Speciality2(
    //     id: 8,
    //     name: "Surgery",
    //   ),
    //   Speciality2(
    //     id: 9,
    //     name: "Urology",
    //   ),
    //   Speciality2(
    //     id: 10,
    //     name: "Orthopedics",
    //   ),
    // ];

    Widget a = Container(
      width: fem,
      height: fem,
      child: Padding(
          padding: const EdgeInsets.fromLTRB(0, 0, 0, 530),
          child: GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4, // عدد الأعمدة
                childAspectRatio:
                    (fem / 6) / (fem / 4.8), // نسبة العرض إلى الارتفاع
                crossAxisSpacing: 16, // المسافة الأفقية بين العناصر
                mainAxisSpacing: 16, // المسافة العمودية بين العناصر
              ),
              itemCount: 40,
              itemBuilder: (context, index) {
                return Container(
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
                  child: SizedBox(
                    width: fem / 6,
                    height: fem / 4,
                    child: Container(
                      padding: EdgeInsets.fromLTRB(0, 0, 0, 20),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            // height: fem / 8,
                            // width: fem / 6,
                            margin: EdgeInsets.fromLTRB(0, 0, 0, 26.2),
                            child: Container(
                              height: fem / 8,
                              width: fem / 5,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                image: DecorationImage(
                                  fit: BoxFit.cover,
                                  image: NetworkImage(
                                    'assets/images/mask_5.png',
                                  ),
                                ),
                              ),
                              child: Stack(
                                children: [
                                  Positioned(
                                    left: -12.8,
                                    top: 0,
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: Color(0xFF60E1CB),
                                        borderRadius:
                                            BorderRadius.circular(1000),
                                      ),
                                      child: Container(
                                        width: 65.9,
                                        height: 27,
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    left: 2,
                                    top: 0,
                                    child: Container(
                                      height: 198.2,
                                      // padding: EdgeInsets.fromLTRB(
                                      //     -12.8, 0, 0, 0),
                                      child: Text(
                                        '20 \$',
                                        style: GoogleFonts.getFont(
                                          'Roboto Condensed',
                                          fontWeight: FontWeight.w500,
                                          fontSize: 14,
                                          height: 1.9,
                                          color: Color(0xFFFFFFFF),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Container(
                            margin: EdgeInsets.fromLTRB(0, 0, 0, 0),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Container(
                                  margin:
                                      EdgeInsets.fromLTRB(16.4, 0, 16.4, 6.4),
                                  child: Text(
                                    'Do millennials care about saving?',
                                    style: GoogleFonts.getFont(
                                      'Roboto Condensed',
                                      fontWeight: FontWeight.w700,
                                      fontSize: 14,
                                      height: 1.4,
                                      letterSpacing: -0.5,
                                      color: Color(0xFF292525),
                                    ),
                                  ),
                                ),
                                Container(
                                  margin: EdgeInsets.fromLTRB(0, 0, 0, 22),
                                  child: Opacity(
                                    opacity: 0.4,
                                    child: Text(
                                      'Curabitur tincidunt sed neque id pretium. Aenean volutpat tristique tincidunt. Pellentesque ac urna.',
                                      textAlign: TextAlign.center,
                                      style: GoogleFonts.getFont(
                                        'DM Sans',
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12,
                                        color: Color(0xFF000000),
                                      ),
                                    ),
                                  ),
                                ),
                                Container(
                                  margin: EdgeInsets.fromLTRB(0, 0, 0, 0),
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: Color(0xFF60E1CB),
                                      borderRadius: BorderRadius.circular(1000),
                                    ),
                                    child: Container(
                                      width: 135.4,
                                      padding:
                                          EdgeInsets.fromLTRB(2.6, 5, 0, 6),
                                      child: Center(
                                        child: Text(
                                          'Read More',
                                          style: GoogleFonts.getFont(
                                            'DM Sans',
                                            fontWeight: FontWeight.w700,
                                            fontSize: 12,
                                            color: Color(0xFFFFFFFF),
                                          ),
                                        ),
                                      ),
                                    ),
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
              })

          ////////////////////////////////

          ),
    );
    ////////***********************************
    return BlocProvider(
      create: (context) => GetAllCoursesinDashboardCubit(),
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
                              'All Courses',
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
                          'All courses that consultants want to add',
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
                // bottom: 16,
                top: 6,
                right: 1330,
                child: SizedBox(
                    child: InkWell(child: Icon(Icons.arrow_back_ios,color: Colors.black87,),onTap: (){
                      Navigator.of(context).pop();
                    },)
                ),
              ),
              Positioned(
                  top: 110,
                  right: 90,
                  left: 90,
                  child: Container(
                    width: fem,
                    height: fem,
                    child: Container(
                      width: fem,
                      height: fem,
                      child: Column(
                        children: [
                          BlocConsumer<GetAllCoursesinDashboardCubit,
                                  GetAllCoursesinDashboardState>(
                              listener: (context,state){},
                              builder: (context, state) {
                            int? selectedSpecialityId = context
                                .read<GetAllCoursesinDashboardCubit>()
                                .selectedSpecialityId;
                            return Wrap(
                              spacing: 4.0,
                              children: _specialities.map((speciality2) {
                                return ChoiceChip(
                                  label: Text(speciality2.name),
                                  selected:
                                      selectedSpecialityId == speciality2.id,
                                  onSelected: (bool selected) {
                                    context
                                        .read<GetAllCoursesinDashboardCubit>()
                                        .selectSpeciality(
                                          speciality2.id,
                                        );
                                    saveThing.SpecialityId_course =
                                        selected ? speciality2.id : null;
                                    if (saveThing.SpecialityId_course != null) {
                                      context
                                          .read<GetAllCoursesinDashboardCubit>()
                                        ..getAllCoursesInDashboard();
                                    }
                                    // setState(() {
                                    //   _selectedSpecialityId = selected ? speciality2.id : null;
                                    //   saveThing.SpecialityId_course = speciality2.id;
                                    // });

                                    // if (_selectedSpecialityId != null) {
                                    // // استدعاء API لجلب الدورات بعد اختيار التخصص
                                    // BlocProvider.of<GetAllCoursesinDashboardCubit>(context)..getAllCoursesInDashboard();
                                    // }

                                    print(
                                        'Selected Speciality ID: ${speciality2.id}');
                                    // saveThing.SpecialityId_course = speciality2.id;
                                    print(saveThing.SpecialityId_course);
                                  },
                                  selectedColor: Color(0x4D0EBE7E),
                                  backgroundColor: Colors.grey[200],
                                );
                              }).toList(),
                            );
                          }),
                          SizedBox(height: 30),
                          BlocConsumer<GetAllCoursesinDashboardCubit,
                              GetAllCoursesinDashboardState>(
                            listener: (context,state){},
                            builder: (context, state) {
                              if (state is GetAllCoursesinDashboardLodingState) {
                                return Center(
                                  child: CircularProgressIndicator(
                                    color: Color(0xFF60E1CB),
                                  ),
                                );
                              } else if (state is GetAllCoursesinDashboardSuccessState) {
                            //    var model = context.read<GetAllCoursesinDashboardCubit>().getAllCoursesinDashboardModel;
                                if (state.allCourses.isEmpty) {
                                  return Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Center(
                                        child: Text(
                                          'There are no courses yet',
                                          style: GoogleFonts.getFont(
                                            'Rubik',
                                            fontWeight: FontWeight.w500,
                                            fontSize: 15,
                                            letterSpacing: -0.3,
                                            color: Colors.grey,
                                          ),
                                        ),
                                      ),
                                    ],
                                  );
                                }
                                return
                                    state.allCourses .isNotEmpty
                                    ? ConditionalBuilder(
                                  condition: state is! GetAllCoursesinDashboardLodingState,
                                  builder: (context) =>Expanded(
                                    child: GridView.builder(
                                      gridDelegate:
                                      SliverGridDelegateWithFixedCrossAxisCount(
                                        crossAxisCount: 4,
                                        childAspectRatio:
                                        (fem / 6) / (fem / 4.8),
                                        crossAxisSpacing: 16,
                                        mainAxisSpacing: 16,
                                      ),
                                      itemCount: state.allCourses.length,
                                      itemBuilder: (context, index) {
                                        final allCourses = state.allCourses[index];
                                        return Container(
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
                                          child: SizedBox(
                                            width: fem / 6,
                                            height: fem / 4,
                                            child: Padding(
                                              padding: EdgeInsets.all(16.0),
                                              child: Column(
                                                mainAxisAlignment: MainAxisAlignment.start,
                                                crossAxisAlignment: CrossAxisAlignment.center,
                                                children: [
                                                  Container(
                                                    height: fem / 8,
                                                    width: fem / 5,
                                                    margin: EdgeInsets.only(bottom: 26.2),
                                                    decoration: BoxDecoration(
                                                      borderRadius: BorderRadius.circular(12),
                                                      image: DecorationImage(
                                                        fit: BoxFit.cover,
                                                        image: NetworkImage(allCourses.coverPhoto ?? ''),
                                                      ),
                                                    ),
                                                    child: Stack(
                                                      children: [
                                                        Positioned(
                                                          left: -12.8,
                                                          top: 0,
                                                          child: Container(
                                                            decoration: BoxDecoration(
                                                              color: Color(0xFF60E1CB),
                                                              borderRadius: BorderRadius.circular(1000),
                                                            ),
                                                            width: 65.9,
                                                            height: 27,
                                                          ),
                                                        ),
                                                        Positioned(
                                                          left: 2,
                                                          top: 0,
                                                          child: Container(
                                                            height: 198.2,
                                                            child: Text(
                                                              '${allCourses.price ?? ''} \$',
                                                              style: GoogleFonts.getFont(
                                                                'Roboto Condensed',
                                                                fontWeight: FontWeight.w500,
                                                                fontSize: 14,
                                                                height: 1.9,
                                                                color: Color(0xFFFFFFFF),
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  Text(
                                                    allCourses.courseName ?? '',
                                                    style: GoogleFonts.getFont(
                                                      'Roboto Condensed',
                                                      fontWeight: FontWeight.w700,
                                                      fontSize: 14,
                                                      height: 1.4,
                                                      letterSpacing: -0.5,
                                                      color: Color(0xFF292525),
                                                    ),
                                                  ),
                                                  SizedBox(height: 6.4),
                                                  Opacity(
                                                    opacity: 0.4,
                                                    child: Text(
                                                      allCourses.description ?? '',
                                                      textAlign: TextAlign.center,
                                                      style: GoogleFonts.getFont(
                                                        'DM Sans',
                                                        fontWeight: FontWeight.w500,
                                                        fontSize: 12,
                                                        color: Color(0xFF000000),
                                                      ),
                                                    ),
                                                  ),
                                                  SizedBox(height: 20),
                                                  Container(
                                                    decoration: BoxDecoration(
                                                      color: Color(0xFF60E1CB),
                                                      borderRadius: BorderRadius.circular(1000),
                                                    ),
                                                    child: TextButton(
                                                      onPressed: () {
                                                        saveThing.coursId=allCourses.id ;
                                                        print(saveThing.coursId);
                                                        Navigator.push(
                                                          context,
                                                          MaterialPageRoute(
                                                              builder: (context) => get_course_by_id_SuperAdmin()),
                                                        );

                                                      },
                                                      child: Text(
                                                        'See More',
                                                        style: GoogleFonts.getFont(
                                                          'DM Sans',
                                                          fontWeight: FontWeight.w700,
                                                          fontSize: 12,
                                                          color: Color(0xFFFFFFFF),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                  fallback: (BuildContext context) => Center(child: CircularProgressIndicator(color: Color(0xFF60E1CB))),

                                )
                                    : Center(
                                        child: Text(
                                          'No Data Available',
                                          style: GoogleFonts.getFont(
                                            'Roboto Condensed',
                                            fontSize: 20,
                                            height: 1.1,
                                            letterSpacing: -0.9,
                                            color: Color(0xFF292525),
                                          ),
                                        ),
                                      );
                              } else if (state
                                  is GetAllCoursesinDashboardErrorState) {
                                return Center(
                                  child: Text(
                                    'Error: ${state.error}',
                                    style: TextStyle(color: Colors.red),
                                  ),
                                );
                              } else {
                                return Center(
                                  child: Text(
                                    'Please choose a speciality',
                                    style: GoogleFonts.getFont(
                                      'Roboto Condensed',
                                      fontSize: 20,
                                      height: 1.1,
                                      letterSpacing: -0.9,
                                      color: Color(0xFF292525),
                                    ),
                                  ),
                                );
                              }
                            },
                          ),

                          //     Expanded(
                          //   child: Container(
                          //     width: fem,
                          //     height: fem,
                          //     child: Padding(
                          //         padding: const EdgeInsets
                          //             .fromLTRB(
                          //             0, 0, 0, 530),
                          //         child: GridView.builder(
                          //             gridDelegate:
                          //             SliverGridDelegateWithFixedCrossAxisCount(
                          //               crossAxisCount: 4,
                          //               // عدد الأعمدة
                          //               childAspectRatio:
                          //               (fem / 6) /
                          //                   (fem / 4.8),
                          //               // نسبة العرض إلى الارتفاع
                          //               crossAxisSpacing:
                          //               16,
                          //               // المسافة الأفقية بين العناصر
                          //               mainAxisSpacing:
                          //               16, // المسافة العمودية بين العناصر
                          //             ),
                          //             itemCount: Model
                          //                 .data?.length,
                          //             itemBuilder:
                          //                 (context, index) {
                          //               return Container(
                          //                 decoration:
                          //                 BoxDecoration(
                          //                   borderRadius:
                          //                   BorderRadius
                          //                       .circular(
                          //                       12),
                          //                   color: Color(
                          //                       0xFFFDFDFF),
                          //                   boxShadow: [
                          //                     BoxShadow(
                          //                       color: Color(
                          //                           0x1F07003B),
                          //                       offset:
                          //                       Offset(
                          //                           0,
                          //                           24),
                          //                       blurRadius:
                          //                       28,
                          //                     ),
                          //                   ],
                          //                 ),
                          //                 child: SizedBox(
                          //                   width: fem / 6,
                          //                   height: fem / 4,
                          //                   child:
                          //                   Container(
                          //                     padding: EdgeInsets
                          //                         .fromLTRB(
                          //                         0,
                          //                         0,
                          //                         0,
                          //                         20),
                          //                     child: Column(
                          //                       mainAxisAlignment:
                          //                       MainAxisAlignment
                          //                           .start,
                          //                       crossAxisAlignment:
                          //                       CrossAxisAlignment
                          //                           .center,
                          //                       children: [
                          //                         Container(
                          //                           // height: fem / 8,
                          //                           // width: fem / 6,
                          //                           margin: EdgeInsets.fromLTRB(
                          //                               0,
                          //                               0,
                          //                               0,
                          //                               26.2),
                          //                           child:
                          //                           Container(
                          //                             height:
                          //                             fem / 8,
                          //                             width:
                          //                             fem / 5,
                          //                             decoration:
                          //                             BoxDecoration(
                          //                               borderRadius:
                          //                               BorderRadius.circular(12),
                          //                               image:
                          //                               DecorationImage(
                          //                                 fit: BoxFit.cover,
                          //                                 image: NetworkImage(
                          //                                   '${Model.data![index].coverPhoto}',
                          //                                 ),
                          //                               ),
                          //                             ),
                          //                             child:
                          //                             Stack(
                          //                               children: [
                          //                                 // Column(
                          //                                 //   children: [
                          //                                 //     Expanded(
                          //                                 //       child: CachedNetworkImage(
                          //                                 //         imageUrl: '${Model.data![index].coverPhoto}',
                          //                                 //         scale: 0.2,
                          //                                 //         fit: BoxFit.cover,
                          //                                 //       ),
                          //                                 //     ),
                          //                                 //     // Other children here
                          //                                 //   ],
                          //                                 // ),
                          //
                          //                                 Positioned(
                          //                                   left: -12.8,
                          //                                   top: 0,
                          //                                   child: Container(
                          //                                     decoration: BoxDecoration(
                          //                                       color: Color(0xFF60E1CB),
                          //                                       borderRadius: BorderRadius.circular(1000),
                          //                                     ),
                          //                                     child: Container(
                          //                                       width: 65.9,
                          //                                       height: 27,
                          //                                     ),
                          //                                   ),
                          //                                 ),
                          //                                 Positioned(
                          //                                   left: 2,
                          //                                   top: 0,
                          //                                   child: Container(
                          //                                     height: 198.2,
                          //                                     // padding: EdgeInsets.fromLTRB(
                          //                                     //     -12.8, 0, 0, 0),
                          //                                     child: Text(
                          //                                       '${Model.data![index].price} \$',
                          //                                       style: GoogleFonts.getFont(
                          //                                         'Roboto Condensed',
                          //                                         fontWeight: FontWeight.w500,
                          //                                         fontSize: 14,
                          //                                         height: 1.9,
                          //                                         color: Color(0xFFFFFFFF),
                          //                                       ),
                          //                                     ),
                          //                                   ),
                          //                                 ),
                          //                               ],
                          //                             ),
                          //                           ),
                          //                         ),
                          //                         Container(
                          //                           margin: EdgeInsets.fromLTRB(
                          //                               0,
                          //                               0,
                          //                               0,
                          //                               0),
                          //                           child:
                          //                           Column(
                          //                             mainAxisAlignment:
                          //                             MainAxisAlignment.start,
                          //                             crossAxisAlignment:
                          //                             CrossAxisAlignment.center,
                          //                             children: [
                          //                               Container(
                          //                                 margin: EdgeInsets.fromLTRB(16.4, 0, 16.4, 6.4),
                          //                                 child: Text(
                          //                                   '${Model.data![index].courseName}',
                          //                                   style: GoogleFonts.getFont(
                          //                                     'Roboto Condensed',
                          //                                     fontWeight: FontWeight.w700,
                          //                                     fontSize: 14,
                          //                                     height: 1.4,
                          //                                     letterSpacing: -0.5,
                          //                                     color: Color(0xFF292525),
                          //                                   ),
                          //                                 ),
                          //                               ),
                          //                               Container(
                          //                                 margin: EdgeInsets.fromLTRB(0, 0, 0, 20),
                          //                                 child: Opacity(
                          //                                   opacity: 0.4,
                          //                                   child: Text(
                          //                                     '${Model.data![index].description}',
                          //                                     textAlign: TextAlign.center,
                          //                                     style: GoogleFonts.getFont(
                          //                                       'DM Sans',
                          //                                       fontWeight: FontWeight.w500,
                          //                                       fontSize: 12,
                          //                                       color: Color(0xFF000000),
                          //                                     ),
                          //                                   ),
                          //                                 ),
                          //                               ),
                          //                               Container(
                          //                                 margin: EdgeInsets.fromLTRB(0, 0, 0, 0),
                          //                                 child: Container(
                          //                                   decoration: BoxDecoration(
                          //                                     color: Color(0xFF60E1CB),
                          //                                     borderRadius: BorderRadius.circular(1000),
                          //                                   ),
                          //                                   child: Container(
                          //                                     width: 135.4,
                          //                                     padding: EdgeInsets.fromLTRB(2.6, 3, 0, 2),
                          //                                     child: Center(
                          //                                       child: TextButton(
                          //                                         onPressed: () {
                          //                                           Navigator.push(
                          //                                             context,
                          //                                             MaterialPageRoute(builder: (context) => get_course_by_id()),
                          //                                           );
                          //                                         },
                          //                                         child: Text(
                          //                                           'Read More',
                          //                                           style: GoogleFonts.getFont(
                          //                                             'DM Sans',
                          //                                             fontWeight: FontWeight.w700,
                          //                                             fontSize: 12,
                          //                                             color: Color(0xFFFFFFFF),
                          //                                           ),
                          //                                         ),
                          //                                       ),
                          //                                     ),
                          //                                   ),
                          //                                 ),
                          //                               ),
                          //                             ],
                          //                           ),
                          //                         ),
                          //                       ],
                          //                     ),
                          //                   ),
                          //                 ),
                          //               );
                          //             })
                          //
                          //       ////////////////////////////////
                          //
                          //     ),
                          //   ),
                          // )
                          //     Container(
                          //   width: fem,
                          //   height: fem,
                          //   child: Padding(
                          //     padding:
                          //     const EdgeInsets.fromLTRB(0, 0, 0, 530),
                          //     child: Center(
                          //       child: Text(
                          //         'Please choice Domine',
                          //         style: GoogleFonts.getFont(
                          //           'Roboto Condensed',
                          //           fontSize: 20,
                          //           height: 1.1,
                          //           letterSpacing: -0.9,
                          //           color: Color(0xFF292525),
                          //         ),
                          //       ),
                          //     ),
                          //
                          //     ////////////////////////////////
                          //   ),
                          // ),
                        ],
                      ),
                    ),
                  )),
            ],
          ),
        ),
      ),
    );
  }

}
