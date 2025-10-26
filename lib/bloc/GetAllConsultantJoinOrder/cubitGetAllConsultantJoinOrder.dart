import 'package:bloc/bloc.dart';
import 'package:flutter_app/bloc/GetAllConsultantJoinOrder/StateGetAllConsultantJoinOrder.dart';
import 'package:flutter_app/bloc/get_all_admin/state_get_all_admin.dart';
import 'package:flutter_app/componennt/Save_thing.dart';
import 'package:flutter_app/model/GetAllConsultantJoinOrdersModel.dart';
import 'package:flutter_app/model/get_all_admin_model.dart';
import 'package:flutter_app/shared/network/end_point.dart';
import 'package:flutter_app/shared/network/local/Dio_Helper/Dio_Healper.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
class GetAllConsultantJoinOrdersCubit extends Cubit<GetAllConsultantJoinOrderState> {
  GetAllConsultantJoinOrdersCubit() : super(GetAllConsultantJoinOrderInitialState());

  static GetAllConsultantJoinOrdersCubit get(context) => BlocProvider.of(context);

  GetAllConsultantJoinOrdersModel getAllConsultantJoinOrdersModel = GetAllConsultantJoinOrdersModel();

  void getGetAllConsultantJoinOrder() {
    emit(GetAllConsultantJoinOrderLodingState());
    DioHelper.getData(
      url: 'GetAllConsultantJoinOrders',
      token: saveThing.token_login,
    ).then((value) {
      getAllConsultantJoinOrdersModel = GetAllConsultantJoinOrdersModel.fromJson(value.data);
      print(getAllConsultantJoinOrdersModel.consultants!.length);
      print(getAllConsultantJoinOrdersModel.consultants);
      print(getAllConsultantJoinOrdersModel.consultants![0].name);

      emit(GetAllConsultantJoinOrderSuccessState());
    }).catchError((error) {
      print(error.toString());
      emit(GetAllConsultantJoinOrderErrorState(error.toString()));
    });
  }
}



