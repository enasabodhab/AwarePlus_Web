

import 'package:flutter/material.dart';
import 'package:flutter_app/bloc/cubit/login_state.dart';
import 'package:flutter_app/model/login_model.dart';
import 'package:flutter_app/shared/network/end_point.dart';
import 'package:flutter_app/shared/network/local/Dio_Helper/Dio_Healper.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginCubit extends Cubit<LoginState>{
  // LoginModel loginModel;

    LoginCubit() : super(LoginInitialState());
static LoginCubit get(context)=> BlocProvider.of(context);


void login({
   String? email,
  String? password,

}){
  emit(LoginLodingState());

  DioHelper.postData(
      url: LOGIN,
  data:{
        'email':email,
        'password':password,
  } ,
  ).then((value){
     // print(value.data);
    var loginModel= LoginModel.fromJson(value.data);
    print(loginModel.status);
    print(loginModel.user.role_id);
    print(loginModel.authorisation.token);
    emit(LoginSuccessState(loginModel));
  }).catchError((error){
    print(error.toString());
    emit(LoginErrorState(error.toString()));
  });

}

IconData suffix = Icons.visibility_outlined;
bool isPassword = true;
void changPasswordVisibility(){
  isPassword = !isPassword ;

  suffix = isPassword ?Icons.visibility_outlined: Icons.visibility_off_outlined;

  emit(ChangPasswordVisibilityState());
}

}