import 'package:bloc/bloc.dart';
import 'package:flutter_app/bloc/get_admin_by_Id/state_get_admin_by_id.dart';
import 'package:flutter_app/bloc/get_all_admin/state_get_all_admin.dart';
import 'package:flutter_app/componennt/Save_thing.dart';
import 'package:flutter_app/model/ConsultantJoinOrderByIDModel.dart';
import 'package:flutter_app/model/get_admim_by_id_model.dart';
import 'package:flutter_app/model/get_all_admin_model.dart';
import 'package:flutter_app/shared/network/end_point.dart';
import 'package:flutter_app/shared/network/local/Dio_Helper/Dio_Healper.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'stateConsultantJoinOrderById.dart';

class ConsultantJoinOrderByIdCubit extends Cubit<ConsultantJoinOrderByIdState> {
  ConsultantJoinOrderByIdCubit() : super(ConsultantJoinOrderByIdInitialState());

  static ConsultantJoinOrderByIdCubit get(context) => BlocProvider.of(context);

  ConsultantJoinOrderByIDModel consultantJoinOrderByIDModel = ConsultantJoinOrderByIDModel(); // Initialize here

  void getConsultantJoinOrderById() {
    emit(ConsultantJoinOrderByIdLoadingState());
    DioHelper.getData(
      url: 'GetConsultantJoinOrderById/${saveThing.OrderId}',
      token: saveThing.token_login,
    ).then((value) {
      consultantJoinOrderByIDModel = ConsultantJoinOrderByIDModel.fromJson(value.data); // Remove 'dynamic'
      print(consultantJoinOrderByIDModel.id);
      // print(consultantJoinOrderByIDModel.data);
      // print(consultantJoinOrderByIDModel.status);
      // print(consultantJoinOrderByIDModel.data);
      print("aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa");

      emit(ConsultantJoinOrderByIdSuccessState());
    }).catchError((error) {
      print(error.toString());
      emit(ConsultantJoinOrderByIdErrorState(error));
    });
  }}
