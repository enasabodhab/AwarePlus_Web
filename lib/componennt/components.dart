import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
// import 'package:fluttertoast/fluttertoast.dart';

Widget defultButton({
  double width = double.infinity,
  Color background = Colors.blue,
  bool isUpperCase = true,
  required Function() function,
  required String text,
  double radius = 8.8,
}) =>
    Container(
// color:background  ,
      width: width,
      height: 40.0,
      child: MaterialButton(
        onPressed: function,
        child: Text(
          isUpperCase ? text.toUpperCase() : text,
          style: TextStyle(color: Colors.white),
        ),
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        color: background,
        // gradient: LinearGradient(
        //   colors: [
        //
        //     Color(0xff122b45),
        //     Color(0xff1d3b58),
        //     Color(0xff064469),
        //     Color(0xff385a7d),
        //   ],
        //   begin: Alignment.topCenter,
        //   end: Alignment.bottomCenter,
        // ),
      ),
    );

Widget defultFormField({
  required TextEditingController controller,
  required TextInputType type,
  FormFieldValidator? validate,
  required String label,
  required IconData prefix,
  bool isPassword = false,
}) =>
    TextFormField(
        controller: controller,
        keyboardType: type,
        obscureText: isPassword,
        onFieldSubmitted: (String value) //value=string
            {
          print(value);
        },
        onChanged: (String value) {
          print(value);
        },
        //validator:validate,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(
            prefix,
          ),
          // suffixIcon: Suffix !=null? Icon(Suffix,) :null,
          border: OutlineInputBorder(),
        ));


