

import 'package:bloc/bloc.dart';
import 'package:flutter_app/bloc/GetConsultantById/stateGetConsultantById.dart';
import 'package:flutter_app/model/get_about_consultant_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../componennt/Save_thing.dart';
import '../../model/GetConsultantByIDModel.dart';
import '../../model/get_reviews_consultant_model.dart';
import '../../shared/network/local/Dio_Helper/Dio_Healper.dart';

class ConsultantByIdCubit extends Cubit<stateGetConsultantById> {
  ConsultantByIdCubit() : super(GetConsultantByIdInitialState());

  static ConsultantByIdCubit get(context) => BlocProvider.of(context);

  GetConsultantByIdModel getConsultantByIdModel = GetConsultantByIdModel(); // Initialize here
  List<GetReviewsConsultantModel> ratings = [];
  GetAboutConsultantModel? aboutConsultantModel;
  void getConsultantById() {
    emit(GetConsultantByIdLoadingState());
    DioHelper.getData(
      url: 'GetConsultantByID/${saveThing.GetConsultantID}',
      token: saveThing.token_login,
    ).then((value) {
      getConsultantByIdModel = GetConsultantByIdModel.fromJson(value.data); // Remove 'dynamic'
      print(getConsultantByIdModel.data!.id);
      // print(consultantJoinOrderByIDModel.data);
      // print(consultantJoinOrderByIDModel.status);
      // print(consultantJoinOrderByIDModel.data);
      print("aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa");

      emit(GetConsultantByIdSuccessState());
    }).catchError((error) {
      print(error.toString());
      emit(GetConsultantByIdErrorState(error));
    });
  }
  // void getRatingConsultsntsById(){
  //   emit(RatingConsultantProfaileForUserLoadingState());
  //   DioHelper.getData(
  //     url: 'GetReviewConsultan/${saveThing.consultantId}',
  //     token: saveThing.token_login,
  //
  //
  //   ).then(
  //           (value){
  //         final data = value.data;
  //
  //
  //         if (data is List) {
  //           ratings = data.map((item) => GetReviewsConsultantModel.fromJson(item)).toList();
  //         }
  //
  //
  //         emit(RatingConsultantProfaileForUserSuccessState());
  //
  //       }
  //   ).catchError((error){
  //
  //
  //     print(error.toString());
  //
  //     emit(RatingConsultantProfaileForUserErrorState(error));
  //   }
  //   );
  // }
  //
  // void getAboutConsultantById(){
  //   emit(AboutConsultantProfaileForUserLoadingState());
  //   DioHelper.getData(
  //     url: 'getAboutConsultant/${saveThing.consultantId}',
  //     token: saveThing.token_login,
  //
  //
  //   ).then(
  //           (value){
  //         aboutConsultantModel=GetAboutConsultantModel.fromJson(value.data);
  //         print(aboutConsultantModel!.domains);
  //         print(aboutConsultantModel!.languages);
  //         print(aboutConsultantModel!.phone_number);
  //
  //
  //
  //
  //
  //         emit(AboutConsultantProfaileForUserSuccessState());
  //
  //       }
  //   ).catchError((error){
  //
  //
  //     print(error.toString());
  //
  //     emit(AboutConsultantProfaileForUserErrorState(error));
  //   }
  //   );
  // }

}
