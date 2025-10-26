import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:flutter_app/bloc/get_admin_by_Id/cubit_get_admin_by_Id.dart';
import 'package:flutter_app/bloc/get_all_admin/cubit_get_all_admin.dart';
import 'package:flutter_app/bloc/get_all_admin/state_get_all_admin.dart';
import 'package:flutter_app/componennt/Save_thing.dart';
import 'package:flutter_app/model/get_all_admin_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'get_admin_by_id_SuperAdmin.dart';

class Admins extends StatelessWidget {
  const Admins({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double fem = MediaQuery.of(context).size.width;
  //  GetAllAdminModel AdminModel =getAllAdminCubit.get(context).getAllAdminModel;

    return BlocProvider(
      create:  (BuildContext context )=>getAllAdminCubit()..getAllAdminData(),
      child: BlocConsumer<getAllAdminCubit,get_all_admin_State>(
      listener: (context,state){},
        builder: (context,state){
          GetAllAdminModel AdminModel =getAllAdminCubit.get(context).getAllAdminModel;
          return ConditionalBuilder(
            condition: state is! getAllAdminLodingState,
            builder:(context)=>Container(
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
                        // Positioned(
                        //   // bottom: 16,
                        //   top: 6,
                        //   right: 1330,
                        //   child: SizedBox(
                        //       child: InkWell(child: Icon(Icons.arrow_back_ios,color: Colors.black87,),onTap: (){
                        //         Navigator.of(context).pop();
                        //       },)
                        //   ),
                        // ),
                        Positioned(
                          top:25,
                          left: 60,
                          right: 60,
                          child: Center(
                            child: Container(
                              //  margin: EdgeInsets.fromLTRB(0, 0, 0, 25),
                              child: Center(
                                child: Text(
                                  'All Admin',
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
                          top:69,
                          left: 60,
                          right: 60,
                          child: Opacity(
                            opacity: 0.6,
                            child: Text(
                              'Each admin is able to access different powers',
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
                        // Positioned(
                        //   // bottom: 16,
                        //   top: 6,
                        //   right: 1280,
                        //
                        //   child: SizedBox(
                        //       child: InkWell(child: Icon(Icons.arrow_back_ios,color: Colors.black87,),onTap: (){Navigator.of(context).pop();
                        //       },)
                        //   ),
                        // ),



                        /////////////////////
                      ]),
                    ),
                  ),
                  //****
                  Positioned(
                    top: 130,
                    right: 90,
                    left: 90,
                    child:Container(
                      width: fem,
                      height: fem,
                      child: SingleChildScrollView(
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(0, 0, 0, 200),
                          child: Column(
                            children: [
                              GridView.builder(
                                shrinkWrap: true,
                                physics: NeverScrollableScrollPhysics(), // تعطيل التمرير داخل GridView
                                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 4, // عدد الأعمدة
                                  childAspectRatio: (fem / 6) / (fem / 5), // نسبة العرض إلى الارتفاع
                                  crossAxisSpacing: 16, // المسافة الأفقية بين العناصر
                                  mainAxisSpacing: 16, // المسافة العمودية بين العناصر
                                ),
                                itemCount: getAllAdminCubit.get(context).getAllAdminModel.data?.length ?? 0,
                                itemBuilder: (context, index) {
                                  return InkWell(
                                    onTap: () {
                                      saveThing.AdminId=AdminModel.data?[index].id;
                                      print(saveThing.AdminId);
                                      print(getAllAdminCubit.get(context).getAllAdminModel.data?.length);
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(builder: (context) => GetAdmin_By_Id_SuperAdmin()),
                                      );
                                    },
                                    child: Container(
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
                                        height: fem / 5,
                                        child: Container(
                                          padding: EdgeInsets.fromLTRB(0, 36.7, 0, 26.4),
                                          child: Column(
                                            mainAxisAlignment: MainAxisAlignment.start,
                                            crossAxisAlignment: CrossAxisAlignment.center,
                                            children: [
                                              Container(
                                                margin: EdgeInsets.fromLTRB(0, 0, 0.7, 36.5),
                                                child: Opacity(
                                                  opacity: 0.1,
                                                  child: Container(
                                                    decoration: BoxDecoration(
                                                      image: DecorationImage(
                                                        image: AssetImage('assets/images/setting.png'),
                                                      ),
                                                      color: Color(0xFF60E1CB),
                                                      borderRadius: BorderRadius.circular(1300),
                                                    ),
                                                    child: Container(
                                                      width: 130.2,
                                                      height: 130.2,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              Column(
                                                mainAxisAlignment: MainAxisAlignment.start,
                                                crossAxisAlignment: CrossAxisAlignment.center,
                                                children: [
                                                  Text(
                                                    '${AdminModel.data?[index].fullName} ',
                                                    style: GoogleFonts.getFont(
                                                      'Roboto Condensed',
                                                      fontWeight: FontWeight.w700,
                                                      fontSize: 22,
                                                      height: 1.2,
                                                      color: Color(0xFF292525),
                                                    ),
                                                  ),
                                                  Container(
                                                    margin: EdgeInsets.fromLTRB(2.6, 0, 2.6, 14.2),
                                                    child: Text(
                                                      'Admin',
                                                      style: GoogleFonts.getFont(
                                                        'DM Sans',
                                                        fontWeight: FontWeight.w500,
                                                        fontSize: 16,
                                                        color: Color(0xFF60E1CB),
                                                      ),
                                                    ),
                                                  ),
                                                  Container(
                                                    decoration: BoxDecoration(
                                                      color: Color(0xFF60E1CB),
                                                      borderRadius: BorderRadius.circular(1000),
                                                    ),
                                                    child: Container(
                                                      padding: EdgeInsets.fromLTRB(17.9, 4, 17.9, 4),
                                                      child: Text(
                                                        '${AdminModel.data?[index].email} ',
                                                        style: GoogleFonts.getFont(
                                                          'DM Sans',
                                                          fontWeight: FontWeight.w700,
                                                          fontSize: 15,
                                                          color: Color(0xFFFFFFFF),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                  ),

                ],
              ),
            ) ,
            fallback: (BuildContext context)=> Center(child: CircularProgressIndicator(color: Color(0xFF60E1CB),),),

          );
        },

      ),
    );


  }


}