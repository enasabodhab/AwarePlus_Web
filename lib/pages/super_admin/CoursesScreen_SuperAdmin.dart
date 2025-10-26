import 'package:flutter/material.dart';
import 'package:flutter_app/componennt/Save_thing.dart';
import 'package:flutter_app/pages/get_All_coursrss_by_price.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

import 'get_All_coursrss_by_price_SuperAdmin.dart';

class CoursesScreen_SuperAdmin extends StatefulWidget {
  const CoursesScreen_SuperAdmin({Key? key}) : super(key: key);

  @override
  State<CoursesScreen_SuperAdmin> createState() => _CoursesScreen_SuperAdminState();
}

class _CoursesScreen_SuperAdminState extends State<CoursesScreen_SuperAdmin> {
  String _selectedChoice = 'Choice 1';
  bool showFilters = false;

  // بيانات الفلترة
  Map<String, List<String>> filters = {
    'Specializations': [
      'Specialization 1',
      'Specialization 2',
      'Specialization 3',
      'Specialization 4',
      'Specialization 5',
      'Specialization 6',
      'Specialization 7',
      'Specialization 8',
      'Specialization 9',
      'Specialization 10'
    ],

  };

  // الحالة المختارة
  String? selectedSpecialization;
  String? selectedPrice;

  void toggleFilters() {
    setState(() {
      showFilters = !showFilters;
    });
  }

  void applyFilters() {
    // تنفيذ الفلاتر هنا، يمكنك الوصول إلى selectedSpecialization و selectedPrice
    print('Specialization: $selectedSpecialization');
    print('Price: $selectedPrice');
  }

