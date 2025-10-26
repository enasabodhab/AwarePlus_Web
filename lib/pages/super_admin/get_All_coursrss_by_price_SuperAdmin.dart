import 'package:flutter/material.dart';
import 'package:flutter_app/componennt/Save_thing.dart';
import 'package:flutter_app/pages/get_all_courses_by_Speciality.dart';
import 'package:flutter_app/pages/super_admin/get_all_courses_by_Speciality_SuperAdmin.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_app/componennt/Save_thing.dart';

class GetAllCoursrssByPrice_SuprtAdmin extends StatelessWidget {
  const GetAllCoursrssByPrice_SuprtAdmin({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double fem = MediaQuery.of(context).size.width;
    return  Material(
      child: Container(
        child: Stack(
          children: [
            Positioned(
              bottom: -50,
              left: 760,
              child: Container(
                decoration: BoxDecoration(
                  image: DecorationImage(
                    // fit: BoxFit.cover,
                    image: NetworkImage(
                      'assets/images/online-platform-banner-template_277904-8368.jpg',
                    ),
                  ),
                ),
                child: Container(
                  width: 600 ,
                  height: 680,
                ),
              ),
            ),
            Container(
              //  margin: EdgeInsets.fromLTRB(0.1, 2, 0, 344.4),
              child: Container(
                width: fem,
                height: fem / 5,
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

            // Positioned(
            //   bottom: -50,
            //   left: 790,
            //   child: Container(
            //     decoration: BoxDecoration(
            //       image: DecorationImage(
            //         // fit: BoxFit.cover,
            //         image: NetworkImage(
            //           'assets/images/an-illustration-depicts-a-mfree-vector.jpg',
            //         ),
            //       ),
            //     ),
            //     child: Container(
            //       width: 500 ,
            //       height: 600,
            //     ),
            //   ),
            // ),
            Positioned(
                top: 200,
               right: 660,
                left: 60,
                child: Row(
                  children: [
                    Spacer(),
                    InkWell(
                      onTap: (){
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => get_all_courses_by_Speciality_SuperAdmin()),


                        );
                         saveThing.price_course= 'Paid';
                        print(saveThing.price_course);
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
                        width: fem/5,
                        child: Container(
                          padding: EdgeInsets.fromLTRB(0, 36.7, 0, 26.4),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Container(
                                margin: EdgeInsets.fromLTRB(0, 0, 0.7, 34.5),
                                child: Opacity(
                                  opacity: 0.1,
                                  child: Container(
                                    decoration: BoxDecoration(
                                      image: DecorationImage(
                                        image: AssetImage('assets/images/tax.png'),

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
                                    'Paid',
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
                                      '   ',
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
                                        'Paid Courses',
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



































                    //////////////////////////////////////////////
                    Spacer(),
                    InkWell(
                      onTap: (){
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => get_all_courses_by_Speciality_SuperAdmin()),
                        );
                        saveThing.price_course= 'Free';
                        print(saveThing.price_course);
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
                        width: fem/5,
                        child: Container(
                          padding: EdgeInsets.fromLTRB(0, 36.7, 0, 26.4),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Container(
                                margin: EdgeInsets.fromLTRB(0, 0, 0.7, 34.5),
                                child: Opacity(
                                  opacity: 0.1,
                                  child: Container(
                                    decoration: BoxDecoration(
                                      image: DecorationImage(
                                        image: AssetImage('assets/images/free_.png'),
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
                                    'Free',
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
                                      '   ',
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
                                        'Free Courses',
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
                  ],
                )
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
    );
  }
}
