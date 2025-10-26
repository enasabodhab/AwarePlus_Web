import 'package:bloc/bloc.dart';
import 'package:flutter_app/bloc/get_admin_by_Id/state_get_admin_by_id.dart';
import 'package:flutter_app/bloc/get_all_admin/state_get_all_admin.dart';
import 'package:flutter_app/componennt/Save_thing.dart';
import 'package:flutter_app/model/get_admim_by_id_model.dart';
import 'package:flutter_app/model/get_all_admin_model.dart';
import 'package:flutter_app/shared/network/end_point.dart';
import 'package:flutter_app/shared/network/local/Dio_Helper/Dio_Healper.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class getAdminByIdCubit extends Cubit<get_admin_by_id_State> {
  getAdminByIdCubit() : super(get_admin_by_idInitialState());

  static getAdminByIdCubit get(context) => BlocProvider.of(context);

  Get_Admin_by_id_model get_Admin_by_id_model = Get_Admin_by_id_model(); // Initialize here

  void getAdmin() {
    emit(get_admin_by_idLodingState());
    DioHelper.getData(
      url: 'GetAdminByID/${saveThing.AdminId}',
      token: saveThing.token_login,
    ).then((value) {
      get_Admin_by_id_model = Get_Admin_by_id_model.fromJson(value.data); // Remove 'dynamic'
      print(get_Admin_by_id_model.data?.fullName);
      print(get_Admin_by_id_model.data);
      print(get_Admin_by_id_model.status);
      print(get_Admin_by_id_model.data);
      print("aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa");

      emit(get_admin_by_idSuccessState());
    }).catchError((error) {
      print(error.toString());
      emit(get_admin_by_idErrorState(error));
    });
  }}