//
// Widget  my_build_for_student(Student) =>Column(
//
//   children: [
//     Container(
//       decoration: BoxDecoration( borderRadius:BorderRadius.circular(40)),
//       child: FrostedGlassBox(
//         theWidth:345.0,
//         theHeight:250.0 ,
//         thechild: Column(
//           children: [
//             Row (
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.only(right:70,left: 0,top: 10,bottom: 8),
//                   child: Image.asset('assets/icons/user.png',width:40 ,height:40 ,),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(right: 100),
//                   child: Text('${Student['name']}',style: TextStyle(fontSize: 16,color: Color(0xff012a60),
//                       fontFamily: 'FontMain'),
//                   ),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(left:0),
//                   child: Icon(Icons.keyboard_control_rounded),
//                 ),
//
//
//                 // SizedBox(width: 2,),
//
//
//
//
//               ],
//             ),
//             Row(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.only(top: 8,left: 18),
//                   child: Text('phone :',style: TextStyle(fontSize: 15, fontFamily: 'FontMain',
//                     fontWeight: FontWeight.bold,color: Color(0xff012a60),),),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(top: 8,left: 8),
//                   child:
//                   Text('${Student['contact_information']}',
//                       style: TextStyle(fontSize: 16,
//                         color: Color(0xff012a60),),
//                       maxLines: 3,
//                       overflow: TextOverflow.ellipsis),
//                 ),
//               ],
//             ),
//             Row(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.only(top: 10,left: 18),
//                   child: Text('need:',style: TextStyle(fontSize: 15, fontFamily: 'FontMain',
//                     fontWeight: FontWeight.bold,color: Color(0xff012a60),),),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(top: 8,left: 8),
//                   child:
//                   Text('${Student['need']} ',
//                       style: TextStyle(fontSize: 16,
//                         color: Color(0xff012a60),),
//                       maxLines: 3,
//                       overflow: TextOverflow.ellipsis),
//                 ),
//               ],
//             ),
//             Row(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.only(top: 10,left: 18),
//                   child: Text('study :',style: TextStyle(fontSize: 15,
//                       fontWeight: FontWeight.bold,color: Color(0xff012a60), fontFamily: 'FontMain'),),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(top: 8,left: 8),
//                   child:
//                   Text('${Student['study']} ',
//                       style: TextStyle(fontSize: 16,
//                         color: Color(0xff012a60),),
//                       maxLines: 3,
//                       overflow: TextOverflow.ellipsis),
//                 ),
//               ],
//             ),
//             Row(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.only(top: 10,left: 18),
//                   child: Text('gender:',style: TextStyle(fontSize: 15,
//                       fontWeight: FontWeight.bold,color: Color(0xff012a60), fontFamily: 'FontMain'),),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(top: 8,left: 8),
//                   child:
//                   Text('${Student['gender']} ',
//                       style: TextStyle(fontSize: 16,
//                         color: Color(0xff012a60),),
//                       maxLines: 3,
//                       overflow: TextOverflow.ellipsis),
//                 ),
//               ],
//             ),
//             Row(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.only(top: 10,left: 18),
//                   child: Text('age:',style: TextStyle(fontSize: 15,
//                       fontWeight: FontWeight.bold,color: Color(0xff012a60), fontFamily: 'FontMain'),),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(top: 8,left: 8),
//                   child:
//                   Text('${Student['age']} ',
//                       style: TextStyle(fontSize: 16,
//                         color: Color(0xff012a60),),
//                       maxLines: 3,
//                       overflow: TextOverflow.ellipsis),
//                 ),
//               ],
//             ),
//
//
//
//           ],
//         ),
//       ),
//     ),
//   ],
// );
// Widget  mey_build_for_Orphan(orphane) =>Column(
//
//     children: [
//       Container(
//         decoration: BoxDecoration( borderRadius:BorderRadius.circular(40)),
//         child: FrostedGlassBox(
//           theWidth:345.0,
//           theHeight:224.0 ,
//           thechild: Column(
//             children: [
//               Row (
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//                   Padding(
//                     padding: const EdgeInsets.only(right:70,left: 0,top: 10,bottom: 8),
//                     child: Image.asset('assets/icons/user.png',width:40 ,height:40 ,),
//                   ),
//                   Padding(
//                     padding: const EdgeInsets.only(right: 100),
//                     child: Text('${orphane['name']}',style: TextStyle(fontSize: 16,color: Color(0xff012a60),
//                         fontFamily: 'FontMain'),
//                     ),
//                   ),
//                   Padding(
//                     padding: const EdgeInsets.only(left:0),
//                     child: Icon(Icons.keyboard_control_rounded),
//                   ),
//
//
//                   // SizedBox(width: 2,),
//
//
//
//
//                 ],
//               ),
//               Row(
//                 children: [
//                   Padding(
//                     padding: const EdgeInsets.only(top: 8,left: 18),
//                     child: Text('phone :',style: TextStyle(fontSize: 15, fontFamily: 'FontMain',
//                       fontWeight: FontWeight.bold,color: Color(0xff012a60),),),
//                   ),
//                   Padding(
//                     padding: const EdgeInsets.only(top: 8,left: 8),
//                     child:
//                     Text('${orphane['contact_information']}',
//                         style: TextStyle(fontSize: 16,
//                           color: Color(0xff012a60),),
//                         maxLines: 3,
//                         overflow: TextOverflow.ellipsis),
//                   ),
//                 ],
//               ),
//               Row(
//                 children: [
//                   Padding(
//                     padding: const EdgeInsets.only(top: 10,left: 18),
//                     child: Text('Housing',style: TextStyle(fontSize: 15, fontFamily: 'FontMain',
//                       fontWeight: FontWeight.bold,color: Color(0xff012a60),),),
//                   ),
//                   Padding(
//                     padding: const EdgeInsets.only(top: 8,left: 8),
//                     child:
//                     Text('${orphane['question1']} ',
//                         style: TextStyle(fontSize: 16,
//                           color: Color(0xff012a60),),
//                         maxLines: 3,
//                         overflow: TextOverflow.ellipsis),
//                   ),
//                 ],
//               ),
//               Row(
//                 children: [
//                   Padding(
//                     padding: const EdgeInsets.only(top: 10,left: 18),
//                     child: Text('Health status :',style: TextStyle(fontSize: 15,
//                         fontWeight: FontWeight.bold,color: Color(0xff012a60), fontFamily: 'FontMain'),),
//                   ),
//                   Padding(
//                     padding: const EdgeInsets.only(top: 8,left: 8),
//                     child:
//                     Text('${orphane['health']} ',
//                         style: TextStyle(fontSize: 16,
//                           color: Color(0xff012a60),),
//                         maxLines: 3,
//                         overflow: TextOverflow.ellipsis),
//                   ),
//                 ],
//               ),
//               Row(
//                 children: [
//                   Padding(
//                     padding: const EdgeInsets.only(top: 10,left: 18),
//                     child: Text('gender:',style: TextStyle(fontSize: 15,
//                         fontWeight: FontWeight.bold,color: Color(0xff012a60), fontFamily: 'FontMain'),),
//                   ),
//                   Padding(
//                     padding: const EdgeInsets.only(top: 8,left: 8),
//                     child:
//                     Text('${orphane['gender']} ',
//                         style: TextStyle(fontSize: 16,
//                           color: Color(0xff012a60),),
//                         maxLines: 3,
//                         overflow: TextOverflow.ellipsis),
//                   ),
//                 ],
//               ),
//               Row(
//                 children: [
//                   Padding(
//                     padding: const EdgeInsets.only(top: 10,left: 18),
//                     child: Text('age:',style: TextStyle(fontSize: 15,
//                         fontWeight: FontWeight.bold,color: Color(0xff012a60), fontFamily: 'FontMain'),),
//                   ),
//                   Padding(
//                     padding: const EdgeInsets.only(top: 8,left: 8),
//                     child:
//                     Text('${orphane['age']} ',
//                         style: TextStyle(fontSize: 16,
//                           color: Color(0xff012a60),),
//                         maxLines: 3,
//                         overflow: TextOverflow.ellipsis),
//                   ),
//                 ],
//               ),
//
//
//
//             ],
//           ),
//         ),
//       ),
//     ]
// );
// Widget  mey_build_for_small_project(small_project) =>Column(
//
//     children: [
//       Container(
//         decoration: BoxDecoration( borderRadius:BorderRadius.circular(40)),
//         child: FrostedGlassBox(
//           theWidth:345.0,
//           theHeight:224.0 ,
//           thechild: Column(
//             children: [
//               Row (
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//                   Padding(
//                     padding: const EdgeInsets.only(right:70,left: 0,top: 10,bottom: 8),
//                     child: Image.asset('assets/icons/user.png',width:40 ,height:40 ,),
//                   ),
//                   Padding(
//                     padding: const EdgeInsets.only(right: 100),
//                     child: Text('${small_project['name']}',style: TextStyle(fontSize: 16,color: Color(0xff012a60),
//                         fontFamily: 'FontMain'),
//                     ),
//                   ),
//                   Padding(
//                     padding: const EdgeInsets.only(left:0),
//                     child: Icon(Icons.keyboard_control_rounded),
//                   ),
//
//
//                   // SizedBox(width: 2,),
//
//
//
//
//                 ],
//               ),
//               Row(
//                 children: [
//                   Padding(
//                     padding: const EdgeInsets.only(top: 8,left: 18),
//                     child: Text('phone :',style: TextStyle(fontSize: 15, fontFamily: 'FontMain',
//                       fontWeight: FontWeight.bold,color: Color(0xff012a60),),),
//                   ),
//                   Padding(
//                     padding: const EdgeInsets.only(top: 8,left: 8),
//                     child:
//                     Text('${small_project['contact_information']}',
//                         style: TextStyle(fontSize: 16,
//                           color: Color(0xff012a60),),
//                         maxLines: 3,
//                         overflow: TextOverflow.ellipsis),
//                   ),
//                 ],
//               ),
//               Row(
//                 children: [
//                   Padding(
//                     padding: const EdgeInsets.only(top: 10,left: 18),
//                     child: Text('Need :',style: TextStyle(fontSize: 15, fontFamily: 'FontMain',
//                       fontWeight: FontWeight.bold,color: Color(0xff012a60),),),
//                   ),
//                   Padding(
//                     padding: const EdgeInsets.only(top: 8,left: 8),
//                     child:
//                     Text('${small_project['need']} ',
//                         style: TextStyle(fontSize: 16,
//                           color: Color(0xff012a60),),
//                         maxLines: 3,
//                         overflow: TextOverflow.ellipsis),
//                   ),
//                 ],
//               ),
//               Row(
//                 children: [
//                   Padding(
//                     padding: const EdgeInsets.only(top: 10,left: 18),
//                     child: Text('Adress :',style: TextStyle(fontSize: 15,
//                         fontWeight: FontWeight.bold,color: Color(0xff012a60), fontFamily: 'FontMain'),),
//                   ),
//                   Padding(
//                     padding: const EdgeInsets.only(top: 8,left: 8),
//                     child:
//                     Text('${small_project['Residence_address']} ',
//                         style: TextStyle(fontSize: 16,
//                           color: Color(0xff012a60),),
//                         maxLines: 3,
//                         overflow: TextOverflow.ellipsis),
//                   ),
//                 ],
//               ),
//               Row(
//                 children: [
//                   Padding(
//                     padding: const EdgeInsets.only(top: 10,left: 18),
//                     child: Text('gender:',style: TextStyle(fontSize: 15,
//                         fontWeight: FontWeight.bold,color: Color(0xff012a60), fontFamily: 'FontMain'),),
//                   ),
//                   Padding(
//                     padding: const EdgeInsets.only(top: 8,left: 8),
//                     child:
//                     Text('${small_project['gender']} ',
//                         style: TextStyle(fontSize: 16,
//                           color: Color(0xff012a60),),
//                         maxLines: 3,
//                         overflow: TextOverflow.ellipsis),
//                   ),
//                 ],
//               ),
//               Row(
//                 children: [
//                   Padding(
//                     padding: const EdgeInsets.only(top: 10,left: 18),
//                     child: Text('age:',style: TextStyle(fontSize: 15,
//                         fontWeight: FontWeight.bold,color: Color(0xff012a60), fontFamily: 'FontMain'),),
//                   ),
//                   Padding(
//                     padding: const EdgeInsets.only(top: 8,left: 8),
//                     child:
//                     Text('${small_project['age']} ',
//                         style: TextStyle(fontSize: 16,
//                           color: Color(0xff012a60),),
//                         maxLines: 3,
//                         overflow: TextOverflow.ellipsis),
//                   ),
//                 ],
//               ),
//
//
//
//             ],
//           ),
//         ),
//       ),
//     ]
// );
// Widget  mey_build_for_patients(patients) =>Column(
//
//     children: [
//       Container(
//         decoration: BoxDecoration( borderRadius:BorderRadius.circular(40)),
//         child: FrostedGlassBox(
//           theWidth:345.0,
//           theHeight:239.0 ,
//           thechild: Column(
//             children: [
//               Row (
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//                   Padding(
//                     padding: const EdgeInsets.only(right:70,left: 0,top: 10,bottom: 8),
//                     child: Image.asset('assets/icons/user.png',width:40 ,height:40 ,),
//                   ),
//                   Padding(
//                     padding: const EdgeInsets.only(right: 100),
//                     child: Text('${patients['name']}',style: TextStyle(fontSize: 16,color: Color(0xff012a60),
//                         fontFamily: 'FontMain'),
//                     ),
//                   ),
//                   Padding(
//                     padding: const EdgeInsets.only(left:0),
//                     child: Icon(Icons.keyboard_control_rounded),
//                   ),
//
//
//                   // SizedBox(width: 2,),
//
//
//
//
//                 ],
//               ),
//               Row(
//                 children: [
//                   Padding(
//                     padding: const EdgeInsets.only(top: 8,left: 18),
//                     child: Text('phone :',style: TextStyle(fontSize: 15, fontFamily: 'FontMain',
//                       fontWeight: FontWeight.bold,color: Color(0xff012a60),),),
//                   ),
//                   Padding(
//                     padding: const EdgeInsets.only(top: 8,left: 8),
//                     child:
//                     Text('${patients['contact_information']}',
//                         style: TextStyle(fontSize: 16,
//                           color: Color(0xff012a60),),
//                         maxLines: 3,
//                         overflow: TextOverflow.ellipsis),
//                   ),
//                 ],
//               ),
//               Row(
//                 children: [
//                   Padding(
//                     padding: const EdgeInsets.only(top: 10,left: 18),
//                     child: Text('Need :',style: TextStyle(fontSize: 15, fontFamily: 'FontMain',
//                       fontWeight: FontWeight.bold,color: Color(0xff012a60),),),
//                   ),
//                   Padding(
//                     padding: const EdgeInsets.only(top: 8,left: 8),
//                     child:
//                     Text('${patients['need']} ',
//                         style: TextStyle(fontSize: 16,
//                           color: Color(0xff012a60),),
//                         maxLines: 3,
//                         overflow: TextOverflow.ellipsis),
//                   ),
//                 ],
//               ),
//               Row(
//                 children: [
//                   Padding(
//                     padding: const EdgeInsets.only(top: 10,left: 18),
//                     child: Text('health status:',style: TextStyle(fontSize: 15, fontFamily: 'FontMain',
//                       fontWeight: FontWeight.bold,color: Color(0xff012a60),),),
//                   ),
//                   Padding(
//                     padding: const EdgeInsets.only(top: 8,left: 8),
//                     child:
//                     Text('${patients['health_status']} ',
//                         style: TextStyle(fontSize: 16,
//                           color: Color(0xff012a60),),
//                         maxLines: 3,
//                         overflow: TextOverflow.ellipsis),
//                   ),
//                 ],
//               ),
//               Row(
//                 children: [
//                   Padding(
//                     padding: const EdgeInsets.only(top: 10,left: 18),
//                     child: Text('Adress :',style: TextStyle(fontSize: 15,
//                         fontWeight: FontWeight.bold,color: Color(0xff012a60), fontFamily: 'FontMain'),),
//                   ),
//                   Padding(
//                     padding: const EdgeInsets.only(top: 8,left: 8),
//                     child:
//                     Text('${patients['Residence_address']} ',
//                         style: TextStyle(fontSize: 16,
//                           color: Color(0xff012a60),),
//                         maxLines: 3,
//                         overflow: TextOverflow.ellipsis),
//                   ),
//                 ],
//               ),
//               Row(
//                 children: [
//                   Padding(
//                     padding: const EdgeInsets.only(top: 10,left: 18),
//                     child: Text('gender:',style: TextStyle(fontSize: 15,
//                         fontWeight: FontWeight.bold,color: Color(0xff012a60), fontFamily: 'FontMain'),),
//                   ),
//                   Padding(
//                     padding: const EdgeInsets.only(top: 8,left: 8),
//                     child:
//                     Text('${patients['gender']} ',
//                         style: TextStyle(fontSize: 16,
//                           color: Color(0xff012a60),),
//                         maxLines: 3,
//                         overflow: TextOverflow.ellipsis),
//                   ),
//                 ],
//               ),
//               Row(
//                 children: [
//                   Padding(
//                     padding: const EdgeInsets.only(top: 10,left: 18),
//                     child: Text('age:',style: TextStyle(fontSize: 15,
//                         fontWeight: FontWeight.bold,color: Color(0xff012a60), fontFamily: 'FontMain'),),
//                   ),
//                   Padding(
//                     padding: const EdgeInsets.only(top: 8,left: 8),
//                     child:
//                     Text('${patients['age']} ',
//                         style: TextStyle(fontSize: 16,
//                           color: Color(0xff012a60),),
//                         maxLines: 3,
//                         overflow: TextOverflow.ellipsis),
//                   ),
//                 ],
//               ),
//
//
//
//             ],
//           ),
//         ),
//       ),
//     ]
// );
// Widget  mey_build_for_Volunteer_accept(Volunteer_accept) =>Column(
//
//   children: [
//     Container(
//       decoration: BoxDecoration( borderRadius:BorderRadius.circular(40)),
//       child: FrostedGlassBox(
//         theWidth:370.0,
//         theHeight:293.0 ,
//         thechild: Column(
//           children: [
//             Row (
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.all(18.0),
//                   child: Image.asset('assets/icons/user.png',width:40 ,height:40 ,),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 19),
//                   child: Text('${Volunteer_accept['name']}',style: TextStyle(fontSize: 16,color: Color(0xff012a60),
//                       fontFamily: 'FontMain'),
//                   ),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(left: 30),
//                   child: Icon(Icons.keyboard_control_rounded),
//                 ),
//
//
//                 // SizedBox(width: 2,),
//
//
//
//
//               ],
//             ),
//             Row(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.only(top: 8,left: 18),
//                   child: Text('email:',style: TextStyle(fontSize: 15,
//                     fontWeight: FontWeight.bold,color: Color(0xff012a60),),),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(top: 8,left: 8),
//                   child:
//                   Text('${Volunteer_accept['email']}',
//                       style: TextStyle(fontSize: 16,
//                         color: Color(0xff012a60),),
//                       maxLines: 3,
//                       overflow: TextOverflow.ellipsis),
//                 ),
//               ],
//             ),
//
//             Row(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.only(top: 10,left: 18),
//                   child: Text('Skills:',style: TextStyle(fontSize: 15,
//                     fontWeight: FontWeight.bold,color: Color(0xff012a60),),),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(top: 8,left: 8),
//                   child:
//                   Text('${Volunteer_accept['skills']} ',
//                       style: TextStyle(fontSize: 16,
//                         color: Color(0xff012a60),),
//                       maxLines: 3,
//                       overflow: TextOverflow.ellipsis),
//                 ),
//               ],
//             ),
//             Row(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.only(top: 10,left: 18),
//                   child: Text('Adress:',style: TextStyle(fontSize: 15,
//                     fontWeight: FontWeight.bold,color: Color(0xff012a60),),),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(top: 8,left: 8),
//                   child:
//                   Text('${Volunteer_accept['place_of_origin']} ',
//                       style: TextStyle(fontSize: 16,
//                         color: Color(0xff012a60),),
//                       maxLines: 3,
//                       overflow: TextOverflow.ellipsis),
//                 ),
//               ],
//             ),
//             Row(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.only(top: 10,left: 18),
//                   child: Text('available time',style: TextStyle(fontSize: 15,
//                     fontWeight: FontWeight.bold,color: Color(0xff012a60),),),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(top: 8,left: 8),
//                   child:
//                   Text('${Volunteer_accept['available_time']} ',
//                       style: TextStyle(fontSize: 16,
//                         color: Color(0xff012a60),),
//                       maxLines: 3,
//                       overflow: TextOverflow.ellipsis),
//                 ),
//               ],
//             ),
//             Row(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.only(top: 10,left: 18),
//                   child: Text('gender:',style: TextStyle(fontSize: 15,
//                     fontWeight: FontWeight.bold,color: Color(0xff012a60),),),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(top: 8,left: 8),
//                   child:
//                   Text('${Volunteer_accept['gender']} ',
//                       style: TextStyle(fontSize: 16,
//                         color: Color(0xff012a60),),
//                       maxLines: 3,
//                       overflow: TextOverflow.ellipsis),
//                 ),
//               ],
//             ),
//             Row(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.only(top: 10,left: 18),
//                   child: Text('age:',style: TextStyle(fontSize: 15,
//                     fontWeight: FontWeight.bold,color: Color(0xff012a60),),),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(top: 8,left: 8),
//                   child:
//                   Text('${Volunteer_accept['age']} ',
//                       style: TextStyle(fontSize: 16,
//                         color: Color(0xff012a60),),
//                       maxLines: 3,
//                       overflow: TextOverflow.ellipsis),
//                 ),
//               ],
//             ),
//
//           ],
//         ),
//       ),
//     ),
//   ],
// );
// Widget  mey_build_for_poor(poor) =>Column(
//
//   children: [
//     Container(
//       decoration: BoxDecoration( borderRadius:BorderRadius.circular(40)),
//       child: FrostedGlassBox(
//         theWidth:345.0,
//         theHeight:230.0 ,
//         thechild: Column(
//           children: [
//             Row (
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.only(right:70,left: 0,top: 10,bottom: 8),
//                   child: Image.asset('assets/icons/user.png',width:40 ,height:40 ,),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(right: 100),
//                   child: Text('${poor['name']}',style: TextStyle(fontSize: 16,color: Color(0xff012a60),
//                       fontFamily: 'FontMain'),
//                   ),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(left:0),
//                   child: Icon(Icons.keyboard_control_rounded),
//                 ),
//
//
//                 // SizedBox(width: 2,),
//
//
//
//
//               ],
//             ),
//             Row(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.only(top: 8,left: 18),
//                   child: Text('phone :',style: TextStyle(fontSize: 15, fontFamily: 'FontMain',
//                     fontWeight: FontWeight.bold,color: Color(0xff012a60),),),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(top: 8,left: 8),
//                   child:
//                   Text('${poor['contact_information']}',
//                       style: TextStyle(fontSize: 16,
//                         color: Color(0xff012a60),),
//                       maxLines: 3,
//                       overflow: TextOverflow.ellipsis),
//                 ),
//               ],
//             ),
//
//             Row(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.only(top: 10,left: 18),
//                   child: Text(' status:',style: TextStyle(fontSize: 15, fontFamily: 'FontMain',
//                     fontWeight: FontWeight.bold,color: Color(0xff012a60),),),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(top: 8,left: 8),
//                   child:
//                   Text('${poor['status']} ',
//                       style: TextStyle(fontSize: 16,
//                         color: Color(0xff012a60),),
//                       maxLines: 3,
//                       overflow: TextOverflow.ellipsis),
//                 ),
//               ],
//             ),
//             Row(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.only(top: 10,left: 18),
//                   child: Text('Adress :',style: TextStyle(fontSize: 15,
//                       fontWeight: FontWeight.bold,color: Color(0xff012a60), fontFamily: 'FontMain'),),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(top: 8,left: 8),
//                   child:
//                   Text('${poor['Residence_address']} ',
//                       style: TextStyle(fontSize: 16,
//                         color: Color(0xff012a60),),
//                       maxLines: 3,
//                       overflow: TextOverflow.ellipsis),
//                 ),
//               ],
//             ),
//             Row(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.only(top: 10,left: 18),
//                   child: Text('gender:',style: TextStyle(fontSize: 15,
//                       fontWeight: FontWeight.bold,color: Color(0xff012a60), fontFamily: 'FontMain'),),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(top: 8,left: 8),
//                   child:
//                   Text('${poor['gender']} ',
//                       style: TextStyle(fontSize: 16,
//                         color: Color(0xff012a60),),
//                       maxLines: 3,
//                       overflow: TextOverflow.ellipsis),
//                 ),
//               ],
//             ),
//             Row(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.only(top: 10,left: 18),
//                   child: Text('age:',style: TextStyle(fontSize: 15,
//                       fontWeight: FontWeight.bold,color: Color(0xff012a60), fontFamily: 'FontMain'),),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(top: 8,left: 8),
//                   child:
//                   Text('${poor['age']} ',
//                       style: TextStyle(fontSize: 16,
//                         color: Color(0xff012a60),),
//                       maxLines: 3,
//                       overflow: TextOverflow.ellipsis),
//                 ),
//               ],
//             ),
//
//
//
//           ],
//         ),
//       ),
//     ),
//   ],
// );
// Widget  mey_build_for_Activities_accept(Activities_accept) =>Column(
//
//   children: [
//     Container(
//       decoration: BoxDecoration( borderRadius:BorderRadius.circular(40)),
//       child: FrostedGlassBox(
//         theWidth:345.0,
//         theHeight:260.0 ,
//         thechild: Column(
//           children: [
//             Row (
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.only(right:70,left: 0,top: 10,bottom: 8),
//                   child: Image.asset('assets/icons/user.png',width:40 ,height:40 ,),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(right: 100),
//                   child: Text('${Activities_accept['name']}',style: TextStyle(fontSize: 16,color: Color(0xff012a60),
//                       fontFamily: 'FontMain'),
//                   ),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(left:0),
//                   child: Icon(Icons.keyboard_control_rounded),
//                 ),
//
//
//                 // SizedBox(width: 2,),
//
//
//
//
//               ],
//             ),
//             Row(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.only(top: 8,left: 18),
//                   child: Text('email :',style: TextStyle(fontSize: 15, fontFamily: 'FontMain',
//                     fontWeight: FontWeight.bold,color: Color(0xff012a60),),),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(top: 8,left: 8),
//                   child:
//                   Text('${Activities_accept['email']}',
//                       style: TextStyle(fontSize: 16,
//                         color: Color(0xff012a60),),
//                       maxLines: 3,
//                       overflow: TextOverflow.ellipsis),
//                 ),
//               ],
//             ),
//
//             Row(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.only(top: 10,left: 18),
//                   child: Text('Skills :',style: TextStyle(fontSize: 15, fontFamily: 'FontMain',
//                     fontWeight: FontWeight.bold,color: Color(0xff012a60),),),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(top: 8,left: 8),
//                   child:
//                   Text('${Activities_accept['skills']} ',
//                       style: TextStyle(fontSize: 16,
//                         color: Color(0xff012a60),),
//                       maxLines: 3,
//                       overflow: TextOverflow.ellipsis),
//                 ),
//               ],
//             ),
//             Row(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.only(top: 10,left: 18),
//                   child: Text('place activity :',style: TextStyle(fontSize: 15,
//                       fontWeight: FontWeight.bold,color: Color(0xff012a60), fontFamily: 'FontMain'),),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(top: 8,left: 8),
//                   child:
//                   Text('${Activities_accept['place_activity']} ',
//                       style: TextStyle(fontSize: 16,
//                         color: Color(0xff012a60),),
//                       maxLines: 3,
//                       overflow: TextOverflow.ellipsis),
//                 ),
//               ],
//             ),
//             Row(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.only(top: 10,left: 18),
//                   child: Text('Activity time:',style: TextStyle(fontSize: 15,
//                       fontWeight: FontWeight.bold,color: Color(0xff012a60), fontFamily: 'FontMain'),),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(top: 8,left: 8),
//                   child:
//                   Text('${Activities_accept['available_time']} ',
//                       style: TextStyle(fontSize: 16,
//                         color: Color(0xff012a60),),
//                       maxLines: 3,
//                       overflow: TextOverflow.ellipsis),
//                 ),
//               ],
//             ),
//             Row(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.only(top: 10,left: 18),
//                   child: Text('gender :',style: TextStyle(fontSize: 15,
//                       fontWeight: FontWeight.bold,color: Color(0xff012a60), fontFamily: 'FontMain'),),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(top: 8,left: 8),
//                   child:
//                   Text('${Activities_accept['gender']} ',
//                       style: TextStyle(fontSize: 16,
//                         color: Color(0xff012a60),),
//                       maxLines: 3,
//                       overflow: TextOverflow.ellipsis),
//                 ),
//               ],
//             ),
//             Row(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.only(top: 10,left: 18),
//                   child: Text('age :',style: TextStyle(fontSize: 15,
//                     fontFamily: 'FontMain',
//                     fontWeight: FontWeight.bold,color: Color(0xff012a60),),),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(top: 8,left: 8),
//                   child:
//                   Text('${Activities_accept['age']} ',
//                       style: TextStyle(fontSize: 16,
//
//                         color: Color(0xff012a60),),
//                       maxLines: 3,
//                       overflow: TextOverflow.ellipsis),
//                 ),
//               ],
//             ),
//
//           ],
//         ),
//       ),
//     ),
//   ],
// );
// Widget  mey_build_for_Material(Material) =>Column(
//
//   children: [
//     Container(
//       decoration: BoxDecoration( borderRadius:BorderRadius.circular(40)),
//       child: FrostedGlassBox(
//         theWidth:345.0,
//         theHeight:160.0 ,
//         thechild: Column(
//           children: [
//             Padding(
//               padding: const EdgeInsets.only(top: 10),
//               child: Row (
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//                   Padding(
//                     padding: const EdgeInsets.only(right: 30),
//                     child: Image.asset('assets/icons/user.png',width:50 ,height:50 ,),
//                   ),
//                   // SizedBox(width: 2,),
//                   Padding(
//                     padding: const EdgeInsets.only(right: 25),
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Text("${Material['name']} ", style: TextStyle(
//                           fontFamily: "FontMain",
//                           fontSize: 15,
//                           fontWeight: FontWeight.bold,
//                           color:
//                           Color(0xff012a60),
//                         ),
//                           maxLines: 2,
//                           overflow: TextOverflow.ellipsis,),
//                         SizedBox(height: 10,),
//
//
//
//
//
//
//
//                       ],
//                     ),
//                   ),
//                   SizedBox(width: 8),
//                   InkWell(
//                     child: Icon(Icons.keyboard_control,color:  Color(0xff012a60),size: 30,),
//                     onTap: (){
//
//                     },
//                   ),
//
//
//
//
//                 ],
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.only( left: 28,top: 6),
//               child: Row(
//                // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//                   Text("Email", style: TextStyle(
//                     fontFamily: "FontMain",
//                     fontSize: 15,
//                     fontWeight: FontWeight.bold,
//                     color:
//                     Color(0xff012a60),
//                   ),
//                     maxLines: 2,
//                     overflow: TextOverflow.ellipsis,),
//                   SizedBox(width: 15,),
//                   Text("${Material['email']}", style: TextStyle(
//                     fontFamily: "FontMain",
//                     fontSize: 15,
//                     fontWeight: FontWeight.bold,
//                     color:
//                     Color(0xff012a60),
//                   ),
//                     maxLines: 2,
//                     overflow: TextOverflow.ellipsis,),
//                 ],
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.only( left: 28,top: 6),
//               child: Row(
//                 // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//                   Text("phone:", style: TextStyle(
//                     fontFamily: "FontMain",
//                     fontSize: 15,
//                     fontWeight: FontWeight.bold,
//                     color:
//                     Color(0xff012a60),
//                   ),
//                     maxLines: 2,
//                     overflow: TextOverflow.ellipsis,),
//                   SizedBox(width: 15,),
//                   Text("${Material['phone']}", style: TextStyle(
//                     fontFamily: "FontMain",
//                     fontSize: 15,
//                     fontWeight: FontWeight.bold,
//                     color:
//                     Color(0xff012a60),
//                   ),
//                     maxLines: 2,
//                     overflow: TextOverflow.ellipsis,),
//                 ],
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.only( left: 28,top: 6),
//               child: Row(
//                 // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//                   Text("address", style: TextStyle(
//                     fontFamily: "FontMain",
//                     fontSize: 15,
//                     fontWeight: FontWeight.bold,
//                     color:
//                     Color(0xff012a60),
//                   ),
//                     maxLines: 2,
//                     overflow: TextOverflow.ellipsis,),
//                   SizedBox(width: 15,),
//                   Text("${Material['address']}", style: TextStyle(
//                     fontFamily: "FontMain",
//                     fontSize: 15,
//                     fontWeight: FontWeight.bold,
//                     color:
//                     Color(0xff012a60),
//                   ),
//                     maxLines: 2,
//                     overflow: TextOverflow.ellipsis,),
//                 ],
//               ),
//             ),
//             /*
//             Padding(
//               padding: const EdgeInsets.all(20.0),
//               child: InkWell(
//                 child: Container(
//                   padding: EdgeInsets.all(12),
//                   decoration: BoxDecoration(
//                     borderRadius:  BorderRadius.circular(12.0),
//                     gradient: LinearGradient(
//                       colors: [
//                         /*Color(0xffd4a490),
//                                                     Color(0xffe4a88e),
//                                                     Color(0xffff9d80),
//                                                     Color(0xffff9d80),*/
//                         Color(0xff012a60),
//                         // Color(0xff033268),
//                         Color(0xff0c457a),
//                         Color(0xff33648f),
//                       ],
//                       begin: Alignment.topCenter,
//                       end: Alignment.bottomCenter,
//                     ) ,
//
//
//
//                   ),
//                   width: 180,
//                   height: 53.0,
//                   child:
//                   Center(
//                     child: Text(
//                       'Delete',
//                       style: TextStyle(
//                           fontSize: 16,
//                           // color: Color(0xff0d3745) ,
//                           color: Colors.white,
//                           fontFamily: 'FontMain'
//
//                       ),
//                     ),
//                   ),
//
//                 ),
//                 onTap: (){
//
//                   DioHelper.postData(url: 'delete_material',
//                       qury: {
//                         'id':Material['id']
//                       }
//                   ).then((value)  {
//                     print('88888888888888880000000000000000000000000008888888888888888888888888888');
//                     print('888888888888888888888888888888888888888888888888888888888888888888888');
//
//
//
//                   }
//                   ).catchError((erorr) {
//                     print(erorr.toString());
//                   });
//                 },
//               ),
//             ),
//
//
//              */
//
//           ],
//         ),
//       ),
//     ),
//   ],
// );
// Widget  my_build_for_all_admain(all_admain)=>Column(
//
//   children: [
//     Container(
//       decoration: BoxDecoration( borderRadius:BorderRadius.circular(40)),
//       child: FrostedGlassBox(
//         theWidth:330,
//         theHeight:96.0 ,
//         thechild: Row (
//           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//           children: [
//             Padding(
//               padding: const EdgeInsets.only(right:28),
//               child: Image.asset('assets/icons/user.png',width:50 ,height:50 ,),
//             ),
//             // SizedBox(width: 2,),
//             Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Text("${all_admain['email']} ", style: TextStyle(
//                   fontFamily: "FontMain",
//                   fontSize: 15,
//                   fontWeight: FontWeight.bold,
//                   color:
//                   Color(0xff012a60),
//                 ),
//                   maxLines: 2,
//                   overflow: TextOverflow.ellipsis,),
//                 SizedBox(height: 10,),
//
//
//
//
//
//
//               ],
//             ),
//             SizedBox(width: 8),
//             InkWell(
//               child: Icon(Icons.keyboard_control,color:  Color(0xff012a60),size: 30,),
//               onTap: (){
//
//               },
//             ),
//
//
//
//
//           ],
//         ),
//       ),
//     ),
//   ],
// );
// Widget  my_build_Post_requst(Post_requst)=>Column(
//   children: [
//     Container(
//       decoration: BoxDecoration( borderRadius:BorderRadius.circular(40)),
//       child: FrostedGlassBox(
//         theWidth:331.0,
//         theHeight:222.0 ,
//         thechild: Column(
//           children: [
//             Row (
//               //  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.all(18.0),
//                   child: Image.asset('assets/icons/user.png',width:40 ,height:40 ,),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 19),
//                   child: Text('Anonymous person ',style: TextStyle(fontSize: 16,color: Color(0xff012a60),
//                       fontFamily: 'FontMain'),
//                   ),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(left: 30),
//                   child: Icon(Icons.keyboard_control_rounded),
//                 ),
//
//
//                 // SizedBox(width: 2,),
//
//
//
//
//               ],
//             ),
//             Row(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.only(top: 8,left: 18),
//                   child: Text('Need:',style: TextStyle(fontSize: 15,
//                     fontWeight: FontWeight.bold,color: Color(0xff012a60),),),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(top: 8,left: 8),
//                   child:
//                   Text('${Post_requst['need']}',style: TextStyle(fontSize: 13,
//                     color: Color(0xff012a60),),
//                       maxLines: 3,
//                       overflow: TextOverflow.ellipsis),
//                 ),
//               ],
//             ),
//
//             Row(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.only(top: 12,left: 18),
//                   child: Text('phone',style: TextStyle(fontSize: 15,
//                     fontWeight: FontWeight.bold,color: Color(0xff012a60),),),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(top: 8,left: 8),
//                   child:
//                   Text('${Post_requst['contact_information']} ',style: TextStyle(fontSize: 13,
//                     color: Color(0xff012a60),),
//                       maxLines: 3,
//                       overflow: TextOverflow.ellipsis),
//                 ),
//               ],
//             ),
//             Padding(
//               padding: const EdgeInsets.only(top: 30),
//               child: Container(
//                 width:120,
//                 height: 45.0,
//                 child: MaterialButton(
//                   child: Text(
//                     ' Agree',
//                     style: TextStyle(
//                         color: Color(0xff012a60),
//                         fontSize: 18,
//                         fontFamily: 'FontMain'
//
//                     ),
//
//                   ),
//                   onPressed: (){
//
//
//
//
//                     DioHelper.getData(url: 'agree_post',
//                     qury: {
//                       'id':'${Post_requst['id']}'
//                     }).then((value){
//
//                       print(" helo admain");
//                       print(value.data);
//
//
//                       print(" helo admain");
//
//                     }
//                     ).catchError((erorr){print(erorr.toString());});
//
//
//
//
//
//
//
//
//
//
//
//
//                   },
//                   ),
//                 decoration: BoxDecoration(
//                   borderRadius:  BorderRadius.circular(10.0),
//                   gradient: LinearGradient(
//                     colors: [
//                       Color(0xffd4a490),
//                       Color(0xffe4a88e),
//
//                     ],
//                     begin: Alignment.topCenter,
//                     end: Alignment.bottomCenter,
//                   ),
//
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     ),
//   ],
// );
// Widget  my_build_for_Deleted_Sponsors(Deleted_Sponsors) =>Column(
//   children: [
//     Container(
//       decoration: BoxDecoration( borderRadius:BorderRadius.circular(40)),
//       child: FrostedGlassBox(
//         theWidth:329.0,
//         theHeight:158.0 ,
//         thechild: Column(
//           children: [
//             Padding(
//               padding: const EdgeInsets.only(top: 10),
//               child: Row (
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//                   Padding(
//                     padding: const EdgeInsets.only(right: 30),
//                     child: Image.asset('assets/icons/user.png',width:50 ,height:50 ,),
//                   ),
//                   // SizedBox(width: 2,),
//                   Padding(
//                     padding: const EdgeInsets.only(right: 25),
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Text("${Deleted_Sponsors['name']} ", style: TextStyle(
//                           fontFamily: "FontMain",
//                           fontSize: 15,
//                           fontWeight: FontWeight.bold,
//                           color:
//                           Color(0xff012a60),
//                         ),
//                           maxLines: 2,
//                           overflow: TextOverflow.ellipsis,),
//                         SizedBox(height: 10,),
//
//
//
//
//
//
//
//                       ],
//                     ),
//                   ),
//                   SizedBox(width: 8),
//                   InkWell(
//                     child: Icon(Icons.keyboard_control,color:  Color(0xff012a60),size: 30,),
//                     onTap: (){
//
//                     },
//                   ),
//
//
//
//
//                 ],
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.only( left: 28,top: 6),
//               child: Row(
//                 // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//                   Text("Email", style: TextStyle(
//                     fontFamily: "FontMain",
//                     fontSize: 15,
//                     fontWeight: FontWeight.bold,
//                     color:
//                     Color(0xff012a60),
//                   ),
//                     maxLines: 2,
//                     overflow: TextOverflow.ellipsis,),
//                   SizedBox(width: 15,),
//                   Text("${Deleted_Sponsors['email']}", style: TextStyle(
//                     fontFamily: "FontMain",
//                     fontSize: 15,
//                     fontWeight: FontWeight.bold,
//                     color:
//                     Color(0xff012a60),
//                   ),
//                     maxLines: 2,
//                     overflow: TextOverflow.ellipsis,),
//                 ],
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.only( left: 28,top: 6),
//               child: Row(
//                 // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//                   Text("phone:", style: TextStyle(
//                     fontFamily: "FontMain",
//                     fontSize: 15,
//                     fontWeight: FontWeight.bold,
//                     color:
//                     Color(0xff012a60),
//                   ),
//                     maxLines: 2,
//                     overflow: TextOverflow.ellipsis,),
//                   SizedBox(width: 15,),
//                   Text("${Deleted_Sponsors['phone']}", style: TextStyle(
//                     fontFamily: "FontMain",
//                     fontSize: 15,
//                     fontWeight: FontWeight.bold,
//                     color:
//                     Color(0xff012a60),
//                   ),
//                     maxLines: 2,
//                     overflow: TextOverflow.ellipsis,),
//                 ],
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.only( left: 28,top: 6),
//               child: Row(
//                 // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//                   Text("address", style: TextStyle(
//                     fontFamily: "FontMain",
//                     fontSize: 15,
//                     fontWeight: FontWeight.bold,
//                     color:
//                     Color(0xff012a60),
//                   ),
//                     maxLines: 2,
//                     overflow: TextOverflow.ellipsis,),
//                   SizedBox(width: 15,),
//                   Text("${Deleted_Sponsors['address']}", style: TextStyle(
//                     fontFamily: "FontMain",
//                     fontSize: 15,
//                     fontWeight: FontWeight.bold,
//                     color:
//                     Color(0xff012a60),
//                   ),
//                     maxLines: 2,
//                     overflow: TextOverflow.ellipsis,),
//                 ],
//               ),
//             ),
//             /*
//             Padding(
//               padding: const EdgeInsets.all(20.0),
//               child: InkWell(
//                 child: Container(
//                   padding: EdgeInsets.all(12),
//                   decoration: BoxDecoration(
//                     borderRadius:  BorderRadius.circular(12.0),
//                     gradient: LinearGradient(
//                       colors: [
//                         /*Color(0xffd4a490),
//                                                     Color(0xffe4a88e),
//                                                     Color(0xffff9d80),
//                                                     Color(0xffff9d80),*/
//                         Color(0xff012a60),
//                         // Color(0xff033268),
//                         Color(0xff0c457a),
//                         Color(0xff33648f),
//                       ],
//                       begin: Alignment.topCenter,
//                       end: Alignment.bottomCenter,
//                     ) ,
//
//
//
//                   ),
//                   width: 180,
//                   height: 53.0,
//                   child:
//                   Center(
//                     child: Text(
//                       'Delete',
//                       style: TextStyle(
//                           fontSize: 16,
//                           // color: Color(0xff0d3745) ,
//                           color: Colors.white,
//                           fontFamily: 'FontMain'
//
//                       ),
//                     ),
//                   ),
//
//                 ),
//                 onTap: (){
//
//                   DioHelper.postData(url: 'delete_material',
//                       qury: {
//                         'id':Material['id']
//                       }
//                   ).then((value)  {
//                     print('88888888888888880000000000000000000000000008888888888888888888888888888');
//                     print('888888888888888888888888888888888888888888888888888888888888888888888');
//
//
//
//                   }
//                   ).catchError((erorr) {
//                     print(erorr.toString());
//                   });
//                 },
//               ),
//             ),
//
//
//              */
//
//           ],
//         ),
//       ),
//     ),
//   ],
// );
// Widget  my_build_Post_Aceept(Post_Aceept)=>Column(
//
//   children: [
//     Container(
//       decoration: BoxDecoration( borderRadius:BorderRadius.circular(40)),
//       child: FrostedGlassBox(
//         theWidth:331.0,
//         theHeight:177.0 ,
//         thechild: Column(
//           children: [
//             Row (
//               //  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.all(18.0),
//                   child: Image.asset('assets/icons/user.png',width:40 ,height:40 ,),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 19),
//                   child: Text('Anonymous person ',style: TextStyle(fontSize: 16,color: Color(0xff012a60),
//                       fontFamily: 'FontMain'),
//                   ),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(left: 30),
//                   child: Icon(Icons.keyboard_control_rounded),
//                 ),
//
//
//                 // SizedBox(width: 2,),
//
//
//
//
//               ],
//             ),
//             Row(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.only(top: 8,left: 18),
//                   child: Text('Need:',style: TextStyle(fontSize: 15,
//                     fontWeight: FontWeight.bold,color: Color(0xff012a60),),),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(top: 8,left: 8),
//                   child:
//                   Text('${Post_Aceept['need']}',style: TextStyle(fontSize: 13,
//                     color: Color(0xff012a60),),
//                       maxLines: 3,
//                       overflow: TextOverflow.ellipsis),
//                 ),
//               ],
//             ),
//             SizedBox(height: 10,),
//             Row(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.only(top: 12,left: 18),
//                   child: Text('phone',style: TextStyle(fontSize: 15,
//                     fontWeight: FontWeight.bold,color: Color(0xff012a60),),),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(top: 8,left: 8),
//                   child:
//                   Text('${Post_Aceept['contact_information']} ',style: TextStyle(fontSize: 13,
//                     color: Color(0xff012a60),),
//                       maxLines: 3,
//                       overflow: TextOverflow.ellipsis),
//                 ),
//               ],
//             ),
//
//           ],
//         ),
//       ),
//     ),
//   ],
// );
// ////////////////////////////////////////////volunteerRequst//////////////////////////
// Widget  my_build_ViewVounteerRequests_1_(ViewVounteerRequests_1_) =>Column(
//
//   children: [
//     Container(
//       decoration: BoxDecoration( borderRadius:BorderRadius.circular(40)),
//       child: FrostedGlassBox(
//         theWidth:370.0,
//         theHeight:310.0 ,
//         thechild: Column(
//           children: [
//             Row (
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.only(right:70,left: 0,top: 10,bottom: 8),
//                   child: Image.asset('assets/icons/user.png',width:40 ,height:40 ,),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(right: 100),
//                   child: Text('${ViewVounteerRequests_1_['name']}',style: TextStyle(fontSize: 16,color: Color(0xff012a60),
//                       fontFamily: 'FontMain'),
//                   ),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(left:0),
//                   child: Icon(Icons.keyboard_control_rounded),
//                 ),
//
//
//                 // SizedBox(width: 2,),
//
//
//
//
//               ],
//             ),
//             Row(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.only(top: 8,left: 18),
//                   child: Text('email :',style: TextStyle(fontSize: 15, fontFamily: 'FontMain',
//                     fontWeight: FontWeight.bold,color: Color(0xff012a60),),),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(top: 8,left: 8),
//                   child:
//                   Text('${ViewVounteerRequests_1_['email']}',
//                       style: TextStyle(fontSize: 16,
//                     color: Color(0xff012a60),),
//                       maxLines: 3,
//                       overflow: TextOverflow.ellipsis),
//                 ),
//               ],
//             ),
//
//             Row(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.only(top: 10,left: 18),
//                   child: Text('Skills :',style: TextStyle(fontSize: 15, fontFamily: 'FontMain',
//                     fontWeight: FontWeight.bold,color: Color(0xff012a60),),),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(top: 8,left: 8),
//                   child:
//                   Text('${ViewVounteerRequests_1_['skills']} ',
//                       style: TextStyle(fontSize: 16,
//                     color: Color(0xff012a60),),
//                       maxLines: 3,
//                       overflow: TextOverflow.ellipsis),
//                 ),
//               ],
//             ),
//             Row(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.only(top: 10,left: 18),
//                   child: Text('Adress :',style: TextStyle(fontSize: 15,
//                     fontWeight: FontWeight.bold,color: Color(0xff012a60), fontFamily: 'FontMain'),),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(top: 8,left: 8),
//                   child:
//                   Text('${ViewVounteerRequests_1_['place_of_origin']} ',
//                       style: TextStyle(fontSize: 16,
//                         color: Color(0xff012a60),),
//                       maxLines: 3,
//                       overflow: TextOverflow.ellipsis),
//                 ),
//               ],
//             ),
//             Row(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.only(top: 10,left: 18),
//                   child: Text('available time :',style: TextStyle(fontSize: 15,
//                     fontWeight: FontWeight.bold,color: Color(0xff012a60), fontFamily: 'FontMain'),),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(top: 8,left: 8),
//                   child:
//                   Text('${ViewVounteerRequests_1_['available_time']} ',
//                       style: TextStyle(fontSize: 16,
//                         color: Color(0xff012a60),),
//                       maxLines: 3,
//                       overflow: TextOverflow.ellipsis),
//                 ),
//               ],
//             ),
//             Row(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.only(top: 10,left: 18),
//                   child: Text('gender :',style: TextStyle(fontSize: 15,
//                     fontWeight: FontWeight.bold,color: Color(0xff012a60), fontFamily: 'FontMain'),),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(top: 8,left: 8),
//                   child:
//                   Text('${ViewVounteerRequests_1_['gender']} ',
//                       style: TextStyle(fontSize: 16,
//                         color: Color(0xff012a60),),
//                       maxLines: 3,
//                       overflow: TextOverflow.ellipsis),
//                 ),
//               ],
//             ),
//             Row(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.only(top: 10,left: 18),
//                   child: Text('age :',style: TextStyle(fontSize: 15,
//                     fontFamily: 'FontMain',
//                     fontWeight: FontWeight.bold,color: Color(0xff012a60),),),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(top: 8,left: 8),
//                   child:
//                   Text('${ViewVounteerRequests_1_['age']} ',
//                       style: TextStyle(fontSize: 16,
//
//                         color: Color(0xff012a60),),
//                       maxLines: 3,
//                       overflow: TextOverflow.ellipsis),
//                 ),
//               ],
//             ),
//             Padding(
//               padding: const EdgeInsets.only(top: 12,bottom: 8),
//               child: Container(
//                 width:150,
//                 height: 45.0,
//                 child: MaterialButton(
//                   child: Text(
//                     ' Agree',
//                     style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 18,
//                         fontFamily: 'FontMain'
//
//                     ),
//
//                   ),
//                   onPressed: (){
//                     DioHelper.getData(url: 'agree/${ViewVounteerRequests_1_['id']}  ',
//                        ).then((value){
//
//                       print(" helo admain");
//                       print(value.data);
//
//
//                       print(" helo admain");
//
//                     }
//                     ).catchError((erorr){print(erorr.toString());});
//
//
//
//
//
//
//
//
//
//
//
//
//                   },
//                 ),
//                 decoration: BoxDecoration(
//                   borderRadius:  BorderRadius.circular(10.0),
//             color:  Color(0xff012a60)
//
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     ),
//   ],
// );
// Widget  my_build_ViewVounteerRequests_2_(ViewVounteerRequests_2_) =>Column(
//
//   children: [
//     Container(
//       decoration: BoxDecoration( borderRadius:BorderRadius.circular(40)),
//       child: FrostedGlassBox(
//         theWidth:370.0,
//         theHeight:310.0 ,
//         thechild: Column(
//           children: [
//             Row (
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.only(right:70,left: 0,top: 10,bottom: 8),
//                   child: Image.asset('assets/icons/user.png',width:40 ,height:40 ,),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(right: 100),
//                   child: Text('${ViewVounteerRequests_2_['name']}',style: TextStyle(fontSize: 16,color: Color(0xff012a60),
//                       fontFamily: 'FontMain'),
//                   ),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(left:0),
//                   child: Icon(Icons.keyboard_control_rounded),
//                 ),
//
//
//                 // SizedBox(width: 2,),
//
//
//
//
//               ],
//             ),
//             Row(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.only(top: 8,left: 18),
//                   child: Text('email :',style: TextStyle(fontSize: 15, fontFamily: 'FontMain',
//                     fontWeight: FontWeight.bold,color: Color(0xff012a60),),),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(top: 8,left: 8),
//                   child:
//                   Text('${ViewVounteerRequests_2_['email']}',
//                       style: TextStyle(fontSize: 16,
//                         color: Color(0xff012a60),),
//                       maxLines: 3,
//                       overflow: TextOverflow.ellipsis),
//                 ),
//               ],
//             ),
//
//             Row(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.only(top: 10,left: 18),
//                   child: Text('Skills :',style: TextStyle(fontSize: 15, fontFamily: 'FontMain',
//                     fontWeight: FontWeight.bold,color: Color(0xff012a60),),),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(top: 8,left: 8),
//                   child:
//                   Text('${ViewVounteerRequests_2_['skills']} ',
//                       style: TextStyle(fontSize: 16,
//                         color: Color(0xff012a60),),
//                       maxLines: 3,
//                       overflow: TextOverflow.ellipsis),
//                 ),
//               ],
//             ),
//             Row(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.only(top: 10,left: 18),
//                   child: Text('Adress :',style: TextStyle(fontSize: 15,
//                       fontWeight: FontWeight.bold,color: Color(0xff012a60), fontFamily: 'FontMain'),),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(top: 8,left: 8),
//                   child:
//                   Text('${ViewVounteerRequests_2_['place_of_origin']} ',
//                       style: TextStyle(fontSize: 16,
//                         color: Color(0xff012a60),),
//                       maxLines: 3,
//                       overflow: TextOverflow.ellipsis),
//                 ),
//               ],
//             ),
//             Row(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.only(top: 10,left: 18),
//                   child: Text('available time :',style: TextStyle(fontSize: 15,
//                       fontWeight: FontWeight.bold,color: Color(0xff012a60), fontFamily: 'FontMain'),),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(top: 8,left: 8),
//                   child:
//                   Text('${ViewVounteerRequests_2_['available_time']} ',
//                       style: TextStyle(fontSize: 16,
//                         color: Color(0xff012a60),),
//                       maxLines: 3,
//                       overflow: TextOverflow.ellipsis),
//                 ),
//               ],
//             ),
//             Row(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.only(top: 10,left: 18),
//                   child: Text('gender :',style: TextStyle(fontSize: 15,
//                       fontWeight: FontWeight.bold,color: Color(0xff012a60), fontFamily: 'FontMain'),),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(top: 8,left: 8),
//                   child:
//                   Text('${ViewVounteerRequests_2_['gender']} ',
//                       style: TextStyle(fontSize: 16,
//                         color: Color(0xff012a60),),
//                       maxLines: 3,
//                       overflow: TextOverflow.ellipsis),
//                 ),
//               ],
//             ),
//             Row(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.only(top: 10,left: 18),
//                   child: Text('age :',style: TextStyle(fontSize: 15,
//                     fontFamily: 'FontMain',
//                     fontWeight: FontWeight.bold,color: Color(0xff012a60),),),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(top: 8,left: 8),
//                   child:
//                   Text('${ViewVounteerRequests_2_['age']} ',
//                       style: TextStyle(fontSize: 16,
//
//                         color: Color(0xff012a60),),
//                       maxLines: 3,
//                       overflow: TextOverflow.ellipsis),
//                 ),
//               ],
//             ),
//             Padding(
//               padding: const EdgeInsets.only(top: 12,bottom: 8),
//               child: Container(
//                 width:150,
//                 height: 45.0,
//                 child: MaterialButton(
//                   child: Text(
//                     ' Agree',
//                     style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 18,
//                         fontFamily: 'FontMain'
//
//                     ),
//
//                   ),
//                   onPressed: (){
//                     DioHelper.getData(url: 'agree/${ViewVounteerRequests_2_['id']}  ',
//                     ).then((value){
//
//                       print(" helo admain");
//                       print(value.data);
//
//
//                       print(" helo admain");
//
//                     }
//                     ).catchError((erorr){print(erorr.toString());});
//
//
//
//
//
//
//
//
//
//
//
//
//                   },
//                 ),
//                 decoration: BoxDecoration(
//                     borderRadius:  BorderRadius.circular(10.0),
//                     color:  Color(0xff012a60)
//
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     ),
//   ],
// );
// Widget  my_build_ViewVounteerRequests_3_(ViewVounteerRequests_3_) =>Column(children: [
//   Container(
//     decoration: BoxDecoration( borderRadius:BorderRadius.circular(40)),
//     child: FrostedGlassBox(
//       theWidth:370.0,
//       theHeight:310.0 ,
//       thechild: Column(
//         children: [
//           Row (
//             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//             children: [
//               Padding(
//                 padding: const EdgeInsets.only(right:70,left: 0,top: 10,bottom: 8),
//                 child: Image.asset('assets/icons/user.png',width:40 ,height:40 ,),
//               ),
//               Padding(
//                 padding: const EdgeInsets.only(right: 100),
//                 child: Text('${ViewVounteerRequests_3_['name']}',style: TextStyle(fontSize: 16,color: Color(0xff012a60),
//                     fontFamily: 'FontMain'),
//                 ),
//               ),
//               Padding(
//                 padding: const EdgeInsets.only(left:0),
//                 child: Icon(Icons.keyboard_control_rounded),
//               ),
//
//
//               // SizedBox(width: 2,),
//
//
//
//
//             ],
//           ),
//           Row(
//             children: [
//               Padding(
//                 padding: const EdgeInsets.only(top: 8,left: 18),
//                 child: Text('email :',style: TextStyle(fontSize: 15, fontFamily: 'FontMain',
//                   fontWeight: FontWeight.bold,color: Color(0xff012a60),),),
//               ),
//               Padding(
//                 padding: const EdgeInsets.only(top: 8,left: 8),
//                 child:
//                 Text('${ViewVounteerRequests_3_['email']}',
//                     style: TextStyle(fontSize: 16,
//                       color: Color(0xff012a60),),
//                     maxLines: 3,
//                     overflow: TextOverflow.ellipsis),
//               ),
//             ],
//           ),
//
//           Row(
//             children: [
//               Padding(
//                 padding: const EdgeInsets.only(top: 10,left: 18),
//                 child: Text('Skills :',style: TextStyle(fontSize: 15, fontFamily: 'FontMain',
//                   fontWeight: FontWeight.bold,color: Color(0xff012a60),),),
//               ),
//               Padding(
//                 padding: const EdgeInsets.only(top: 8,left: 8),
//                 child:
//                 Text('${ViewVounteerRequests_3_['skills']} ',
//                     style: TextStyle(fontSize: 16,
//                       color: Color(0xff012a60),),
//                     maxLines: 3,
//                     overflow: TextOverflow.ellipsis),
//               ),
//             ],
//           ),
//           Row(
//             children: [
//               Padding(
//                 padding: const EdgeInsets.only(top: 10,left: 18),
//                 child: Text('Adress :',style: TextStyle(fontSize: 15,
//                     fontWeight: FontWeight.bold,color: Color(0xff012a60), fontFamily: 'FontMain'),),
//               ),
//               Padding(
//                 padding: const EdgeInsets.only(top: 8,left: 8),
//                 child:
//                 Text('${ViewVounteerRequests_3_['place_of_origin']} ',
//                     style: TextStyle(fontSize: 16,
//                       color: Color(0xff012a60),),
//                     maxLines: 3,
//                     overflow: TextOverflow.ellipsis),
//               ),
//             ],
//           ),
//           Row(
//             children: [
//               Padding(
//                 padding: const EdgeInsets.only(top: 10,left: 18),
//                 child: Text('available time :',style: TextStyle(fontSize: 15,
//                     fontWeight: FontWeight.bold,color: Color(0xff012a60), fontFamily: 'FontMain'),),
//               ),
//               Padding(
//                 padding: const EdgeInsets.only(top: 8,left: 8),
//                 child:
//                 Text('${ViewVounteerRequests_3_['available_time']} ',
//                     style: TextStyle(fontSize: 16,
//                       color: Color(0xff012a60),),
//                     maxLines: 3,
//                     overflow: TextOverflow.ellipsis),
//               ),
//             ],
//           ),
//           Row(
//             children: [
//               Padding(
//                 padding: const EdgeInsets.only(top: 10,left: 18),
//                 child: Text('gender :',style: TextStyle(fontSize: 15,
//                     fontWeight: FontWeight.bold,color: Color(0xff012a60), fontFamily: 'FontMain'),),
//               ),
//               Padding(
//                 padding: const EdgeInsets.only(top: 8,left: 8),
//                 child:
//                 Text('${ViewVounteerRequests_3_['gender']} ',
//                     style: TextStyle(fontSize: 16,
//                       color: Color(0xff012a60),),
//                     maxLines: 3,
//                     overflow: TextOverflow.ellipsis),
//               ),
//             ],
//           ),
//           Row(
//             children: [
//               Padding(
//                 padding: const EdgeInsets.only(top: 10,left: 18),
//                 child: Text('age :',style: TextStyle(fontSize: 15,
//                   fontFamily: 'FontMain',
//                   fontWeight: FontWeight.bold,color: Color(0xff012a60),),),
//               ),
//               Padding(
//                 padding: const EdgeInsets.only(top: 8,left: 8),
//                 child:
//                 Text('${ViewVounteerRequests_3_['age']} ',
//                     style: TextStyle(fontSize: 16,
//
//                       color: Color(0xff012a60),),
//                     maxLines: 3,
//                     overflow: TextOverflow.ellipsis),
//               ),
//             ],
//           ),
//           Padding(
//             padding: const EdgeInsets.only(top: 12,bottom: 8),
//             child: Container(
//               width:150,
//               height: 45.0,
//               child: MaterialButton(
//                 child: Text(
//                   ' Agree',
//                   style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 18,
//                       fontFamily: 'FontMain'
//
//                   ),
//
//                 ),
//                 onPressed: (){
//                   DioHelper.getData(url: 'agree/${ViewVounteerRequests_3_['id']}  ',
//                   ).then((value){
//
//                     print(" helo admain");
//                     print(value.data);
//
//
//                     print(" helo admain");
//
//                   }
//                   ).catchError((erorr){print(erorr.toString());});
//
//
//
//
//
//
//
//
//
//
//
//
//                 },
//               ),
//               decoration: BoxDecoration(
//                   borderRadius:  BorderRadius.circular(10.0),
//                   color:  Color(0xff012a60)
//
//               ),
//             ),
//           ),
//         ],
//       ),
//     ),
//   ),
//   ],
// );
// Widget  my_build_ViewVounteerRequests_4_(ViewVounteerRequests_4_) =>Column(
//
//   children: [
//     Container(
//       decoration: BoxDecoration( borderRadius:BorderRadius.circular(40)),
//       child: FrostedGlassBox(
//         theWidth:370.0,
//         theHeight:350.0 ,
//         thechild: Column(
//           children: [
//             Row (
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.only(right:70,left: 0,top: 10,bottom: 8),
//                   child: Image.asset('assets/icons/user.png',width:40 ,height:40 ,),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(right: 100),
//                   child: Text('${ViewVounteerRequests_4_['name']}',style: TextStyle(fontSize: 16,color: Color(0xff012a60),
//                       fontFamily: 'FontMain'),
//                   ),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(left:0),
//                   child: Icon(Icons.keyboard_control_rounded),
//                 ),
//
//
//                 // SizedBox(width: 2,),
//
//
//
//
//               ],
//             ),
//             Row(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.only(top: 8,left: 18),
//                   child: Text('email :',style: TextStyle(fontSize: 15, fontFamily: 'FontMain',
//                     fontWeight: FontWeight.bold,color: Color(0xff012a60),),),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(top: 8,left: 8),
//                   child:
//                   Text('${ViewVounteerRequests_4_['email']}',
//                       style: TextStyle(fontSize: 16,
//                         color: Color(0xff012a60),),
//                       maxLines: 3,
//                       overflow: TextOverflow.ellipsis),
//                 ),
//               ],
//             ),
//
//             Row(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.only(top: 10,left: 18),
//                   child: Text('Skills :',style: TextStyle(fontSize: 15, fontFamily: 'FontMain',
//                     fontWeight: FontWeight.bold,color: Color(0xff012a60),),),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(top: 8,left: 8),
//                   child:
//                   Text('${ViewVounteerRequests_4_['skills']} ',
//                       style: TextStyle(fontSize: 16,
//                         color: Color(0xff012a60),),
//                       maxLines: 3,
//                       overflow: TextOverflow.ellipsis),
//                 ),
//               ],
//             ),
//             Row(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.only(top: 10,left: 18),
//                   child: Text('Adress :',style: TextStyle(fontSize: 15,
//                       fontWeight: FontWeight.bold,color: Color(0xff012a60), fontFamily: 'FontMain'),),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(top: 8,left: 8),
//                   child:
//                   Text('${ViewVounteerRequests_4_['place_of_origin']} ',
//                       style: TextStyle(fontSize: 16,
//                         color: Color(0xff012a60),),
//                       maxLines: 3,
//                       overflow: TextOverflow.ellipsis),
//                 ),
//               ],
//             ),
//             Row(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.only(top: 10,left: 18),
//                   child: Text('available time :',style: TextStyle(fontSize: 15,
//                       fontWeight: FontWeight.bold,color: Color(0xff012a60), fontFamily: 'FontMain'),),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(top: 8,left: 8),
//                   child:
//                   Text('${ViewVounteerRequests_4_['available_time']} ',
//                       style: TextStyle(fontSize: 16,
//                         color: Color(0xff012a60),),
//                       maxLines: 3,
//                       overflow: TextOverflow.ellipsis),
//                 ),
//               ],
//             ),
//             Row(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.only(top: 10,left: 18),
//                   child: Text('gender :',style: TextStyle(fontSize: 15,
//                       fontWeight: FontWeight.bold,color: Color(0xff012a60), fontFamily: 'FontMain'),),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(top: 8,left: 8),
//                   child:
//                   Text('${ViewVounteerRequests_4_['gender']} ',
//                       style: TextStyle(fontSize: 16,
//                         color: Color(0xff012a60),),
//                       maxLines: 3,
//                       overflow: TextOverflow.ellipsis),
//                 ),
//               ],
//             ),
//             Row(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.only(top: 10,left: 18),
//                   child: Text('age :',style: TextStyle(fontSize: 15,
//                     fontFamily: 'FontMain',
//                     fontWeight: FontWeight.bold,color: Color(0xff012a60),),),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(top: 8,left: 8),
//                   child:
//                   Text('${ViewVounteerRequests_4_['age']} ',
//                       style: TextStyle(fontSize: 16,
//
//                         color: Color(0xff012a60),),
//                       maxLines: 3,
//                       overflow: TextOverflow.ellipsis),
//                 ),
//               ],
//             ),
//             Padding(
//               padding: const EdgeInsets.only(top: 12,bottom: 8),
//               child: Container(
//                 width:150,
//                 height: 45.0,
//                 child: MaterialButton(
//                   child: Text(
//                     ' Agree',
//                     style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 18,
//                         fontFamily: 'FontMain'
//
//                     ),
//
//                   ),
//                   onPressed: (){
//                     DioHelper.getData(url: 'agree/${ViewVounteerRequests_4_['id']}  ',
//                     ).then((value){
//
//                       print(" helo admain");
//                       print(value.data);
//
//
//                       print(" helo admain");
//
//                     }
//                     ).catchError((erorr){print(erorr.toString());});
//
//
//
//
//
//
//
//
//
//
//
//
//                   },
//                 ),
//                 decoration: BoxDecoration(
//                     borderRadius:  BorderRadius.circular(10.0),
//                     color:  Color(0xff012a60)
//
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     ),
//   ],
// );
// ////////////////////////////////ActivityRequst////////////
//
// Widget  my_build_Activity_Requst_1_(Activity_Requst_1_) =>Column(children: [
//   Container(
//     decoration: BoxDecoration( borderRadius:BorderRadius.circular(40)),
//     child: FrostedGlassBox(
//       theWidth:370.0,
//         theHeight:340.0 ,
//       thechild: Column(
//         children: [
//           Row (
//             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//             children: [
//               Padding(
//                 padding: const EdgeInsets.only(right:70,left: 0,top: 10,bottom: 8),
//                 child: Image.asset('assets/icons/user.png',width:40 ,height:40 ,),
//               ),
//               Padding(
//                 padding: const EdgeInsets.only(right: 100),
//                 child: Text('${Activity_Requst_1_['name']}',style: TextStyle(fontSize: 16,color: Color(0xff012a60),
//                     fontFamily: 'FontMain'),
//                 ),
//               ),
//               Padding(
//                 padding: const EdgeInsets.only(left:0),
//                 child: Icon(Icons.keyboard_control_rounded),
//               ),
//
//
//               // SizedBox(width: 2,),
//
//
//
//
//             ],
//           ),
//           Row(
//             children: [
//               Padding(
//                 padding: const EdgeInsets.only(top: 8,left: 18),
//                 child: Text('email :',style: TextStyle(fontSize: 15, fontFamily: 'FontMain',
//                   fontWeight: FontWeight.bold,color: Color(0xff012a60),),),
//               ),
//               Padding(
//                 padding: const EdgeInsets.only(top: 8,left: 8),
//                 child:
//                 Text('${Activity_Requst_1_['email']}',
//                     style: TextStyle(fontSize: 16,
//                       color: Color(0xff012a60),),
//                     maxLines: 3,
//                     overflow: TextOverflow.ellipsis),
//               ),
//             ],
//           ),
//
//           Row(
//             children: [
//               Padding(
//                 padding: const EdgeInsets.only(top: 10,left: 18),
//                 child: Text('Skills :',style: TextStyle(fontSize: 15, fontFamily: 'FontMain',
//                   fontWeight: FontWeight.bold,color: Color(0xff012a60),),),
//               ),
//               Padding(
//                 padding: const EdgeInsets.only(top: 8,left: 8),
//                 child:
//                 Text('${Activity_Requst_1_['skills']} ',
//                     style: TextStyle(fontSize: 16,
//                       color: Color(0xff012a60),),
//                     maxLines: 3,
//                     overflow: TextOverflow.ellipsis),
//               ),
//             ],
//           ),
//           Row(
//             children: [
//               Padding(
//                 padding: const EdgeInsets.only(top: 10,left: 18),
//                 child: Text('Adress :',style: TextStyle(fontSize: 15,
//                     fontWeight: FontWeight.bold,color: Color(0xff012a60), fontFamily: 'FontMain'),),
//               ),
//               Padding(
//                 padding: const EdgeInsets.only(top: 8,left: 8),
//                 child:
//                 Text('${Activity_Requst_1_['place_of_origin']} ',
//                     style: TextStyle(fontSize: 16,
//                       color: Color(0xff012a60),),
//                     maxLines: 3,
//                     overflow: TextOverflow.ellipsis),
//               ),
//             ],
//           ),
//           Row(
//             children: [
//               Padding(
//                 padding: const EdgeInsets.only(top: 10,left: 18),
//                 child: Text('available time :',style: TextStyle(fontSize: 15,
//                     fontWeight: FontWeight.bold,color: Color(0xff012a60), fontFamily: 'FontMain'),),
//               ),
//               Padding(
//                 padding: const EdgeInsets.only(top: 8,left: 8),
//                 child:
//                 Text('${Activity_Requst_1_['available_time']} ',
//                     style: TextStyle(fontSize: 16,
//                       color: Color(0xff012a60),),
//                     maxLines: 3,
//                     overflow: TextOverflow.ellipsis),
//               ),
//             ],
//           ),
//           Row(
//             children: [
//               Padding(
//                 padding: const EdgeInsets.only(top: 10,left: 18),
//                 child: Text('gender :',style: TextStyle(fontSize: 15,
//                     fontWeight: FontWeight.bold,color: Color(0xff012a60), fontFamily: 'FontMain'),),
//               ),
//               Padding(
//                 padding: const EdgeInsets.only(top: 8,left: 8),
//                 child:
//                 Text('${Activity_Requst_1_['gender']} ',
//                     style: TextStyle(fontSize: 16,
//                       color: Color(0xff012a60),),
//                     maxLines: 3,
//                     overflow: TextOverflow.ellipsis),
//               ),
//             ],
//           ),
//           Row(
//             children: [
//               Padding(
//                 padding: const EdgeInsets.only(top: 10,left: 18),
//                 child: Text('age :',style: TextStyle(fontSize: 15,
//                   fontFamily: 'FontMain',
//                   fontWeight: FontWeight.bold,color: Color(0xff012a60),),),
//               ),
//               Padding(
//                 padding: const EdgeInsets.only(top: 8,left: 8),
//                 child:
//                 Text('${Activity_Requst_1_['age']} ',
//                     style: TextStyle(fontSize: 16,
//
//                       color: Color(0xff012a60),),
//                     maxLines: 3,
//                     overflow: TextOverflow.ellipsis),
//               ),
//             ],
//           ),
//           Padding(
//             padding: const EdgeInsets.only(top: 12,bottom: 8),
//             child: Container(
//               width:150,
//               height: 45.0,
//               child: MaterialButton(
//                 child: Text(
//                   ' Agree',
//                   style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 18,
//                       fontFamily: 'FontMain'
//
//                   ),
//
//                 ),
//                 onPressed: (){
//                   DioHelper.getData(url: 'agree_activities',
//                     qury: {
//                     'id':Activity_Requst_1_['id']
//                     }
//                   ).then((value){
//
//                     print(" helo admain");
//                     print(value.data);
//
//
//                     print(" helo admain");
//
//                   }
//                   ).catchError((erorr){print(erorr.toString());});
//
//
//
//
//
//
//
//
//
//
//
//
//                 },
//               ),
//               decoration: BoxDecoration(
//                   borderRadius:  BorderRadius.circular(10.0),
//                   color:  Color(0xff012a60)
//
//               ),
//             ),
//           ),
//         ],
//       ),
//     ),
//   ),
// ]);
// Widget  my_build_Activity_Requst_2_(Activity_Requst_2_) =>Column(children: [
//   Container(
//     decoration: BoxDecoration( borderRadius:BorderRadius.circular(40)),
//     child: FrostedGlassBox(
//       theWidth:370.0,
//       theHeight:340.0 ,
//       thechild: Column(
//         children: [
//           Row (
//             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//             children: [
//               Padding(
//                 padding: const EdgeInsets.only(right:70,left: 0,top: 10,bottom: 8),
//                 child: Image.asset('assets/icons/user.png',width:40 ,height:40 ,),
//               ),
//               Padding(
//                 padding: const EdgeInsets.only(right: 100),
//                 child: Text('${Activity_Requst_2_['name']}',style: TextStyle(fontSize: 16,color: Color(0xff012a60),
//                     fontFamily: 'FontMain'),
//                 ),
//               ),
//               Padding(
//                 padding: const EdgeInsets.only(left:0),
//                 child: Icon(Icons.keyboard_control_rounded),
//               ),
//
//
//               // SizedBox(width: 2,),
//
//
//
//
//             ],
//           ),
//           Row(
//             children: [
//               Padding(
//                 padding: const EdgeInsets.only(top: 8,left: 18),
//                 child: Text('email :',style: TextStyle(fontSize: 15, fontFamily: 'FontMain',
//                   fontWeight: FontWeight.bold,color: Color(0xff012a60),),),
//               ),
//               Padding(
//                 padding: const EdgeInsets.only(top: 8,left: 8),
//                 child:
//                 Text('${Activity_Requst_2_['email']}',
//                     style: TextStyle(fontSize: 16,
//                       color: Color(0xff012a60),),
//                     maxLines: 3,
//                     overflow: TextOverflow.ellipsis),
//               ),
//             ],
//           ),
//
//           Row(
//             children: [
//               Padding(
//                 padding: const EdgeInsets.only(top: 10,left: 18),
//                 child: Text('Skills :',style: TextStyle(fontSize: 15, fontFamily: 'FontMain',
//                   fontWeight: FontWeight.bold,color: Color(0xff012a60),),),
//               ),
//               Padding(
//                 padding: const EdgeInsets.only(top: 8,left: 8),
//                 child:
//                 Text('${Activity_Requst_2_['skills']} ',
//                     style: TextStyle(fontSize: 16,
//                       color: Color(0xff012a60),),
//                     maxLines: 3,
//                     overflow: TextOverflow.ellipsis),
//               ),
//             ],
//           ),
//           Row(
//             children: [
//               Padding(
//                 padding: const EdgeInsets.only(top: 10,left: 18),
//                 child: Text('Adress :',style: TextStyle(fontSize: 15,
//                     fontWeight: FontWeight.bold,color: Color(0xff012a60), fontFamily: 'FontMain'),),
//               ),
//               Padding(
//                 padding: const EdgeInsets.only(top: 8,left: 8),
//                 child:
//                 Text('${Activity_Requst_2_['place_of_origin']} ',
//                     style: TextStyle(fontSize: 16,
//                       color: Color(0xff012a60),),
//                     maxLines: 3,
//                     overflow: TextOverflow.ellipsis),
//               ),
//             ],
//           ),
//           Row(
//             children: [
//               Padding(
//                 padding: const EdgeInsets.only(top: 10,left: 18),
//                 child: Text('available time :',style: TextStyle(fontSize: 15,
//                     fontWeight: FontWeight.bold,color: Color(0xff012a60), fontFamily: 'FontMain'),),
//               ),
//               Padding(
//                 padding: const EdgeInsets.only(top: 8,left: 8),
//                 child:
//                 Text('${Activity_Requst_2_['available_time']} ',
//                     style: TextStyle(fontSize: 16,
//                       color: Color(0xff012a60),),
//                     maxLines: 3,
//                     overflow: TextOverflow.ellipsis),
//               ),
//             ],
//           ),
//           Row(
//             children: [
//               Padding(
//                 padding: const EdgeInsets.only(top: 10,left: 18),
//                 child: Text('gender :',style: TextStyle(fontSize: 15,
//                     fontWeight: FontWeight.bold,color: Color(0xff012a60), fontFamily: 'FontMain'),),
//               ),
//               Padding(
//                 padding: const EdgeInsets.only(top: 8,left: 8),
//                 child:
//                 Text('${Activity_Requst_2_['gender']} ',
//                     style: TextStyle(fontSize: 16,
//                       color: Color(0xff012a60),),
//                     maxLines: 3,
//                     overflow: TextOverflow.ellipsis),
//               ),
//             ],
//           ),
//           Row(
//             children: [
//               Padding(
//                 padding: const EdgeInsets.only(top: 10,left: 18),
//                 child: Text('age :',style: TextStyle(fontSize: 15,
//                   fontFamily: 'FontMain',
//                   fontWeight: FontWeight.bold,color: Color(0xff012a60),),),
//               ),
//               Padding(
//                 padding: const EdgeInsets.only(top: 8,left: 8),
//                 child:
//                 Text('${Activity_Requst_2_['age']} ',
//                     style: TextStyle(fontSize: 16,
//
//                       color: Color(0xff012a60),),
//                     maxLines: 3,
//                     overflow: TextOverflow.ellipsis),
//               ),
//             ],
//           ),
//           Padding(
//             padding: const EdgeInsets.only(top: 12,bottom: 8),
//             child: Container(
//               width:150,
//               height: 45.0,
//               child: MaterialButton(
//                 child: Text(
//                   ' Agree',
//                   style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 18,
//                       fontFamily: 'FontMain'
//
//                   ),
//
//                 ),
//                 onPressed: (){
//                   DioHelper.getData(url: 'agree_activities',
//                       qury: {
//                         'id':Activity_Requst_2_['id']
//                       }
//                   ).then((value){
//
//                     print(" helo admain");
//                     print(value.data);
//
//
//                     print(" helo admain");
//
//                   }
//                   ).catchError((erorr){print(erorr.toString());});
//
//
//
//
//
//
//
//
//
//
//
//
//                 },
//               ),
//               decoration: BoxDecoration(
//                   borderRadius:  BorderRadius.circular(10.0),
//                   color:  Color(0xff012a60)
//
//               ),
//             ),
//           ),
//         ],
//       ),
//     ),
//   ),
// ]);
// Widget  my_build_Activity_Requst_3_(Activity_Requst_3_) =>Column(children: [
//   Container(
//     decoration: BoxDecoration( borderRadius:BorderRadius.circular(40)),
//     child: FrostedGlassBox(
//       theWidth:370.0,
//       theHeight:340.0 ,
//       thechild: Column(
//         children: [
//           Row (
//             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//             children: [
//               Padding(
//                 padding: const EdgeInsets.only(right:70,left: 0,top: 10,bottom: 8),
//                 child: Image.asset('assets/icons/user.png',width:40 ,height:40 ,),
//               ),
//               Padding(
//                 padding: const EdgeInsets.only(right: 100),
//                 child: Text('${Activity_Requst_3_['name']}',style: TextStyle(fontSize: 16,color: Color(0xff012a60),
//                     fontFamily: 'FontMain'),
//                 ),
//               ),
//               Padding(
//                 padding: const EdgeInsets.only(left:0),
//                 child: Icon(Icons.keyboard_control_rounded),
//               ),
//
//
//               // SizedBox(width: 2,),
//
//
//
//
//             ],
//           ),
//           Row(
//             children: [
//               Padding(
//                 padding: const EdgeInsets.only(top: 8,left: 18),
//                 child: Text('email :',style: TextStyle(fontSize: 15, fontFamily: 'FontMain',
//                   fontWeight: FontWeight.bold,color: Color(0xff012a60),),),
//               ),
//               Padding(
//                 padding: const EdgeInsets.only(top: 8,left: 8),
//                 child:
//                 Text('${Activity_Requst_3_['email']}',
//                     style: TextStyle(fontSize: 16,
//                       color: Color(0xff012a60),),
//                     maxLines: 3,
//                     overflow: TextOverflow.ellipsis),
//               ),
//             ],
//           ),
//
//           Row(
//             children: [
//               Padding(
//                 padding: const EdgeInsets.only(top: 10,left: 18),
//                 child: Text('Skills :',style: TextStyle(fontSize: 15, fontFamily: 'FontMain',
//                   fontWeight: FontWeight.bold,color: Color(0xff012a60),),),
//               ),
//               Padding(
//                 padding: const EdgeInsets.only(top: 8,left: 8),
//                 child:
//                 Text('${Activity_Requst_3_['skills']} ',
//                     style: TextStyle(fontSize: 16,
//                       color: Color(0xff012a60),),
//                     maxLines: 3,
//                     overflow: TextOverflow.ellipsis),
//               ),
//             ],
//           ),
//           Row(
//             children: [
//               Padding(
//                 padding: const EdgeInsets.only(top: 10,left: 18),
//                 child: Text('place activity :',style: TextStyle(fontSize: 15,
//                     fontWeight: FontWeight.bold,color: Color(0xff012a60), fontFamily: 'FontMain'),),
//               ),
//               Padding(
//                 padding: const EdgeInsets.only(top: 8,left: 8),
//                 child:
//                 Text('${Activity_Requst_3_['place_activity']} ',
//                     style: TextStyle(fontSize: 16,
//                       color: Color(0xff012a60),),
//                     maxLines: 3,
//                     overflow: TextOverflow.ellipsis),
//               ),
//             ],
//           ),
//           Row(
//             children: [
//               Padding(
//                 padding: const EdgeInsets.only(top: 10,left: 18),
//                 child: Text('Activity time:',style: TextStyle(fontSize: 15,
//                     fontWeight: FontWeight.bold,color: Color(0xff012a60), fontFamily: 'FontMain'),),
//               ),
//               Padding(
//                 padding: const EdgeInsets.only(top: 8,left: 8),
//                 child:
//                 Text('${Activity_Requst_3_['available_time']} ',
//                     style: TextStyle(fontSize: 16,
//                       color: Color(0xff012a60),),
//                     maxLines: 3,
//                     overflow: TextOverflow.ellipsis),
//               ),
//             ],
//           ),
//           Row(
//             children: [
//               Padding(
//                 padding: const EdgeInsets.only(top: 10,left: 18),
//                 child: Text('gender :',style: TextStyle(fontSize: 15,
//                     fontWeight: FontWeight.bold,color: Color(0xff012a60), fontFamily: 'FontMain'),),
//               ),
//               Padding(
//                 padding: const EdgeInsets.only(top: 8,left: 8),
//                 child:
//                 Text('${Activity_Requst_3_['gender']} ',
//                     style: TextStyle(fontSize: 16,
//                       color: Color(0xff012a60),),
//                     maxLines: 3,
//                     overflow: TextOverflow.ellipsis),
//               ),
//             ],
//           ),
//           Row(
//             children: [
//               Padding(
//                 padding: const EdgeInsets.only(top: 10,left: 18),
//                 child: Text('age :',style: TextStyle(fontSize: 15,
//                   fontFamily: 'FontMain',
//                   fontWeight: FontWeight.bold,color: Color(0xff012a60),),),
//               ),
//               Padding(
//                 padding: const EdgeInsets.only(top: 8,left: 8),
//                 child:
//                 Text('${Activity_Requst_3_['age']} ',
//                     style: TextStyle(fontSize: 16,
//
//                       color: Color(0xff012a60),),
//                     maxLines: 3,
//                     overflow: TextOverflow.ellipsis),
//               ),
//             ],
//           ),
//           Padding(
//             padding: const EdgeInsets.only(top: 12,bottom: 8),
//             child: Container(
//               width:150,
//               height: 45.0,
//               child: MaterialButton(
//                 child: Text(
//                   ' Agree',
//                   style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 18,
//                       fontFamily: 'FontMain'
//
//                   ),
//
//                 ),
//                 onPressed: (){
//                   DioHelper.getData(url: 'agree_activities',
//                       qury: {
//                         'id':Activity_Requst_3_['id']
//                       }
//                   ).then((value){
//
//                     print(" helo admain");
//                     print(value.data);
//
//
//                     print(" helo admain");
//
//                   }
//                   ).catchError((erorr){print(erorr.toString());});
//
//
//
//
//
//
//
//
//
//
//
//
//                 },
//               ),
//               decoration: BoxDecoration(
//                   borderRadius:  BorderRadius.circular(10.0),
//                   color:  Color(0xff012a60)
//
//               ),
//             ),
//           ),
//         ],
//       ),
//     ),
//   ),
// ]);
// Widget  mey_build_for_Activities_accept_for_user(Activities_accept_for_user) =>Column(
//
//   children: [
//     Container(
//       decoration: BoxDecoration( borderRadius:BorderRadius.circular(40)),
//       child: FrostedGlassBox(
//         theWidth:370.0,
//         theHeight:220.0 ,
//         thechild: Column(
//           children: [
//             Row (
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.only(right:70,left: 0,top: 10,bottom: 8),
//                   child: Image.asset('assets/icons/user.png',width:40 ,height:40 ,),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(right: 100),
//                   child: Text('${Activities_accept_for_user['name']}',style: TextStyle(fontSize: 16,color: Color(0xff012a60),
//                       fontFamily: 'FontMain'),
//                   ),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(left:0),
//                   child: Icon(Icons.keyboard_control_rounded),
//                 ),
//
//
//                 // SizedBox(width: 2,),
//
//
//
//
//               ],
//             ),
//             Row(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.only(top: 8,left: 18),
//                   child: Text('email :',style: TextStyle(fontSize: 15, fontFamily: 'FontMain',
//                     fontWeight: FontWeight.bold,color: Color(0xff012a60),),),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(top: 8,left: 8),
//                   child:
//                   Text('${Activities_accept_for_user['email']}',
//                       style: TextStyle(fontSize: 16,
//                         color: Color(0xff012a60),),
//                       maxLines: 3,
//                       overflow: TextOverflow.ellipsis),
//                 ),
//               ],
//             ),
//
//             Row(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.only(top: 10,left: 18),
//                   child: Text('Skills :',style: TextStyle(fontSize: 15, fontFamily: 'FontMain',
//                     fontWeight: FontWeight.bold,color: Color(0xff012a60),),),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(top: 8,left: 8),
//                   child:
//                   Text('${Activities_accept_for_user['skills']} ',
//                       style: TextStyle(fontSize: 16,
//                         color: Color(0xff012a60),),
//                       maxLines: 3,
//                       overflow: TextOverflow.ellipsis),
//                 ),
//               ],
//             ),
//             Row(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.only(top: 10,left: 18),
//                   child: Text('place activity :',style: TextStyle(fontSize: 15,
//                       fontWeight: FontWeight.bold,color: Color(0xff012a60), fontFamily: 'FontMain'),),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(top: 8,left: 8),
//                   child:
//                   Text('${Activities_accept_for_user['place_activity']} ',
//                       style: TextStyle(fontSize: 16,
//                         color: Color(0xff012a60),),
//                       maxLines: 3,
//                       overflow: TextOverflow.ellipsis),
//                 ),
//               ],
//             ),
//             Row(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.only(top: 10,left: 18),
//                   child: Text('Activity time:',style: TextStyle(fontSize: 15,
//                       fontWeight: FontWeight.bold,color: Color(0xff012a60), fontFamily: 'FontMain'),),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(top: 8,left: 8),
//                   child:
//                   Text('${Activities_accept_for_user['available_time']} ',
//                       style: TextStyle(fontSize: 16,
//                         color: Color(0xff012a60),),
//                       maxLines: 3,
//                       overflow: TextOverflow.ellipsis),
//                 ),
//               ],
//             ),
//
//
//
//           ],
//         ),
//       ),
//     ),
//   ],
// );
//
//
void showtoast({ required String text , required ToastStates state})=>
    Fluttertoast.showToast(
        msg: text,
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.CENTER,
        timeInSecForIosWeb: 10,
        backgroundColor: chooseToastColor(state),
        textColor: Colors.white,
        fontSize: 16.0
    );
enum ToastStates { SUCCESS , ERORR , WARNING}
Color chooseToastColor (ToastStates state ){
  Color color ;
  switch(state){
    case ToastStates.SUCCESS:
      color=Colors.cyan;
      break;
    case ToastStates.ERORR:
      color=Colors.red;
      break;
    case ToastStates.WARNING:
      color=Colors.grey;
      break;
  }
  return color;
}