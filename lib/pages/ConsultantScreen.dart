import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:flutter_app/componennt/Save_thing.dart';
import 'package:flutter_app/componennt/Speciality.dart';
import 'package:flutter_app/pages/get_Consultant_by_id.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

import '../bloc/GetAllConsultants/StateGetAllConsultants.dart';
import '../bloc/GetAllConsultants/cubitGetAllConsultants.dart';
import '../model/GetAllConsultantsModel.dart';
class ConsultantScreen extends StatelessWidget {

  final List<Speciality2> _specialities = [
    Speciality2(id: 0, name: "all"),
    Speciality2(id: 1, name: "Family"),
    Speciality2(id: 2, name: "Trauma therapy"),
    Speciality2(id: 3, name: "relations"),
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
  @override
  Widget build(BuildContext context) {
    double fem = MediaQuery.of(context).size.width;
    return  BlocProvider(
      create: (context) => GetAllConsultantsDashboardCubit()..getAllConsultants(),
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
                          opacity: 0.5,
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
                              'All Consultants',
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
                          '',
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
                top: 90,
                right: 50,
                left: 50,
                child: Container(
                width: fem,
                height: fem,
                child: Container(
                  width: fem,
                  height: fem,
                  child: Column(
                    children: [
                      BlocConsumer<GetAllConsultantsDashboardCubit, GetAllConsultantsState>(
                          listener: (context,state){},
                          builder: (context, state) {
                            int? selectedSpecialityId = context
                                .read<GetAllConsultantsDashboardCubit>()
                                .selectedSpecialityId;
                            return Wrap(
                              spacing: 8.0,
                              children: _specialities.map((speciality2) {
                                return ChoiceChip(
                                  label: Text(speciality2.name),
                                  selected:
                                  selectedSpecialityId == speciality2.id,
                                  onSelected: (bool selected) {
                                    context
                                        .read<GetAllConsultantsDashboardCubit>()
                                        .selectSpeciality(
                                      speciality2.id,
                                    );
                                    saveThing.SpecialityId_course =
                                    selected ? speciality2.id : null;
                                    context
                                        .read<GetAllConsultantsDashboardCubit>()
                                        .getAllConsultants();

                                    print(
                                        'Selected Speciality ID: ${speciality2.id}');
                                    print(saveThing.SpecialityId_course);
                                  },
                                  selectedColor: Color(0x4D0EBE7E),
                                  backgroundColor: Colors.grey[200],
                                );
                              }).toList(),
                            );
                          }),
                      SizedBox(height: 30),
                      BlocConsumer<GetAllConsultantsDashboardCubit,GetAllConsultantsState>(
                        listener: (context,state){
                          if (state is GetAllConsultantsLoadingState) {
                             Center(
                              child: CircularProgressIndicator(
                                color: Color(0xFF60E1CB),
                              ),
                            );
                          }
                        },
                        builder: (context, state) {
                          GetAllConsultantsModel model =GetAllConsultantsDashboardCubit.get(context).getAllConsultantsModel;

                          if (state is GetAllConsultantsLoadingState) {
                            return Center(
                              child: CircularProgressIndicator(
                                color: Color(0xFF60E1CB),
                              ),
                            );
                          }
                          else if (state is GetAllConsultantsSuccessState) {
                            if (model.consultants!.isEmpty) {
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
                            return model.consultants!.isNotEmpty
                                ? ConditionalBuilder(
                              condition: state is! GetAllConsultantsLoadingState,
                              builder: (context) => InkWell(
                                                              child: Container(
                                  width: fem,
                                  height: fem,
                                  decoration: BoxDecoration(
                                    color: Color(0xFFE9FBF8),
                                    borderRadius: BorderRadius.circular(40),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.fromLTRB(40, 50, 40, 20), // Adjust bottom padding
                                    child: Flexible(
                                      child: CustomScrollView(
                                        slivers: [
                                          SliverGrid(
                                            delegate: SliverChildBuilderDelegate(
                                                  (context, index) {
                                                final consultant = model.consultants![index];
                                                return Container(
                                                  decoration: BoxDecoration(
                                                    borderRadius: BorderRadius.circular(12),
                                                    color: Color(0xFFFDFDFF),
                                                    boxShadow: [
                                                      BoxShadow(
                                                        color: Color(0x0F07003B),
                                                        offset: Offset(0, 10),
                                                        blurRadius: 10,
                                                      ),
                                                    ],
                                                  ),
                                                  child: Column(
                                                    mainAxisAlignment: MainAxisAlignment.start,
                                                    crossAxisAlignment: CrossAxisAlignment.center,
                                                    children: [
                                                      Container(
                                                        decoration: BoxDecoration(
                                                          color: Color(0xFF60E1CB),
                                                          borderRadius: BorderRadius.only(
                                                            topLeft: Radius.circular(12),
                                                            topRight: Radius.circular(12),
                                                          ),
                                                        ),
                                                        child: Container(
                                                          width: double.infinity,
                                                          height: 10,
                                                        ),
                                                      ),
                                                      Padding(
                                                        padding: const EdgeInsets.all(20.0),
                                                        child: CircleAvatar(
                                                          radius: 50,
                                                          backgroundImage: consultant.image == saveThing.baseUrl
                                                              ? AssetImage("assets/images/16641807.png",) as ImageProvider
                                                              : NetworkImage("${consultant.image}"),
                                                        ),
                                                      ),
                                                      SizedBox(height: 10),
                                                      // Padding(
                                                      //   padding: const EdgeInsets.all(8.0),
                                                      //   child: Row(
                                                      //     children: [
                                                      //       Text(
                                                      //         "${consultant.yearsOfExperience} years of Experience",
                                                      //         style: TextStyle(
                                                      //           fontWeight: FontWeight.bold,
                                                      //           fontSize: 12,
                                                      //         ),
                                                      //       ),
                                                      //       Spacer(),
                                                      //       Text(
                                                      //         "${consultant.numberOfFollowers} Followers",
                                                      //         style: TextStyle(
                                                      //           fontWeight: FontWeight.bold,
                                                      //           fontSize: 12,
                                                      //         ),
                                                      //       ),
                                                      //     ],
                                                      //   ),
                                                      // ),
                                                      SizedBox(height: 10),
                                                      Text(
                                                        "${consultant.fullName}",
                                                        style: TextStyle(
                                                          fontWeight: FontWeight.bold,
                                                          fontSize: 18,
                                                        ),
                                                      ),
                                                      SizedBox(height: 5),
                                                     consultant.paidFees==0? Text(
                                                    "  غير مشترك  ",
                                                    style: TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 18,
                                                    ),
                                                    ) :    Text(
                                                    "  مشترك ",
                                                    style: TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 18,
                                                    ),
                                                    ),
                                                     // : Text(
                                                     //    " ${consultant.paidFees}",
                                                     //    style: TextStyle(
                                                     //      fontWeight: FontWeight.bold,
                                                     //      fontSize: 18,
                                                     //    ),
                                                     //  ),

                                                      SizedBox(height: 5),
                                                      Text(
                                                        "${consultant.aboutYou}",
                                                        textAlign: TextAlign.center,
                                                        style: TextStyle(
                                                          color: Colors.grey,
                                                          fontSize: 12,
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
                                                            saveThing.GetConsultantID = model.consultants![index].id;
                                                            Navigator.push(
                                                              context,
                                                              MaterialPageRoute(
                                                                builder: (context) => get_consultant_by_id(),
                                                              ),
                                                            );
                                                          },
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
                                                    ],
                                                  ),
                                                );
                                              },
                                              childCount: model.consultants!.length,
                                            ),
                                            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                              crossAxisCount: 4,
                                              childAspectRatio: (fem / 4.9) / (fem / 4.5),
                                              crossAxisSpacing: 16,
                                              mainAxisSpacing: 16,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  )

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
                          is GetAllConsultantsErrorState) {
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
                    ],
                  ),
                ),
              ),
              )

            ],
          ),
        ),
      ),
    );
  }
}
