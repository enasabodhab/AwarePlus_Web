import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter_app/bloc/GetAllCoursesinDashboard/stateGetAllCoursesinDashboard.dart';
import 'package:flutter_app/bloc/Post/stategetPosts.dart';
import 'package:flutter_app/componennt/Save_thing.dart';
import 'package:flutter_app/shared/network/local/Dio_Helper/Dio_Healper.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../model/GetAllConsultantsModel.dart';
import '../../model/getPostsByStatusModel.dart';
import '../GetAllConsultants/StateGetAllConsultants.dart';
class GetAllPostsCubit extends Cubit<GetAllPostState> {
  GetAllPostsCubit() : super(GetAllPostSInitialState());
  static GetAllPostsCubit get(context) => BlocProvider.of(context);
  //GetAllCoursesinDashboardModel getAllCoursesinDashboardModel = GetAllCoursesinDashboardModel();
  GetPostsByStatusModel PostsByStatusModel =GetPostsByStatusModel();



  void getAllPosts() {
    emit(GetAllPostSLoadingState());

    // إرسال الطلب باستخدام DioHelper
    DioHelper.getData(
      url: "getPostsByStatus?status=${saveThing.state_Post}", // استخدام الرابط المعد مسبقًا
      token: saveThing.token_login,
      // query: {
      //   'status': saveThing.state_Post,
      //
      // }
    ).then((value) {

      PostsByStatusModel=GetPostsByStatusModel.fromJson(value.data);
      print("aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa");
      // print(PostsByStatusModel.posts![0]);
      emit(GetAllPostSuccessState());

      if (value.statusCode == 200) {
        print("Data fetched successfully");
      } else {
        print("Error: ${value.data['message']}");
      }
    }).catchError((error) {
      emit(GetAllPostErrorState(error.toString()));
      if (error is DioException) {
        print("Dio error: ${error.message}");
        print("Error type: ${error.type}");
      } else {
        print("Unexpected error: ${error.toString()}");
      }
    });
  }



}



