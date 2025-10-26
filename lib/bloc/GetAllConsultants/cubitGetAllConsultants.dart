import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter_app/bloc/GetAllCoursesinDashboard/stateGetAllCoursesinDashboard.dart';
import 'package:flutter_app/componennt/Save_thing.dart';
import 'package:flutter_app/shared/network/local/Dio_Helper/Dio_Healper.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../model/GetAllConsultantsModel.dart';
import '../GetAllConsultants/StateGetAllConsultants.dart';
class GetAllConsultantsDashboardCubit extends Cubit<GetAllConsultantsState> {
  GetAllConsultantsDashboardCubit() : super(GetAllConsultantsInitialState()){
    selectedSpecialityId=0;
    getAllConsultants();}
  static GetAllConsultantsDashboardCubit get(context) => BlocProvider.of(context);
  //GetAllCoursesinDashboardModel getAllCoursesinDashboardModel = GetAllCoursesinDashboardModel();


  int? selectedSpecialityId;

  void selectSpeciality(int id) {
    selectedSpecialityId = id;
    emit(GetAllConsultantsSpecialitySelectedState(id)); // Emit state after selecting speciality
    getAllConsultants(); // Fetch courses after selecting speciality
  }
  GetAllConsultantsModel getAllConsultantsModel = GetAllConsultantsModel(); // Initialize here




  void getAllConsultants() {
    emit(GetAllConsultantsLoadingState());

    // إعداد الرابط الأساسي
    String url = 'http://192.168.100.118:8000/api/GetAllConsultants';

    // إضافة معامل `domin_id` إذا كان `selectedSpecialityId` ليس 0
    if (selectedSpecialityId != 0) {
      url += '?DomainId=$selectedSpecialityId';
    }

    // إرسال الطلب باستخدام DioHelper
    DioHelper.getData(
      url: url, // استخدام الرابط المعد مسبقًا
      token: saveThing.token_login,
    ).then((value) {
      // final data = value.data;
      // List<ConsultantsConsultants> Consultants = [];
      //
      // if (data is List) {
      //   Consultants = data.map((item) => ConsultantsConsultants.fromJson(item)).toList();
      // } else if (data is Map) {
      //   Consultants = data.values.map((item) => ConsultantsConsultants.fromJson(item)).toList();
      // }
      getAllConsultantsModel=GetAllConsultantsModel.fromJson(value.data);
      print("aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa");
      print(getAllConsultantsModel.consultants!.length);
      emit(GetAllConsultantsSuccessState());

      if (value.statusCode == 200) {
        print("Data fetched successfully");
      } else {
        print("Error: ${value.data['message']}");
      }
    }).catchError((error) {
      emit(GetAllConsultantsErrorState(error.toString()));
      if (error is DioException) {
        print("Dio error: ${error.message}");
        print("Error type: ${error.type}");
      } else {
        print("Unexpected error: ${error.toString()}");
      }
    });
  }



}



