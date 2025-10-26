import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter_app/bloc/GetAllConsultantJoinOrder/StateGetAllConsultantJoinOrder.dart';
import 'package:flutter_app/bloc/GetAllCoursesinDashboard/stateGetAllCoursesinDashboard.dart';
import 'package:flutter_app/bloc/get_all_admin/state_get_all_admin.dart';
import 'package:flutter_app/componennt/Save_thing.dart';

import 'package:flutter_app/model/get_all_admin_model.dart';
import 'package:flutter_app/shared/network/end_point.dart';
import 'package:flutter_app/shared/network/local/Dio_Helper/Dio_Healper.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../model/GetAllCoursesinDashboardModel.dart';
class GetAllCoursesinDashboardCubit extends Cubit<GetAllCoursesinDashboardState> {
  GetAllCoursesinDashboardCubit() : super(GetAllCoursesinDashboardInitialState()){
     selectedSpecialityId=0;
    getAllCoursesInDashboard();}
  static GetAllCoursesinDashboardCubit get(context) => BlocProvider.of(context);
  //GetAllCoursesinDashboardModel getAllCoursesinDashboardModel = GetAllCoursesinDashboardModel();


  int? selectedSpecialityId;

  void selectSpeciality(int id) {
    selectedSpecialityId = id;
    emit(SpecialitySelectedState(id)); // Emit state after selecting speciality
    getAllCoursesInDashboard(); // Fetch courses after selecting speciality
  }




  void getAllCoursesInDashboard() {
    emit(GetAllCoursesinDashboardLodingState());

    // قم بإعداد الاستعلام (query) بدون domain_id في البداية
    Map<String, dynamic> query = {
      'Status': saveThing.state_course,
      'Price': saveThing.price_course,
    };

    // إذا كان selectedSpecialityId ليس 0، أضف domain_id إلى الاستعلام
    if (selectedSpecialityId != 0) {
      query['domain_id'] = selectedSpecialityId;
    }

    // إرسال الطلب باستخدام DioHelper
    DioHelper.getData(
      url: 'GetAllCoursesinDashboard',
      query: query, // استخدام الاستعلام الذي تم إعداده مسبقًا
      token: saveThing.token_login,
    ).then((value) {
      final data = value.data;
      List<GetAllCoursesinDashboardModel> courses = [];

      if (data is List) {
        courses = data.map((item) => GetAllCoursesinDashboardModel.fromJson(item)).toList();
      } else if (data is Map) {
        courses = data.values.map((item) => GetAllCoursesinDashboardModel.fromJson(item)).toList();
      }

      emit(GetAllCoursesinDashboardSuccessState(courses));

      if (value.statusCode == 200) {
        print("Data fetched successfully");
      } else {
        print("Error: ${value.data['message']}");
      }
    }).catchError((error) {
      emit(GetAllCoursesinDashboardErrorState(error.toString()));
      if (error is DioException) {
        print("Dio error: ${error.message}");
        print("Error type: ${error.type}");
      } else {
        print("Unexpected error: ${error.toString()}");
      }
    });
  }


}



