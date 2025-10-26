import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_app/componennt/Save_thing.dart';
import 'package:flutter_app/componennt/Speciality.dart';
import 'package:flutter_app/componennt/components.dart';
import 'package:flutter_app/shared/network/local/Dio_Helper/Dio_Healper.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:multi_select_flutter/multi_select_flutter.dart';

class Add_Consultant_SuperAdmin extends StatefulWidget {
  const Add_Consultant_SuperAdmin({Key? key}) : super(key: key);

  @override
  State<Add_Consultant_SuperAdmin> createState() => _Add_Consultant_SuperAdminState();
}
var nameController = TextEditingController();
var emailController = TextEditingController();
var ageController = TextEditingController();
var PhoneNumberController = TextEditingController();
var AboutYouController = TextEditingController();
var CountryController = TextEditingController();
var YearsOfExperienceController=TextEditingController();
var passwordController = TextEditingController();
var formKye= GlobalKey< FormState>();
bool  isPassword=true;

class _Add_Consultant_SuperAdminState extends State<Add_Consultant_SuperAdmin> {
  List<Speciality> _selectedSpecialities = [];
  List<int> _selectedSpecialityIds = [];
  List<Speciality> _specialities = [
    Speciality(id: 1, name: "Family & Marital"),
    Speciality(id: 2, name: "Trauma therapy"),
    Speciality(id: 3, name: "Social relations"),
    Speciality(id: 4, name: "Psychological disorders"),
    Speciality(id: 5, name: "Addiction treatment"),
    Speciality(id: 6, name: "anxiety & depression"),
    Speciality(id: 7, name: "childhood problems"),
    Speciality(id: 8, name: "adolescence problems"),
    Speciality(id: 9, name: "Study life"),
    Speciality(id: 10, name: "Career "),
  ];
  List<Language> _selectedLanguages = [];
  List<int> _selectedLanguageIds = [];
  List<Language> _languages = [
    Language(id: 1, name: "Arabic"),
    Language(id: 2, name: "English"),
    Language(id: 3, name: " French "),
  ];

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
                            padding:  const EdgeInsets.all(30),
                            children: [
                              Row(mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Padding(
                                    padding: EdgeInsets.only(left: 16,right: 16,top: 8,bottom: 3),
                                    child: Text('Add Consultant',
                                      textAlign: TextAlign.center,
                                      style: GoogleFonts.robotoCondensed(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 23,
                                      ),),
                                  ),
                                ],
                              ),
                              Center(child: Divider(height: 20,color: Color(0xFF60E1CB),)),
                            //  SizedBox(height: 10,),
                              TextFormField(
                                  cursorColor:Color(0xFF60E1CB),
                                  controller:nameController ,
                                  keyboardType: TextInputType.name,
                                  //obscureText: isPassword ,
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
                                      return'wrongname';
                                    }
                                    return null;
                                  },
                                  decoration:InputDecoration(

                                      contentPadding: EdgeInsets.all(17),
                                      focusColor: Color(0xFF60E1CB),
                                      fillColor: Color(0xFF60E1CB),
                                      labelText: 'name',
                                      prefixIcon: Icon (
                                        Icons.account_circle,
                                        color: Color(0xFF60E1CB),
                                      ),

                                      border:OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(14)
                                      )
                                  )
                              ),//name
                              //SizedBox(height: 20),
                              TextFormField(
                                cursorColor: Color(0xFF60E1CB),
                                controller:emailController  ,
                                keyboardType:TextInputType.emailAddress,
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
                                    return'wrong email';
                                  }
                                  return null;
                                },
                                decoration:InputDecoration(
                                    contentPadding: EdgeInsets.all(6),
                                    labelText: 'email',
                                    prefixIcon:
                                    Icon (
                                      Icons.email_outlined,
                                      color: Color(0xFF60E1CB),
                                    ),
                                    border:OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(14)
                                    )
                                ) ,
                              ),//email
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
                                      contentPadding: EdgeInsets.all(6),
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
                                      border:OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(14)
                                      )
                                  )
                              ),// password
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  TextFormField(
                                      cursorColor: Color(0xFF60E1CB),
                                      controller:ageController ,
                                      keyboardType: TextInputType.number,
                                      //obscureText: isPassword ,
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
                                          return'wrongage';
                                        }
                                        return null;
                                      },
                                      decoration:InputDecoration(
                                          contentPadding: EdgeInsets.all(6),
                                          constraints: BoxConstraints(maxWidth: 180),
                                          labelText: 'age',
                                          prefixIcon: Icon (
                                            Icons.date_range_outlined
                                            ,color: Color(0xFF60E1CB),
                                          ),

                                          border:OutlineInputBorder(
                                              borderRadius: BorderRadius.circular(14)
                                          )
                                      )
                                  ),

                                  TextFormField(
                                      cursorColor: Color(0xFF60E1CB),
                                      controller:YearsOfExperienceController ,
                                      keyboardType: TextInputType.number,
                                      //obscureText: isPassword ,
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
                                          return'wrong_Years';
                                        }
                                        return null;
                                      },
                                      decoration:InputDecoration(
                                          contentPadding: EdgeInsets.all(6),
                                          constraints: BoxConstraints(maxWidth: 180),
                                          labelText: 'years Experience',
                                          prefixIcon: Icon (
                                            Icons.workspace_premium_outlined
                                            ,color: Color(0xFF60E1CB),
                                          ),

                                          border:OutlineInputBorder(
                                              borderRadius: BorderRadius.circular(14)
                                          )
                                      )
                                  ),
                                ],
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  TextFormField(
                                      cursorColor: Color(0xFF60E1CB),
                                      controller:CountryController ,
                                      keyboardType: TextInputType.text,
                                      //obscureText: isPassword ,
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
                                          return'wrongCountry';
                                        }
                                        return null;
                                      },
                                      decoration:InputDecoration(
                                          contentPadding: EdgeInsets.all(6),
                                          constraints: BoxConstraints(maxWidth: 180),
                                          labelText: 'Country',
                                          prefixIcon: Icon (
                                            Icons.place_outlined
                                            ,color: Color(0xFF60E1CB),
                                          ),

                                          border:OutlineInputBorder(
                                              borderRadius: BorderRadius.circular(14)
                                          )
                                      )
                                  ),

                                  TextFormField(
                                      cursorColor: Color(0xFF60E1CB),
                                      controller:PhoneNumberController ,
                                      keyboardType: TextInputType.number,
                                      //obscureText: isPassword ,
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
                                          return'wrongPhoneNumber';
                                        }
                                        return null;
                                      },
                                      decoration:InputDecoration(
                                          contentPadding: EdgeInsets.all(6),
                                          constraints: BoxConstraints(maxWidth: 180),
                                          labelText: 'Phone',
                                          prefixIcon: Icon (
                                            Icons.phone
                                            ,color: Color(0xFF60E1CB),
                                          ),

                                          border:OutlineInputBorder(
                                              borderRadius: BorderRadius.circular(14)
                                          )
                                      )
                                  ),
                                ],
                              ),
                              // age and yearsex
                              // TextFormField(
                              //     cursorColor: Color(0xFF60E1CB),
                              //     controller:CountryController ,
                              //     keyboardType: TextInputType.text,
                              //     //obscureText: isPassword ,
                              //     onFieldSubmitted: ( String value)//value=string
                              //     {
                              //       print(value) ;
                              //     },
                              //     onChanged: (String value )
                              //     {
                              //       print(value);
                              //     },
                              //     validator: (value){
                              //       if(value!.isEmpty)
                              //       {
                              //         return'wrongCountry';
                              //       }
                              //       return null;
                              //     },
                              //     decoration:InputDecoration(
                              //         contentPadding: EdgeInsets.all(17),
                              //         labelText: 'Country',
                              //         prefixIcon: Icon (
                              //           Icons.place_outlined
                              //           ,color: Color(0xFF60E1CB),
                              //         ),
                              //
                              //         border:OutlineInputBorder(borderRadius: BorderRadius.circular(14))
                              //     )
                              // ),//Country
                              // TextFormField(
                              //     cursorColor: Color(0xFF60E1CB),
                              //     controller:PhoneNumberController ,
                              //     keyboardType: TextInputType.number,
                              //     //obscureText: isPassword ,
                              //     onFieldSubmitted: ( String value)//value=string
                              //     {
                              //       print(value) ;
                              //     },
                              //     onChanged: (String value )
                              //     {
                              //       print(value);
                              //     },
                              //     validator: (value){
                              //       if(value!.isEmpty)
                              //       {
                              //         return'wrongPhoneNumber';
                              //       }
                              //       return null;
                              //     },
                              //     decoration:InputDecoration(
                              //         contentPadding: EdgeInsets.all(17),
                              //         labelText: 'PhoneNumber',
                              //         prefixIcon: Icon (
                              //           Icons.phone
                              //           ,color: Color(0xFF60E1CB),
                              //         ),
                              //
                              //         border:OutlineInputBorder(borderRadius: BorderRadius.circular(14))
                              //     )
                              // ),// phon
                              TextFormField(
                                  cursorColor: Color(0xff0E3746),
                                  controller:AboutYouController ,
                                  keyboardType: TextInputType.text,
                                  //obscureText: isPassword ,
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
                                      return'wrongAboutYou';
                                    }
                                    return null;
                                  },
                                  decoration:InputDecoration(
                                      contentPadding: EdgeInsets.all(6),
                                      labelText: 'AboutYou',
                                      prefixIcon: Icon (
                                        Icons.workspace_premium_sharp
                                        ,color: Color(0xFF60E1CB),
                                      ),

                                      border:OutlineInputBorder(borderRadius: BorderRadius.circular(14))
                                  )
                              ),
                              MultiSelectDialogField<Language>(
                                items: _languages.map((language) => MultiSelectItem<Language>(language, language.name)).toList(),
                                title: Text("Languages"),
                                selectedColor: Color(0xFF60E1CB),
                                decoration: BoxDecoration(
                                  color: Colors.blue.withOpacity(0.1),
                                  borderRadius: BorderRadius.all(Radius.circular(14)),
                                  border: Border.all(
                                    color: Colors.black45,
                                    width: 2,
                                  ),
                                ),
                                buttonIcon: Icon(
                                  Icons.arrow_drop_down,
                                  color: Color(0xFF60E1CB),
                                ),
                                buttonText: Text(
                                  "Select Languages",
                                  style: TextStyle(
                                    color: Color(0xFF60E1CB),
                                    fontSize: 16,
                                  ),
                                ),
                                onConfirm: (results) {
                                  setState(() {
                                    _selectedLanguages = results;
                                    _selectedLanguageIds = results.map((language) => language.id).toList();
                               saveThing.selectedLanguageIds=_selectedLanguageIds;
                                  });

                                  // طباعة ids المختارة
                                  print('Selected Language IDs: $_selectedLanguageIds');
                                },
                              ),
                              MultiSelectDialogField<Speciality>(
                                items: _specialities.map((speciality) => MultiSelectItem<Speciality>(speciality, speciality.name)).toList(),
                                title: Text("Specialities"),
                                selectedColor: Color(0xFF60E1CB),
                                decoration: BoxDecoration(
                                  color: Colors.blue.withOpacity(0.1),
                                  borderRadius: BorderRadius.all(Radius.circular(14)),
                                  border: Border.all(
                                    color: Colors.black45,
                                    width: 2,
                                  ),
                                ),
                                buttonIcon: Icon(
                                  Icons.arrow_drop_down,
                                  color: Color(0xFF60E1CB),
                                ),
                                buttonText: Text(
                                  "Select Specialities",
                                  style: TextStyle(
                                    color: Color(0xFF60E1CB),
                                    fontSize: 16,
                                  ),
                                ),
                                onConfirm: (results) {
                                  setState(() {
                                    _selectedSpecialities = results;
                                    _selectedSpecialityIds = results.map((speciality) => speciality.id).toList();
                                    saveThing.selectedSpecialityIds=_selectedSpecialityIds;
                                  });

                                  // طباعة ids المختارة
                                  print('Selected Speciality IDs: $_selectedSpecialityIds');
                                },
                              ),
                              SizedBox(height: 20,),
                              Container(
                                width: double.infinity,
                                height: 45.0,
                                child: MaterialButton(
                                  onPressed: (){

                                    if (formKye.currentState!.validate()) {
                                      print(emailController.text);
                                      print(nameController.text);
                                      print(ageController.text);
                                      print(PhoneNumberController.text);
                                      print(CountryController.text);
                                      print(YearsOfExperienceController.text);
                                      print(AboutYouController.text);
                                      print(saveThing.selectedSpecialityIds);
                                      print(saveThing.selectedLanguageIds);

                                      // تنسيق البيانات كـ JSON
                                      Map<String, dynamic> jsonData = {
                                        'FullName': nameController.text,
                                        'email': emailController.text,
                                        'password': passwordController.text,
                                        'Age': int.tryParse(ageController.text) ?? 0,
                                        'Country': CountryController.text,
                                        'YearsOfExperience': int.tryParse(YearsOfExperienceController.text) ?? 0,
                                        'PhoneNumber': PhoneNumberController.text,
                                        'AboutYou': AboutYouController.text,
                                        'languages': saveThing.selectedLanguageIds ?? [],
                                        'domains': saveThing.selectedSpecialityIds ?? [],
                                      };

                                      // طباعة البيانات للتحقق منها
                                      print('JSON Data: $jsonData');
                                      DioHelper.postData(
                                        url: 'AddConsultant',
                                        data: jsonData,
                                        token: saveThing.token_login,
                                      ).then((value) {
                                        print("Response status code: ${value.statusCode}");
                                        print("Response data: ${value.data}");
                                        if (value.statusCode == 201) {
                                          showtoast(
                                            text: '${value.data['message']}',
                                            state: ToastStates.SUCCESS,
                                          );
                                          print("Consultant added successfully");
                                          // يمكنك توجيه المستخدم أو إظهار رسالة نجاح هنا
                                        } else {
                                          showtoast(
                                            text: '${value.data['errors']}',
                                            state: ToastStates.SUCCESS,
                                          );
                                          print("Error: ${value.data['message']}");
                                        }
                                      }).catchError((errors) {
                                        showtoast(
                                          text: '${errors.response?.data['errors']}',
                                          state: ToastStates.SUCCESS,
                                        );
                                        // showtoast(
                                        //   text: ' An error occurred. Check the information entered',
                                        //   state: ToastStates.SUCCESS,
                                        // );

                                        if (errors is DioException) {
                                          print("Dio error: ${errors.message}");
                                          print("Error type: ${errors.type}");
                                          print("Error response data: ${errors.response?.data}");
                                        } else {
                                          print("Unexpected error: ${errors.toString()}");
                                        }
                                      });
                                    }







                                  },
                                  child: Text(
                                    'add',
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 18,
                                        fontFamily: 'FontMain'

                                    ),

                                  ),  ),
                                decoration: BoxDecoration(
                                  borderRadius:  BorderRadius.circular(12.0),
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
                            ].map((child) => Padding(padding: EdgeInsets.symmetric(vertical: 8.0),child:
                            child ,)).toList(),
                          ),
                        ),
                      ),
                    )))],
        ),

      ),
    );
  }
}
