import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_app/componennt/Save_thing.dart';
import 'package:flutter_app/componennt/components.dart';
import 'package:flutter_app/shared/network/local/Dio_Helper/Dio_Healper.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
class AddAdmin extends StatefulWidget {
  const AddAdmin({Key? key}) : super(key: key);

  @override
  State<AddAdmin> createState() => _AddAdminState();
}
var emailController =TextEditingController();
var passwordController = TextEditingController();
var formKye= GlobalKey< FormState>();
var nameController=TextEditingController();
bool  isPassword=true;
class _AddAdminState extends State<AddAdmin> {

  @override
  Widget build(BuildContext context) {
    double fem = MediaQuery.of(context).size.width;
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
            Positioned(
              bottom: -50,
              left: 790,
              child: Container(
                decoration: BoxDecoration(
                  image: DecorationImage(
                    fit: BoxFit.cover,
                    image: NetworkImage(
                      'assets/images/vector.jpg',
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
              top: 120,
              right: 680,
              child: Center(
                child: Container(
                    height: fem/3,
                    width: fem/3.5,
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
              top: 120,
              right: 680,
              child: Container(
                height: fem/3,
                width: fem/3.5,
                child: Center(
                  child: Form(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(50, 0, 50, 0),
                      child: Form(
                        key: formKye,
                        child: SingleChildScrollView(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Padding(
                                    padding: EdgeInsets.only(left: 16,right: 16,top: 8,bottom: 10),
                                    child: Text('Add Admin',
                                      textAlign: TextAlign.center,
                                      style: GoogleFonts.robotoCondensed(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 25,
                                      ),),
                                  ),
                                ],
                              ),
                              Center(child: Divider(height: 20,color: Color(0xFF60E1CB),)),
                              SizedBox(height:46),
                              TextFormField(
                                cursorRadius:Radius.circular(40),
                                // cursorColor:Color(0xff298b99),
                                controller:nameController  ,
                                keyboardType: TextInputType.name,
                                onFieldSubmitted: ( String value)//value=string
                                {
                                  print(value) ;
                                },
                                onChanged: (String value )
                                {
                                  print(value);
                                },
                                validator: (value){
                                  if(value!.isEmpty)
                                  {
                                    return' name must not empty';
                                  }
                                  return null;
                                },
                                decoration:InputDecoration(
                                    labelText: "Name",
                                    prefixIcon:
                                    Icon (
                                      Icons.person,color: Color(0xFF60E1CB),
                                    ),
                                    border:OutlineInputBorder(
                                    )
                                ) ,
                              ),
                              SizedBox(
                                height: 16,
                              ),
                              TextFormField(
                                cursorRadius:Radius.circular(40),
                                // cursorColor:Color(0xff298b99),
                                controller:emailController  ,
                                keyboardType: TextInputType.emailAddress,
                                onFieldSubmitted: ( String value)//value=string
                                {
                                  print(value) ;
                                },
                                onChanged: (String value )
                                {
                                  print(value);
                                },
                                validator: (value){
                                  if(value!.isEmpty)
                                  {
                                    return' email address must not empty';
                                  }
                                  return null;
                                },
                                decoration:InputDecoration(
                                    labelText: "Email Adress",
                                    prefixIcon:
                                    Icon (
                                      Icons.email,color: Color(0xFF60E1CB),
                                    ),
                                    border:OutlineInputBorder(
                                    )
                                ) ,
                              ),
                              SizedBox(
                                height: 16,
                              ),
                              TextFormField(

                                  cursorColor:Color(0xFF60E1CB),
                                  controller:passwordController ,
                                  keyboardType: TextInputType.visiblePassword,
                                  obscureText: isPassword ,
                                  onFieldSubmitted: ( String value)//value=string
                                  {
                                    print(value) ;
                                  },
                                  onChanged: (String value )
                                  {
                                    print(value);
                                  },
                                  validator: (value){
                                    if(value!.isEmpty)
                                    {
                                      return'password is too short';
                                    }
                                    return null;
                                  },
                                  decoration:InputDecoration(
                                      labelText: "pass word",
                                      prefixIcon: Icon (
                                          Icons.lock,color:Color(0xFF60E1CB)
                                      ),
                                      suffixIcon:IconButton(
                                        icon:Icon(
                                            color: Color(0xFF60E1CB),
                                            isPassword?Icons.visibility:Icons.visibility_off
                                        ),
                                        onPressed:(){
                                          setState(() {
                                            isPassword=!isPassword;
                                          });
                                        } ,
                                      ) ,
                                      border:OutlineInputBorder()
                                  )
                              ),
                              SizedBox(
                                height: 50,
                              ),
                              defultButton(
                                  text: "Add",
                                  width: double.infinity,
                                  background: Color(0xFF60E1CB),
                                  isUpperCase: true,
                                  radius: 20.0,
                                  function: (){
                                    if (formKye.currentState!.validate()) {
                                      print(emailController.text);
                                      print(passwordController.text);
                                      print(nameController.text);

                                      FormData formData = FormData.fromMap({
                                        'FullName': nameController.text,
                                        'email': emailController.text,
                                        'password': passwordController.text,
                                      });
                                      DioHelper.postData(
                                        url: 'AddAdmin',
                                        data: formData,
                                        token: saveThing.token_login,
                                      ).then((value) {
                                        print("Response status code: ${value.statusCode}");
                                        print("Response data: ${value.data}");
                                        // showtoast(
                                        //   text: 'Added successfully',
                                        //   state: ToastStates.SUCCESS,
                                        // );

                                        if (value.statusCode == 200 || value.statusCode==201) {
                                          showtoast(
                                            text: '${value.data['message']}',
                                            state: ToastStates.SUCCESS,
                                          );
                                          print("Admin added successfully");
                                          // يمكنك توجيه المستخدم أو إظهار رسالة نجاح هنا
                                        } else {
                                          print("Error: ${value.data['message']}");
                                          showtoast(
                                            text: '${value.data['errors']}',
                                            state: ToastStates.SUCCESS,
                                          );
                                        }
                                      }).catchError((error) {
                                        showtoast(
                                          text: '${error.response?.data['errors']}',
                                          state: ToastStates.SUCCESS,
                                        );
                                        if (error is DioException) {
                                          print("Dio error: ${error.message}");
                                          print("Error type: ${error.type}");
                                        } else {
                                          print("Unexpected error: ${error.toString()}");
                                          showtoast(
                                            text: 'Something went wrong check info',
                                            state: ToastStates.SUCCESS,
                                          );

                                        }
                                      });
                                    }

                                    // Navigator.push(
                                    //   context,
                                    //   MaterialPageRoute(
                                    //       builder: (context) => home_screen()),
                                    // );
                                  }






                              ),

                              // SizedBox(
                              //   height: 20,
                              // ),
                              //
                              // Row(
                              //     mainAxisAlignment:MainAxisAlignment.center,
                              //     children: [
                              //       Text('you don\'t have?',
                              //         style: TextStyle(
                              //             fontFamily: 'FontMain2'
                              //         ),),
                              //       TextButton(
                              //           onPressed: () {
                              //             // Navigator.push(
                              //             //   context,
                              //             //   MaterialPageRoute(
                              //             //       builder: (context) => register_for_user()),
                              //             // );
                              //           },
                              //           child: Text('Register now',style: TextStyle(
                              //               fontFamily: 'FontMain1',
                              //               color: Color(0xFF0EBE7F)
                              //           ),)),
                              //     ]),
                              // SizedBox(
                              //   height: 20,
                              // ),
                              // Center(
                              //   child: TextButton(
                              //       onPressed: () {
                              //         // Navigator.push(
                              //         //   context,
                              //         //   MaterialPageRoute(
                              //         //       builder: (context) => register_for_user()),
                              //         // );
                              //       },
                              //       child: Text(' are you a consultant ?',style: TextStyle(
                              //         fontFamily: 'FontMain1',
                              //         color: Colors.grey, fontSize: 12,
                              //
                              //       ),)),
                              // ),
                              // Center(
                              //   child: SizedBox(height: 30,
                              //     width: 200,
                              //     child: Divider(
                              //       color: Colors.black26,
                              //     ),),
                              // ),




                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),


          ],
        ),

      ),
    );
  }
}
