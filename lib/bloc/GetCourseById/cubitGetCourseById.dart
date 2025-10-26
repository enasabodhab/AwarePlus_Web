import 'package:bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../componennt/Save_thing.dart';
import '../../model/GetCourseByIDModel.dart';
import '../../shared/network/local/Dio_Helper/Dio_Healper.dart';
import 'StateGetCourseById.dart';

class GetCourseByIdCubit extends Cubit<StateGetCourseByIdState> {
  GetCourseByIdCubit() : super(StateGetCourseByIdInitialState());

  static GetCourseByIdCubit get(context) => BlocProvider.of(context);

  GetCourseById GetCourseByIdModel = GetCourseById(); // Initialize here

  void getCourseById() {
    emit(StateGetCourseByIdLoadingState());
    DioHelper.getData(
      url: 'GetCourseByID/${saveThing.coursId}',
      token: saveThing.token_login,
    ).then((value) {
      GetCourseByIdModel = GetCourseById.fromJson(value.data); // Remove 'dynamic'
      // print(GetCourseByIdModel.id);
      // print(GetCourseByIdModel.videos![0]);
      //  print(GetCourseByIdModel.consultantName);
      // print(GetCourseByIdModel.courseName);
      // print(consultantJoinOrderByIDModel.status);
      // print(consultantJoinOrderByIDModel.data);
      print("aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa");

      emit(StateGetCourseByIdSuccessState());
    }).catchError((error) {
      print(error.toString());
      emit(StateGetCourseByIdErrorState(error));
    });
  }}