  @override
  Widget build(BuildContext context) {
    double fem = MediaQuery.of(context).size.width;
    // final Map<String, Widget> _choiceContainers = {
    //   'Choice 1': Container(
    //     width: fem,
    //     height: fem,
    //     child:Padding(
    //         padding: const EdgeInsets.fromLTRB(0, 0, 0, 920),
    //         child: GridView.builder(
    //             gridDelegate:
    //                 SliverGridDelegateWithFixedCrossAxisCount(
    //               crossAxisCount: 4, // عدد الأعمدة
    //               childAspectRatio: (fem / 6) /
    //                   (fem / 5), // نسبة العرض إلى الارتفاع
    //               crossAxisSpacing:
    //                   16, // المسافة الأفقية بين العناصر
    //               mainAxisSpacing:
    //                   16, // المسافة العمودية بين العناصر
    //             ),
    //             itemCount: 10,
    //             itemBuilder: (context, index) {
    //               return Container(
    //                 decoration: BoxDecoration(
    //                   borderRadius: BorderRadius.circular(12),
    //                   color: Color(0xFFFDFDFF),
    //                   boxShadow: [
    //                     BoxShadow(
    //                       color: Color(0x1F07003B),
    //                       offset: Offset(0, 24),
    //                       blurRadius: 28,
    //                     ),
    //                   ],
    //                 ),
    //                 child: SizedBox(
    //                   width: fem / 6,
    //                   height: fem / 5,
    //                   child: Container(
    //                    // padding: EdgeInsets.fromLTRB(0, 0, 0, 10),
    //                     child: Column(
    //                       mainAxisAlignment:
    //                           MainAxisAlignment.start,
    //                       crossAxisAlignment:
    //                           CrossAxisAlignment.center,
    //                       children: [
    //                         Container(
    //                           // height: fem / 8,
    //                           // width: fem / 6,
    //                           margin: EdgeInsets.fromLTRB(
    //                               0, 0, 0, 26.2),
    //                           child: Container(
    //                             height: fem / 8,
    //                             width: fem / 5,
    //                             decoration: BoxDecoration(
    //                               borderRadius:
    //                                   BorderRadius.circular(12),
    //                               image: DecorationImage(
    //                                 fit: BoxFit.cover,
    //                                 image: NetworkImage(
    //                                   'assets/images/mask_5.png',
    //                                 ),
    //                               ),
    //                             ),
    //                             child: Stack(
    //                               children: [
    //                                 Positioned(
    //                                   left: -12.8,
    //                                   top: 0,
    //                                   child: Container(
    //                                     decoration: BoxDecoration(
    //                                       color: Color(0xFF60E1CB),
    //                                       borderRadius:
    //                                           BorderRadius.circular(
    //                                               1000),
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
    //                                       '20 \$',
    //                                       style:
    //                                           GoogleFonts.getFont(
    //                                         'Roboto Condensed',
    //                                         fontWeight:
    //                                             FontWeight.w500,
    //                                         fontSize: 14,
    //                                         height: 1.9,
    //                                         color:
    //                                             Color(0xFFFFFFFF),
    //                                       ),
    //                                     ),
    //                                   ),
    //                                 ),
    //                               ],
    //                             ),
    //                           ),
    //                         ),
    //                         Container(
    //                           margin:
    //                               EdgeInsets.fromLTRB(0, 0, 0, 0),
    //                           child: Column(
    //                             mainAxisAlignment:
    //                                 MainAxisAlignment.start,
    //                             crossAxisAlignment:
    //                                 CrossAxisAlignment.center,
    //                             children: [
    //                               Container(
    //                                 margin: EdgeInsets.fromLTRB(
    //                                     16.4, 0, 16.4, 6.4),
    //                                 child: Text(
    //                                   'Do millennials care about saving?',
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
    //                                 margin: EdgeInsets.fromLTRB(
    //                                     0, 0, 0, 18),
    //                                 child: Opacity(
    //                                   opacity: 0.4,
    //                                   child: Text(
    //                                     'Curabitur tincidunt sed neque id pretium. Aenean volutpat tristique tincidunt. Pellentesque ac urna.',
    //                                     textAlign: TextAlign.center,
    //                                     style: GoogleFonts.getFont(
    //                                       'DM Sans',
    //                                       fontWeight:
    //                                           FontWeight.w500,
    //                                       fontSize: 12,
    //                                       color: Color(0xFF000000),
    //                                     ),
    //                                   ),
    //                                 ),
    //                               ),
    //                               Container(
    //                                 margin: EdgeInsets.fromLTRB(
    //                                     0, 0, 0, 0),
    //                                 child: Container(
    //                                   decoration: BoxDecoration(
    //                                     color: Color(0xFF60E1CB),
    //                                     borderRadius:
    //                                         BorderRadius.circular(
    //                                             1000),
    //                                   ),
    //                                   child: Container(
    //                                     width: 135.4,
    //                                     height: 23,
    //                                     padding:
    //                                         EdgeInsets.fromLTRB(
    //                                             2.6, 2, 0, 3),
    //                                     child: Center(
    //                                       child: TextButton(
    //
    //                                         onPressed: (){},
    //                                         child: Text(
    //                                           'Read More',
    //                                           style:
    //                                               GoogleFonts.getFont(
    //                                             'DM Sans',
    //                                             fontWeight:
    //                                                 FontWeight.w700,
    //                                             fontSize: 12,
    //                                             color:
    //                                                 Color(0xFFFFFFFF),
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
    //             }),
    //   ),),
    //   'Choice 2': Container(
    //     width: fem,
    //     height: fem,
    //     child: Padding(
    //         padding: const EdgeInsets.fromLTRB(0, 0, 0, 530),
    //         child: GridView.builder(
    //             gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
    //               crossAxisCount: 4, // عدد الأعمدة
    //               childAspectRatio:
    //               (fem / 6) / (fem / 4.8), // نسبة العرض إلى الارتفاع
    //               crossAxisSpacing: 16, // المسافة الأفقية بين العناصر
    //               mainAxisSpacing: 16, // المسافة العمودية بين العناصر
    //             ),
    //             itemCount:40,
    //             itemBuilder: (context, index) {
    //               return Container(
    //                 decoration: BoxDecoration(
    //                   borderRadius: BorderRadius.circular(12),
    //                   color: Color(0xFFFDFDFF),
    //                   boxShadow: [
    //                     BoxShadow(
    //                       color: Color(0x1F07003B),
    //                       offset: Offset(0, 24),
    //                       blurRadius: 28,
    //                     ),
    //                   ],
    //                 ),
    //                 child: SizedBox(
    //                   width: fem / 6,
    //                   height: fem / 4,
    //                   child: Container(
    //                     padding: EdgeInsets.fromLTRB(0, 0, 0, 20),
    //                     child: Column(
    //                       mainAxisAlignment: MainAxisAlignment.start,
    //                       crossAxisAlignment: CrossAxisAlignment.center,
    //                       children: [
    //                         Container(
    //                           // height: fem / 8,
    //                           // width: fem / 6,
    //                           margin:
    //                           EdgeInsets.fromLTRB(0, 0, 0, 26.2),
    //                           child: Container(
    //                             height: fem / 8,
    //                             width: fem / 5,
    //                             decoration: BoxDecoration(
    //                               borderRadius:
    //                               BorderRadius.circular(12),
    //                               image: DecorationImage(
    //                                 fit: BoxFit.cover,
    //                                 image: NetworkImage(
    //                                   'assets/images/mask_5.png',
    //                                 ),
    //                               ),
    //                             ),
    //                             child: Stack(
    //                               children: [
    //                                 Positioned(
    //                                   left: -12.8,
    //                                   top: 0,
    //                                   child: Container(
    //                                     decoration: BoxDecoration(
    //                                       color: Color(0xFF60E1CB),
    //                                       borderRadius:
    //                                       BorderRadius.circular(
    //                                           1000),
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
    //                                       '20 \$',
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
    //                           margin: EdgeInsets.fromLTRB(0, 0, 0, 0),
    //                           child: Column(
    //                             mainAxisAlignment:
    //                             MainAxisAlignment.start,
    //                             crossAxisAlignment:
    //                             CrossAxisAlignment.center,
    //                             children: [
    //                               Container(
    //                                 margin: EdgeInsets.fromLTRB(
    //                                     16.4, 0, 16.4, 6.4),
    //                                 child: Text(
    //                                   'Do millennials care about saving?',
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
    //                                 margin: EdgeInsets.fromLTRB(
    //                                     0, 0, 0, 16),
    //                                 child: Opacity(
    //                                   opacity: 0.4,
    //                                   child: Text(
    //                                     'Curabitur tincidunt sed neque id pretium. Aenean volutpat tristique tincidunt. Pellentesque ac urna.',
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
    //                                 decoration: BoxDecoration(
    //                                   color: Color(0xFF60E1CB),
    //                                   borderRadius:
    //                                   BorderRadius.circular(1000),
    //                                 ),
    //                                 child: Container(
    //                                   width: 120.4,
    //                                   padding: EdgeInsets.fromLTRB(2.6, 0, 0, 0),
    //                                   child: Center(
    //                                     child: TextButton(
    //                                       onPressed: (){},
    //                                       child: Text(
    //                                         'Read More',
    //                                         style: GoogleFonts.getFont(
    //                                           'DM Sans',
    //                                           fontWeight: FontWeight.w700,
    //                                           fontSize: 12,
    //                                           color: Color(0xFFFFFFFF),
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
    //   'Choice 3': Container(
    //     width: fem,
    //     height: fem,
    //     child: Padding(
    //         padding: const EdgeInsets.fromLTRB(0, 0, 0, 530),
    //         child: GridView.builder(
    //             gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
    //               crossAxisCount: 4, // عدد الأعمدة
    //               childAspectRatio:
    //               (fem / 6) / (fem / 4.8), // نسبة العرض إلى الارتفاع
    //               crossAxisSpacing: 16, // المسافة الأفقية بين العناصر
    //               mainAxisSpacing: 16, // المسافة العمودية بين العناصر
    //             ),
    //             itemCount:40,
    //             itemBuilder: (context, index) {
    //               return Container(
    //                 decoration: BoxDecoration(
    //                   borderRadius: BorderRadius.circular(12),
    //                   color: Color(0xFFFDFDFF),
    //                   boxShadow: [
    //                     BoxShadow(
    //                       color: Color(0x1F07003B),
    //                       offset: Offset(0, 24),
    //                       blurRadius: 28,
    //                     ),
    //                   ],
    //                 ),
    //                 child: SizedBox(
    //                   width: fem / 6,
    //                   height: fem / 4,
    //                   child: Container(
    //                     padding: EdgeInsets.fromLTRB(0, 0, 0, 20),
    //                     child: Column(
    //                       mainAxisAlignment: MainAxisAlignment.start,
    //                       crossAxisAlignment: CrossAxisAlignment.center,
    //                       children: [
    //                         Container(
    //                           // height: fem / 8,
    //                           // width: fem / 6,
    //                           margin:
    //                           EdgeInsets.fromLTRB(0, 0, 0, 26.2),
    //                           child: Container(
    //                             height: fem / 8,
    //                             width: fem / 5,
    //                             decoration: BoxDecoration(
    //                               borderRadius:
    //                               BorderRadius.circular(12),
    //                               image: DecorationImage(
    //                                 fit: BoxFit.cover,
    //                                 image: NetworkImage(
    //                                   'assets/images/mask_5.png',
    //                                 ),
    //                               ),
    //                             ),
    //                             child: Stack(
    //                               children: [
    //                                 Positioned(
    //                                   left: -12.8,
    //                                   top: 0,
    //                                   child: Container(
    //                                     decoration: BoxDecoration(
    //                                       color: Color(0xFF60E1CB),
    //                                       borderRadius:
    //                                       BorderRadius.circular(
    //                                           1000),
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
    //                                       '20 \$',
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
    //                           margin: EdgeInsets.fromLTRB(0, 0, 0, 0),
    //                           child: Column(
    //                             mainAxisAlignment:
    //                             MainAxisAlignment.start,
    //                             crossAxisAlignment:
    //                             CrossAxisAlignment.center,
    //                             children: [
    //                               Container(
    //                                 margin: EdgeInsets.fromLTRB(
    //                                     16.4, 0, 16.4, 6.4),
    //                                 child: Text(
    //                                   'Do millennials care about saving?',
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
    //                                 margin: EdgeInsets.fromLTRB(
    //                                     0, 0, 0, 16),
    //                                 child: Opacity(
    //                                   opacity: 0.4,
    //                                   child: Text(
    //                                     'Curabitur tincidunt sed neque id pretium. Aenean volutpat tristique tincidunt. Pellentesque ac urna.',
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
    //                                 decoration: BoxDecoration(
    //                                   color: Color(0xFF60E1CB),
    //                                   borderRadius:
    //                                   BorderRadius.circular(1000),
    //                                 ),
    //                                 child: Container(
    //                                   width: 120.4,
    //                                   padding: EdgeInsets.fromLTRB(2.6, 0, 0, 0),
    //                                   child: Center(
    //                                     child: TextButton(
    //                                       onPressed: (){},
    //                                       child: Text(
    //                                         'Read More',
    //                                         style: GoogleFonts.getFont(
    //                                           'DM Sans',
    //                                           fontWeight: FontWeight.w700,
    //                                           fontSize: 12,
    //                                           color: Color(0xFFFFFFFF),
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
    //   'Choice 4': Container(
    //     width: fem,
    //     height: fem,
    //     child: Padding(
    //         padding: const EdgeInsets.fromLTRB(0, 0, 0, 530),
    //         child: GridView.builder(
    //             gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
    //               crossAxisCount: 4, // عدد الأعمدة
    //               childAspectRatio:
    //               (fem / 6) / (fem / 4.8), // نسبة العرض إلى الارتفاع
    //               crossAxisSpacing: 16, // المسافة الأفقية بين العناصر
    //               mainAxisSpacing: 16, // المسافة العمودية بين العناصر
    //             ),
    //             itemCount:40,
    //             itemBuilder: (context, index) {
    //               return Container(
    //                 decoration: BoxDecoration(
    //                   borderRadius: BorderRadius.circular(12),
    //                   color: Color(0xFFFDFDFF),
    //                   boxShadow: [
    //                     BoxShadow(
    //                       color: Color(0x1F07003B),
    //                       offset: Offset(0, 24),
    //                       blurRadius: 28,
    //                     ),
    //                   ],
    //                 ),
    //                 child: SizedBox(
    //                   width: fem / 6,
    //                   height: fem / 4,
    //                   child: Container(
    //                     padding: EdgeInsets.fromLTRB(0, 0, 0, 20),
    //                     child: Column(
    //                       mainAxisAlignment: MainAxisAlignment.start,
    //                       crossAxisAlignment: CrossAxisAlignment.center,
    //                       children: [
    //                         Container(
    //                           // height: fem / 8,
    //                           // width: fem / 6,
    //                           margin:
    //                           EdgeInsets.fromLTRB(0, 0, 0, 26.2),
    //                           child: Container(
    //                             height: fem / 8,
    //                             width: fem / 5,
    //                             decoration: BoxDecoration(
    //                               borderRadius:
    //                               BorderRadius.circular(12),
    //                               image: DecorationImage(
    //                                 fit: BoxFit.cover,
    //                                 image: NetworkImage(
    //                                   'assets/images/mask_5.png',
    //                                 ),
    //                               ),
    //                             ),
    //                             child: Stack(
    //                               children: [
    //                                 Positioned(
    //                                   left: -12.8,
    //                                   top: 0,
    //                                   child: Container(
    //                                     decoration: BoxDecoration(
    //                                       color: Color(0xFF60E1CB),
    //                                       borderRadius:
    //                                       BorderRadius.circular(
    //                                           1000),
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
    //                                       '20 \$',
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
    //                           margin: EdgeInsets.fromLTRB(0, 0, 0, 0),
    //                           child: Column(
    //                             mainAxisAlignment:
    //                             MainAxisAlignment.start,
    //                             crossAxisAlignment:
    //                             CrossAxisAlignment.center,
    //                             children: [
    //                               Container(
    //                                 margin: EdgeInsets.fromLTRB(
    //                                     16.4, 0, 16.4, 6.4),
    //                                 child: Text(
    //                                   'Do millennials care about saving?',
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
    //                                 margin: EdgeInsets.fromLTRB(
    //                                     0, 0, 0, 16),
    //                                 child: Opacity(
    //                                   opacity: 0.4,
    //                                   child: Text(
    //                                     'Curabitur tincidunt sed neque id pretium. Aenean volutpat tristique tincidunt. Pellentesque ac urna.',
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
    //                                 decoration: BoxDecoration(
    //                                   color: Color(0xFF60E1CB),
    //                                   borderRadius:
    //                                   BorderRadius.circular(1000),
    //                                 ),
    //                                 child: Container(
    //                                   width: 120.4,
    //                                   padding: EdgeInsets.fromLTRB(2.6, 0, 0, 0),
    //                                   child: Center(
    //                                     child: TextButton(
    //                                       onPressed: (){},
    //                                       child: Text(
    //                                         'Read More',
    //                                         style: GoogleFonts.getFont(
    //                                           'DM Sans',
    //                                           fontWeight: FontWeight.w700,
    //                                           fontSize: 12,
    //                                           color: Color(0xFFFFFFFF),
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
    //   'Choice 5': Container(
    //     width: fem,
    //     height: fem,
    //     child: Padding(
    //         padding: const EdgeInsets.fromLTRB(0, 0, 0, 530),
    //         child: GridView.builder(
    //             gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
    //               crossAxisCount: 4, // عدد الأعمدة
    //               childAspectRatio:
    //               (fem / 6) / (fem / 4.8), // نسبة العرض إلى الارتفاع
    //               crossAxisSpacing: 16, // المسافة الأفقية بين العناصر
    //               mainAxisSpacing: 16, // المسافة العمودية بين العناصر
    //             ),
    //             itemCount:40,
    //             itemBuilder: (context, index) {
    //               return Container(
    //                 decoration: BoxDecoration(
    //                   borderRadius: BorderRadius.circular(12),
    //                   color: Color(0xFFFDFDFF),
    //                   boxShadow: [
    //                     BoxShadow(
    //                       color: Color(0x1F07003B),
    //                       offset: Offset(0, 24),
    //                       blurRadius: 28,
    //                     ),
    //                   ],
    //                 ),
    //                 child: SizedBox(
    //                   width: fem / 6,
    //                   height: fem / 4,
    //                   child: Container(
    //                     padding: EdgeInsets.fromLTRB(0, 0, 0, 20),
    //                     child: Column(
    //                       mainAxisAlignment: MainAxisAlignment.start,
    //                       crossAxisAlignment: CrossAxisAlignment.center,
    //                       children: [
    //                         Container(
    //                           // height: fem / 8,
    //                           // width: fem / 6,
    //                           margin:
    //                           EdgeInsets.fromLTRB(0, 0, 0, 26.2),
    //                           child: Container(
    //                             height: fem / 8,
    //                             width: fem / 5,
    //                             decoration: BoxDecoration(
    //                               borderRadius:
    //                               BorderRadius.circular(12),
    //                               image: DecorationImage(
    //                                 fit: BoxFit.cover,
    //                                 image: NetworkImage(
    //                                   'assets/images/mask_5.png',
    //                                 ),
    //                               ),
    //                             ),
    //                             child: Stack(
    //                               children: [
    //                                 Positioned(
    //                                   left: -12.8,
    //                                   top: 0,
    //                                   child: Container(
    //                                     decoration: BoxDecoration(
    //                                       color: Color(0xFF60E1CB),
    //                                       borderRadius:
    //                                       BorderRadius.circular(
    //                                           1000),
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
    //                                       '20 \$',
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
    //                           margin: EdgeInsets.fromLTRB(0, 0, 0, 0),
    //                           child: Column(
    //                             mainAxisAlignment:
    //                             MainAxisAlignment.start,
    //                             crossAxisAlignment:
    //                             CrossAxisAlignment.center,
    //                             children: [
    //                               Container(
    //                                 margin: EdgeInsets.fromLTRB(
    //                                     16.4, 0, 16.4, 6.4),
    //                                 child: Text(
    //                                   'Do millennials care about saving?',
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
    //                                 margin: EdgeInsets.fromLTRB(
    //                                     0, 0, 0, 16),
    //                                 child: Opacity(
    //                                   opacity: 0.4,
    //                                   child: Text(
    //                                     'Curabitur tincidunt sed neque id pretium. Aenean volutpat tristique tincidunt. Pellentesque ac urna.',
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
    //                                 decoration: BoxDecoration(
    //                                   color: Color(0xFF60E1CB),
    //                                   borderRadius:
    //                                   BorderRadius.circular(1000),
    //                                 ),
    //                                 child: Container(
    //                                   width: 120.4,
    //                                   padding: EdgeInsets.fromLTRB(2.6, 0, 0, 0),
    //                                   child: Center(
    //                                     child: TextButton(
    //                                       onPressed: (){},
    //                                       child: Text(
    //                                         'Read More',
    //                                         style: GoogleFonts.getFont(
    //                                           'DM Sans',
    //                                           fontWeight: FontWeight.w700,
    //                                           fontSize: 12,
    //                                           color: Color(0xFFFFFFFF),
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
    //   'Choice 6': Container(
    //     width: fem,
    //     height: fem,
    //     child: Padding(
    //         padding: const EdgeInsets.fromLTRB(0, 0, 0, 530),
    //         child: GridView.builder(
    //             gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
    //               crossAxisCount: 4, // عدد الأعمدة
    //               childAspectRatio:
    //               (fem / 6) / (fem / 4.8), // نسبة العرض إلى الارتفاع
    //               crossAxisSpacing: 16, // المسافة الأفقية بين العناصر
    //               mainAxisSpacing: 16, // المسافة العمودية بين العناصر
    //             ),
    //             itemCount:40,
    //             itemBuilder: (context, index) {
    //               return Container(
    //                 decoration: BoxDecoration(
    //                   borderRadius: BorderRadius.circular(12),
    //                   color: Color(0xFFFDFDFF),
    //                   boxShadow: [
    //                     BoxShadow(
    //                       color: Color(0x1F07003B),
    //                       offset: Offset(0, 24),
    //                       blurRadius: 28,
    //                     ),
    //                   ],
    //                 ),
    //                 child: SizedBox(
    //                   width: fem / 6,
    //                   height: fem / 4,
    //                   child: Container(
    //                     padding: EdgeInsets.fromLTRB(0, 0, 0, 20),
    //                     child: Column(
    //                       mainAxisAlignment: MainAxisAlignment.start,
    //                       crossAxisAlignment: CrossAxisAlignment.center,
    //                       children: [
    //                         Container(
    //                           // height: fem / 8,
    //                           // width: fem / 6,
    //                           margin:
    //                           EdgeInsets.fromLTRB(0, 0, 0, 26.2),
    //                           child: Container(
    //                             height: fem / 8,
    //                             width: fem / 5,
    //                             decoration: BoxDecoration(
    //                               borderRadius:
    //                               BorderRadius.circular(12),
    //                               image: DecorationImage(
    //                                 fit: BoxFit.cover,
    //                                 image: NetworkImage(
    //                                   'assets/images/mask_5.png',
    //                                 ),
    //                               ),
    //                             ),
    //                             child: Stack(
    //                               children: [
    //                                 Positioned(
    //                                   left: -12.8,
    //                                   top: 0,
    //                                   child: Container(
    //                                     decoration: BoxDecoration(
    //                                       color: Color(0xFF60E1CB),
    //                                       borderRadius:
    //                                       BorderRadius.circular(
    //                                           1000),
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
    //                                       '20 \$',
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
    //                           margin: EdgeInsets.fromLTRB(0, 0, 0, 0),
    //                           child: Column(
    //                             mainAxisAlignment:
    //                             MainAxisAlignment.start,
    //                             crossAxisAlignment:
    //                             CrossAxisAlignment.center,
    //                             children: [
    //                               Container(
    //                                 margin: EdgeInsets.fromLTRB(
    //                                     16.4, 0, 16.4, 6.4),
    //                                 child: Text(
    //                                   'Do millennials care about saving?',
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
    //                                 margin: EdgeInsets.fromLTRB(
    //                                     0, 0, 0, 16),
    //                                 child: Opacity(
    //                                   opacity: 0.4,
    //                                   child: Text(
    //                                     'Curabitur tincidunt sed neque id pretium. Aenean volutpat tristique tincidunt. Pellentesque ac urna.',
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
    //                                 decoration: BoxDecoration(
    //                                   color: Color(0xFF60E1CB),
    //                                   borderRadius:
    //                                   BorderRadius.circular(1000),
    //                                 ),
    //                                 child: Container(
    //                                   width: 120.4,
    //                                   padding: EdgeInsets.fromLTRB(2.6, 0, 0, 0),
    //                                   child: Center(
    //                                     child: TextButton(
    //                                       onPressed: (){},
    //                                       child: Text(
    //                                         'Read More',
    //                                         style: GoogleFonts.getFont(
    //                                           'DM Sans',
    //                                           fontWeight: FontWeight.w700,
    //                                           fontSize: 12,
    //                                           color: Color(0xFFFFFFFF),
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
    //   'Choice 7': Container(
    //     width: fem,
    //     height: fem,
    //     child: Padding(
    //         padding: const EdgeInsets.fromLTRB(0, 0, 0, 530),
    //         child: GridView.builder(
    //             gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
    //               crossAxisCount: 4, // عدد الأعمدة
    //               childAspectRatio:
    //               (fem / 6) / (fem / 4.8), // نسبة العرض إلى الارتفاع
    //               crossAxisSpacing: 16, // المسافة الأفقية بين العناصر
    //               mainAxisSpacing: 16, // المسافة العمودية بين العناصر
    //             ),
    //             itemCount:40,
    //             itemBuilder: (context, index) {
    //               return Container(
    //                 decoration: BoxDecoration(
    //                   borderRadius: BorderRadius.circular(12),
    //                   color: Color(0xFFFDFDFF),
    //                   boxShadow: [
    //                     BoxShadow(
    //                       color: Color(0x1F07003B),
    //                       offset: Offset(0, 24),
    //                       blurRadius: 28,
    //                     ),
    //                   ],
    //                 ),
    //                 child: SizedBox(
    //                   width: fem / 6,
    //                   height: fem / 4,
    //                   child: Container(
    //                     padding: EdgeInsets.fromLTRB(0, 0, 0, 20),
    //                     child: Column(
    //                       mainAxisAlignment: MainAxisAlignment.start,
    //                       crossAxisAlignment: CrossAxisAlignment.center,
    //                       children: [
    //                         Container(
    //                           // height: fem / 8,
    //                           // width: fem / 6,
    //                           margin:
    //                           EdgeInsets.fromLTRB(0, 0, 0, 26.2),
    //                           child: Container(
    //                             height: fem / 8,
    //                             width: fem / 5,
    //                             decoration: BoxDecoration(
    //                               borderRadius:
    //                               BorderRadius.circular(12),
    //                               image: DecorationImage(
    //                                 fit: BoxFit.cover,
    //                                 image: NetworkImage(
    //                                   'assets/images/mask_5.png',
    //                                 ),
    //                               ),
    //                             ),
    //                             child: Stack(
    //                               children: [
    //                                 Positioned(
    //                                   left: -12.8,
    //                                   top: 0,
    //                                   child: Container(
    //                                     decoration: BoxDecoration(
    //                                       color: Color(0xFF60E1CB),
    //                                       borderRadius:
    //                                       BorderRadius.circular(
    //                                           1000),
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
    //                                       '20 \$',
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
    //                           margin: EdgeInsets.fromLTRB(0, 0, 0, 0),
    //                           child: Column(
    //                             mainAxisAlignment:
    //                             MainAxisAlignment.start,
    //                             crossAxisAlignment:
    //                             CrossAxisAlignment.center,
    //                             children: [
    //                               Container(
    //                                 margin: EdgeInsets.fromLTRB(
    //                                     16.4, 0, 16.4, 6.4),
    //                                 child: Text(
    //                                   'Do millennials care about saving?',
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
    //                                 margin: EdgeInsets.fromLTRB(
    //                                     0, 0, 0, 16),
    //                                 child: Opacity(
    //                                   opacity: 0.4,
    //                                   child: Text(
    //                                     'Curabitur tincidunt sed neque id pretium. Aenean volutpat tristique tincidunt. Pellentesque ac urna.',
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
    //                                 decoration: BoxDecoration(
    //                                   color: Color(0xFF60E1CB),
    //                                   borderRadius:
    //                                   BorderRadius.circular(1000),
    //                                 ),
    //                                 child: Container(
    //                                   width: 120.4,
    //                                   padding: EdgeInsets.fromLTRB(2.6, 0, 0, 0),
    //                                   child: Center(
    //                                     child: TextButton(
    //                                       onPressed: (){},
    //                                       child: Text(
    //                                         'Read More',
    //                                         style: GoogleFonts.getFont(
    //                                           'DM Sans',
    //                                           fontWeight: FontWeight.w700,
    //                                           fontSize: 12,
    //                                           color: Color(0xFFFFFFFF),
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
    //   'Choice 8': Container(
    //     width: fem,
    //     height: fem,
    //     child: Padding(
    //         padding: const EdgeInsets.fromLTRB(0, 0, 0, 530),
    //         child: GridView.builder(
    //             gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
    //               crossAxisCount: 4, // عدد الأعمدة
    //               childAspectRatio:
    //               (fem / 6) / (fem / 4.8), // نسبة العرض إلى الارتفاع
    //               crossAxisSpacing: 16, // المسافة الأفقية بين العناصر
    //               mainAxisSpacing: 16, // المسافة العمودية بين العناصر
    //             ),
    //             itemCount:40,
    //             itemBuilder: (context, index) {
    //               return Container(
    //                 decoration: BoxDecoration(
    //                   borderRadius: BorderRadius.circular(12),
    //                   color: Color(0xFFFDFDFF),
    //                   boxShadow: [
    //                     BoxShadow(
    //                       color: Color(0x1F07003B),
    //                       offset: Offset(0, 24),
    //                       blurRadius: 28,
    //                     ),
    //                   ],
    //                 ),
    //                 child: SizedBox(
    //                   width: fem / 6,
    //                   height: fem / 4,
    //                   child: Container(
    //                     padding: EdgeInsets.fromLTRB(0, 0, 0, 20),
    //                     child: Column(
    //                       mainAxisAlignment: MainAxisAlignment.start,
    //                       crossAxisAlignment: CrossAxisAlignment.center,
    //                       children: [
    //                         Container(
    //                           // height: fem / 8,
    //                           // width: fem / 6,
    //                           margin:
    //                           EdgeInsets.fromLTRB(0, 0, 0, 26.2),
    //                           child: Container(
    //                             height: fem / 8,
    //                             width: fem / 5,
    //                             decoration: BoxDecoration(
    //                               borderRadius:
    //                               BorderRadius.circular(12),
    //                               image: DecorationImage(
    //                                 fit: BoxFit.cover,
    //                                 image: NetworkImage(
    //                                   'assets/images/mask_5.png',
    //                                 ),
    //                               ),
    //                             ),
    //                             child: Stack(
    //                               children: [
    //                                 Positioned(
    //                                   left: -12.8,
    //                                   top: 0,
    //                                   child: Container(
    //                                     decoration: BoxDecoration(
    //                                       color: Color(0xFF60E1CB),
    //                                       borderRadius:
    //                                       BorderRadius.circular(
    //                                           1000),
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
    //                                       '20 \$',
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
    //                           margin: EdgeInsets.fromLTRB(0, 0, 0, 0),
    //                           child: Column(
    //                             mainAxisAlignment:
    //                             MainAxisAlignment.start,
    //                             crossAxisAlignment:
    //                             CrossAxisAlignment.center,
    //                             children: [
    //                               Container(
    //                                 margin: EdgeInsets.fromLTRB(
    //                                     16.4, 0, 16.4, 6.4),
    //                                 child: Text(
    //                                   'Do millennials care about saving?',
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
    //                                 margin: EdgeInsets.fromLTRB(
    //                                     0, 0, 0, 16),
    //                                 child: Opacity(
    //                                   opacity: 0.4,
    //                                   child: Text(
    //                                     'Curabitur tincidunt sed neque id pretium. Aenean volutpat tristique tincidunt. Pellentesque ac urna.',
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
    //                                 decoration: BoxDecoration(
    //                                   color: Color(0xFF60E1CB),
    //                                   borderRadius:
    //                                   BorderRadius.circular(1000),
    //                                 ),
    //                                 child: Container(
    //                                   width: 120.4,
    //                                   padding: EdgeInsets.fromLTRB(2.6, 0, 0, 0),
    //                                   child: Center(
    //                                     child: TextButton(
    //                                       onPressed: (){},
    //                                       child: Text(
    //                                         'Read More',
    //                                         style: GoogleFonts.getFont(
    //                                           'DM Sans',
    //                                           fontWeight: FontWeight.w700,
    //                                           fontSize: 12,
    //                                           color: Color(0xFFFFFFFF),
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
    //   'Choice 9': Container(
    //     width: fem,
    //     height: fem,
    //     child: Padding(
    //         padding: const EdgeInsets.fromLTRB(0, 0, 0, 530),
    //         child: GridView.builder(
    //             gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
    //               crossAxisCount: 4, // عدد الأعمدة
    //               childAspectRatio:
    //               (fem / 6) / (fem / 4.8), // نسبة العرض إلى الارتفاع
    //               crossAxisSpacing: 16, // المسافة الأفقية بين العناصر
    //               mainAxisSpacing: 16, // المسافة العمودية بين العناصر
    //             ),
    //             itemCount:40,
    //             itemBuilder: (context, index) {
    //               return Container(
    //                 decoration: BoxDecoration(
    //                   borderRadius: BorderRadius.circular(12),
    //                   color: Color(0xFFFDFDFF),
    //                   boxShadow: [
    //                     BoxShadow(
    //                       color: Color(0x1F07003B),
    //                       offset: Offset(0, 24),
    //                       blurRadius: 28,
    //                     ),
    //                   ],
    //                 ),
    //                 child: SizedBox(
    //                   width: fem / 6,
    //                   height: fem / 4,
    //                   child: Container(
    //                     padding: EdgeInsets.fromLTRB(0, 0, 0, 20),
    //                     child: Column(
    //                       mainAxisAlignment: MainAxisAlignment.start,
    //                       crossAxisAlignment: CrossAxisAlignment.center,
    //                       children: [
    //                         Container(
    //                           // height: fem / 8,
    //                           // width: fem / 6,
    //                           margin:
    //                           EdgeInsets.fromLTRB(0, 0, 0, 26.2),
    //                           child: Container(
    //                             height: fem / 8,
    //                             width: fem / 5,
    //                             decoration: BoxDecoration(
    //                               borderRadius:
    //                               BorderRadius.circular(12),
    //                               image: DecorationImage(
    //                                 fit: BoxFit.cover,
    //                                 image: NetworkImage(
    //                                   'assets/images/mask_5.png',
    //                                 ),
    //                               ),
    //                             ),
    //                             child: Stack(
    //                               children: [
    //                                 Positioned(
    //                                   left: -12.8,
    //                                   top: 0,
    //                                   child: Container(
    //                                     decoration: BoxDecoration(
    //                                       color: Color(0xFF60E1CB),
    //                                       borderRadius:
    //                                       BorderRadius.circular(
    //                                           1000),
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
    //                                       '20 \$',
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
    //                           margin: EdgeInsets.fromLTRB(0, 0, 0, 0),
    //                           child: Column(
    //                             mainAxisAlignment:
    //                             MainAxisAlignment.start,
    //                             crossAxisAlignment:
    //                             CrossAxisAlignment.center,
    //                             children: [
    //                               Container(
    //                                 margin: EdgeInsets.fromLTRB(
    //                                     16.4, 0, 16.4, 6.4),
    //                                 child: Text(
    //                                   'Do millennials care about saving?',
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
    //                                 margin: EdgeInsets.fromLTRB(
    //                                     0, 0, 0, 16),
    //                                 child: Opacity(
    //                                   opacity: 0.4,
    //                                   child: Text(
    //                                     'Curabitur tincidunt sed neque id pretium. Aenean volutpat tristique tincidunt. Pellentesque ac urna.',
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
    //                                 decoration: BoxDecoration(
    //                                   color: Color(0xFF60E1CB),
    //                                   borderRadius:
    //                                   BorderRadius.circular(1000),
    //                                 ),
    //                                 child: Container(
    //                                   width: 120.4,
    //                                   padding: EdgeInsets.fromLTRB(2.6, 0, 0, 0),
    //                                   child: Center(
    //                                     child: TextButton(
    //                                       onPressed: (){},
    //                                       child: Text(
    //                                         'Read More',
    //                                         style: GoogleFonts.getFont(
    //                                           'DM Sans',
    //                                           fontWeight: FontWeight.w700,
    //                                           fontSize: 12,
    //                                           color: Color(0xFFFFFFFF),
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
    //   'Choice 10': Container(child: Text("kkkkkkkkkkkkkkkkkkkk"),),
    //   'Choice 11': Container(child: Text("jjjjjjjjjjjj"),),
    //
    // };
    // final Map<String, Widget> _selectedChoicers = {
    //   'Free': Container(
    //     width: fem,
    //     height: fem,
    //     child: Padding(
    //         padding: const EdgeInsets.fromLTRB(0, 0, 0, 530),
    //         child: GridView.builder(
    //             gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
    //               crossAxisCount: 4, // عدد الأعمدة
    //               childAspectRatio:
    //               (fem / 6) / (fem / 4.8), // نسبة العرض إلى الارتفاع
    //               crossAxisSpacing: 16, // المسافة الأفقية بين العناصر
    //               mainAxisSpacing: 16, // المسافة العمودية بين العناصر
    //             ),
    //             itemCount:40,
    //             itemBuilder: (context, index) {
    //               return Container(
    //                 decoration: BoxDecoration(
    //                   borderRadius: BorderRadius.circular(12),
    //                   color: Color(0xFFFDFDFF),
    //                   boxShadow: [
    //                     BoxShadow(
    //                       color: Color(0x1F07003B),
    //                       offset: Offset(0, 24),
    //                       blurRadius: 28,
    //                     ),
    //                   ],
    //                 ),
    //                 child: SizedBox(
    //                   width: fem / 6,
    //                   height: fem / 4,
    //                   child: Container(
    //                     padding: EdgeInsets.fromLTRB(0, 0, 0, 20),
    //                     child: Column(
    //                       mainAxisAlignment: MainAxisAlignment.start,
    //                       crossAxisAlignment: CrossAxisAlignment.center,
    //                       children: [
    //                         Container(
    //                           // height: fem / 8,
    //                           // width: fem / 6,
    //                           margin:
    //                           EdgeInsets.fromLTRB(0, 0, 0, 26.2),
    //                           child: Container(
    //                             height: fem / 8,
    //                             width: fem / 5,
    //                             decoration: BoxDecoration(
    //                               borderRadius:
    //                               BorderRadius.circular(12),
    //                               image: DecorationImage(
    //                                 fit: BoxFit.cover,
    //                                 image: NetworkImage(
    //                                   'assets/images/mask_5.png',
    //                                 ),
    //                               ),
    //                             ),
    //                             child: Stack(
    //                               children: [
    //                                 Positioned(
    //                                   left: -12.8,
    //                                   top: 0,
    //                                   child: Container(
    //                                     decoration: BoxDecoration(
    //                                       color: Color(0xFF60E1CB),
    //                                       borderRadius:
    //                                       BorderRadius.circular(
    //                                           1000),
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
    //                                       '20 \$',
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
    //                           margin: EdgeInsets.fromLTRB(0, 0, 0, 0),
    //                           child: Column(
    //                             mainAxisAlignment:
    //                             MainAxisAlignment.start,
    //                             crossAxisAlignment:
    //                             CrossAxisAlignment.center,
    //                             children: [
    //                               Container(
    //                                 margin: EdgeInsets.fromLTRB(
    //                                     16.4, 0, 16.4, 6.4),
    //                                 child: Text(
    //                                   'Do millennials care about saving?',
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
    //                                 margin: EdgeInsets.fromLTRB(
    //                                     0, 0, 0, 22),
    //                                 child: Opacity(
    //                                   opacity: 0.4,
    //                                   child: Text(
    //                                     'Curabitur tincidunt sed neque id pretium. Aenean volutpat tristique tincidunt. Pellentesque ac urna.',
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
    //                                 margin:
    //                                 EdgeInsets.fromLTRB(0, 0, 0, 0),
    //                                 child: Container(
    //                                   decoration: BoxDecoration(
    //                                     color: Color(0xFF60E1CB),
    //                                     borderRadius:
    //                                     BorderRadius.circular(1000),
    //                                   ),
    //                                   child: Container(
    //                                     width: 135.4,
    //                                     padding: EdgeInsets.fromLTRB(2.6, 5, 0, 6),
    //                                     child: Center(
    //                                       child: Text(
    //                                         'Read More',
    //                                         style: GoogleFonts.getFont(
    //                                           'DM Sans',
    //                                           fontWeight: FontWeight.w700,
    //                                           fontSize: 12,
    //                                           color: Color(0xFFFFFFFF),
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
    //   'paid':Container(
    //     width: fem,
    //     height: fem,
    //     child: Padding(
    //         padding: const EdgeInsets.fromLTRB(0, 0, 0, 530),
    //         child: GridView.builder(
    //             gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
    //               crossAxisCount: 4, // عدد الأعمدة
    //               childAspectRatio:
    //               (fem / 6) / (fem / 4.8), // نسبة العرض إلى الارتفاع
    //               crossAxisSpacing: 16, // المسافة الأفقية بين العناصر
    //               mainAxisSpacing: 16, // المسافة العمودية بين العناصر
    //             ),
    //             itemCount:40,
    //             itemBuilder: (context, index) {
    //               return Container(
    //                 decoration: BoxDecoration(
    //                   borderRadius: BorderRadius.circular(12),
    //                   color: Color(0xFFFDFDFF),
    //                   boxShadow: [
    //                     BoxShadow(
    //                       color: Color(0x1F07003B),
    //                       offset: Offset(0, 24),
    //                       blurRadius: 28,
    //                     ),
    //                   ],
    //                 ),
    //                 child: SizedBox(
    //                   width: fem / 6,
    //                   height: fem / 4,
    //                   child: Container(
    //                     padding: EdgeInsets.fromLTRB(0, 0, 0, 20),
    //                     child: Column(
    //                       mainAxisAlignment: MainAxisAlignment.start,
    //                       crossAxisAlignment: CrossAxisAlignment.center,
    //                       children: [
    //                         Container(
    //                           // height: fem / 8,
    //                           // width: fem / 6,
    //                           margin:
    //                           EdgeInsets.fromLTRB(0, 0, 0, 26.2),
    //                           child: Container(
    //                             height: fem / 8,
    //                             width: fem / 5,
    //                             decoration: BoxDecoration(
    //                               borderRadius:
    //                               BorderRadius.circular(12),
    //                               image: DecorationImage(
    //                                 fit: BoxFit.cover,
    //                                 image: NetworkImage(
    //                                   'assets/images/mask_5.png',
    //                                 ),
    //                               ),
    //                             ),
    //                             child: Stack(
    //                               children: [
    //                                 Positioned(
    //                                   left: -12.8,
    //                                   top: 0,
    //                                   child: Container(
    //                                     decoration: BoxDecoration(
    //                                       color: Color(0xFF60E1CB),
    //                                       borderRadius:
    //                                       BorderRadius.circular(
    //                                           1000),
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
    //                                       '20 \$',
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
    //                           margin: EdgeInsets.fromLTRB(0, 0, 0, 0),
    //                           child: Column(
    //                             mainAxisAlignment:
    //                             MainAxisAlignment.start,
    //                             crossAxisAlignment:
    //                             CrossAxisAlignment.center,
    //                             children: [
    //                               Container(
    //                                 margin: EdgeInsets.fromLTRB(
    //                                     16.4, 0, 16.4, 6.4),
    //                                 child: Text(
    //                                   'Do millennials care about saving?',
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
    //                                 margin: EdgeInsets.fromLTRB(
    //                                     0, 0, 0, 22),
    //                                 child: Opacity(
    //                                   opacity: 0.4,
    //                                   child: Text(
    //                                     'Curabitur tincidunt sed neque id pretium. Aenean volutpat tristique tincidunt. Pellentesque ac urna.',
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
    //                                 margin:
    //                                 EdgeInsets.fromLTRB(0, 0, 0, 0),
    //                                 child: Container(
    //                                   decoration: BoxDecoration(
    //                                     color: Color(0xFF60E1CB),
    //                                     borderRadius:
    //                                     BorderRadius.circular(1000),
    //                                   ),
    //                                   child: Container(
    //                                     width: 135.4,
    //                                     padding: EdgeInsets.fromLTRB(2.6, 5, 0, 6),
    //                                     child: Center(
    //                                       child: Text(
    //                                         'Read More',
    //                                         style: GoogleFonts.getFont(
    //                                           'DM Sans',
    //                                           fontWeight: FontWeight.w700,
    //                                           fontSize: 12,
    //                                           color: Color(0xFFFFFFFF),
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
    //
    //
    // };
    // Widget a = Container(
    //   width: fem,
    //   height: fem,
    //   child: Padding(
    //       padding: const EdgeInsets.fromLTRB(0, 0, 0, 530),
    //       child: GridView.builder(
    //           gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
    //             crossAxisCount: 4, // عدد الأعمدة
    //             childAspectRatio:
    //                 (fem / 6) / (fem / 4.8), // نسبة العرض إلى الارتفاع
    //             crossAxisSpacing: 16, // المسافة الأفقية بين العناصر
    //             mainAxisSpacing: 16, // المسافة العمودية بين العناصر
    //           ),
    //           itemCount: 40,
    //           itemBuilder: (context, index) {
    //             return Container(
    //               decoration: BoxDecoration(
    //                 borderRadius: BorderRadius.circular(12),
    //                 color: Color(0xFFFDFDFF),
    //                 boxShadow: [
    //                   BoxShadow(
    //                     color: Color(0x1F07003B),
    //                     offset: Offset(0, 24),
    //                     blurRadius: 28,
    //                   ),
    //                 ],
    //               ),
    //               child: SizedBox(
    //                 width: fem / 6,
    //                 height: fem / 4,
    //                 child: Container(
    //                   padding: EdgeInsets.fromLTRB(0, 0, 0, 20),
    //                   child: Column(
    //                     mainAxisAlignment: MainAxisAlignment.start,
    //                     crossAxisAlignment: CrossAxisAlignment.center,
    //                     children: [
    //                       Container(
    //                         // height: fem / 8,
    //                         // width: fem / 6,
    //                         margin: EdgeInsets.fromLTRB(0, 0, 0, 26.2),
    //                         child: Container(
    //                           height: fem / 8,
    //                           width: fem / 5,
    //                           decoration: BoxDecoration(
    //                             borderRadius: BorderRadius.circular(12),
    //                             image: DecorationImage(
    //                               fit: BoxFit.cover,
    //                               image: NetworkImage(
    //                                 'assets/images/mask_5.png',
    //                               ),
    //                             ),
    //                           ),
    //                           child: Stack(
    //                             children: [
    //                               Positioned(
    //                                 left: -12.8,
    //                                 top: 0,
    //                                 child: Container(
    //                                   decoration: BoxDecoration(
    //                                     color: Color(0xFF60E1CB),
    //                                     borderRadius:
    //                                         BorderRadius.circular(1000),
    //                                   ),
    //                                   child: Container(
    //                                     width: 65.9,
    //                                     height: 27,
    //                                   ),
    //                                 ),
    //                               ),
    //                               Positioned(
    //                                 left: 2,
    //                                 top: 0,
    //                                 child: Container(
    //                                   height: 198.2,
    //                                   // padding: EdgeInsets.fromLTRB(
    //                                   //     -12.8, 0, 0, 0),
    //                                   child: Text(
    //                                     '20 \$',
    //                                     style: GoogleFonts.getFont(
    //                                       'Roboto Condensed',
    //                                       fontWeight: FontWeight.w500,
    //                                       fontSize: 14,
    //                                       height: 1.9,
    //                                       color: Color(0xFFFFFFFF),
    //                                     ),
    //                                   ),
    //                                 ),
    //                               ),
    //                             ],
    //                           ),
    //                         ),
    //                       ),
    //                       Container(
    //                         margin: EdgeInsets.fromLTRB(0, 0, 0, 0),
    //                         child: Column(
    //                           mainAxisAlignment: MainAxisAlignment.start,
    //                           crossAxisAlignment: CrossAxisAlignment.center,
    //                           children: [
    //                             Container(
    //                               margin:
    //                                   EdgeInsets.fromLTRB(16.4, 0, 16.4, 6.4),
    //                               child: Text(
    //                                 'Do millennials care about saving?',
    //                                 style: GoogleFonts.getFont(
    //                                   'Roboto Condensed',
    //                                   fontWeight: FontWeight.w700,
    //                                   fontSize: 14,
    //                                   height: 1.4,
    //                                   letterSpacing: -0.5,
    //                                   color: Color(0xFF292525),
    //                                 ),
    //                               ),
    //                             ),
    //                             Container(
    //                               margin: EdgeInsets.fromLTRB(0, 0, 0, 22),
    //                               child: Opacity(
    //                                 opacity: 0.4,
    //                                 child: Text(
    //                                   'Curabitur tincidunt sed neque id pretium. Aenean volutpat tristique tincidunt. Pellentesque ac urna.',
    //                                   textAlign: TextAlign.center,
    //                                   style: GoogleFonts.getFont(
    //                                     'DM Sans',
    //                                     fontWeight: FontWeight.w500,
    //                                     fontSize: 12,
    //                                     color: Color(0xFF000000),
    //                                   ),
    //                                 ),
    //                               ),
    //                             ),
    //                             Container(
    //                               margin: EdgeInsets.fromLTRB(0, 0, 0, 0),
    //                               child: Container(
    //                                 decoration: BoxDecoration(
    //                                   color: Color(0xFF60E1CB),
    //                                   borderRadius: BorderRadius.circular(1000),
    //                                 ),
    //                                 child: Container(
    //                                   width: 135.4,
    //                                   padding:
    //                                       EdgeInsets.fromLTRB(2.6, 5, 0, 6),
    //                                   child: Center(
    //                                     child: Text(
    //                                       'Read More',
    //                                       style: GoogleFonts.getFont(
    //                                         'DM Sans',
    //                                         fontWeight: FontWeight.w700,
    //                                         fontSize: 12,
    //                                         color: Color(0xFFFFFFFF),
    //                                       ),
    //                                     ),
    //                                   ),
    //                                 ),
    //                               ),
    //                             ),
    //                           ],
    //                         ),
    //                       ),
    //                     ],
    //                   ),
    //                 ),
    //               ),
    //             );
    //           })
    //
    //       ////////////////////////////////
    //
    //       ),
    // );
    //////////***********************************

    return Material(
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
                      opacity: 0.4,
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
              top: 130,
              right: 160,
              left: 160,
              child: Container(
      
                child: Row(
                  children: [
                    InkWell(
                      onTap: (){
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => GetAllCoursrssByPrice_SuprtAdmin()),
                        );
                        saveThing.state_course='Pending';
                        print(saveThing.state_course);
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
                                margin: EdgeInsets.fromLTRB(0, 0, 0.7, 36.5),
                                child: Opacity(
                                  opacity: 0.1,
                                  child: Container(
                                    decoration: BoxDecoration(
                                      image: DecorationImage(
                                        image: AssetImage('assets/images/time.png'),
                                      ),
                                    //  color: Color(0xFF60E1CB),
                                      borderRadius: BorderRadius.circular(72.1),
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
                                    'Pending',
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
                                        'Pending Courses',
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
                    Spacer(),
                    InkWell(
                      onTap: (){
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => GetAllCoursrssByPrice_SuprtAdmin()),
                        );
                        saveThing.state_course='Accepted';
                        print(saveThing.state_course);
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
                                margin: EdgeInsets.fromLTRB(0, 0, 0.7, 36.5),
                                child: Opacity(
                                  opacity: 0.1,
                                  child: Container(
                                    decoration: BoxDecoration(
                                      image: DecorationImage(
                                        image: AssetImage('assets/images/check.png'),
                                      ),
                                      color: Color(0xFF60E1CB),
                                      borderRadius: BorderRadius.circular(72.1),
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
                                    'Accepted',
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
                                        'Accepted Courses',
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
                    Spacer(),
                    InkWell(
                      onTap: (){
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => GetAllCoursrssByPrice_SuprtAdmin()),
                        );
                        saveThing.state_course='Rejected';
                        print(saveThing.state_course);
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
                                margin: EdgeInsets.fromLTRB(0, 0, 0.7, 36.5),
                                child: Opacity(
                                  opacity: 0.1,
                                  child: Container(
                                    decoration: BoxDecoration(
                                      image: DecorationImage(
                                        image: AssetImage('assets/images/delete-chat.png'),
                                      ),
                                      color: Color(0xFF60E1CB),
                                      borderRadius: BorderRadius.circular(72.1),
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
                                    'Rejected',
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
                                        'Rejected Courses',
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
                ),
              )
            ),
          ],
        ),
      ),
    );
  }
}
