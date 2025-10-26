import 'package:bloc/bloc.dart';
import 'package:flutter_app/bloc/get_all_admin/state_get_all_admin.dart';
import 'package:flutter_app/componennt/Save_thing.dart';
import 'package:flutter_app/model/get_all_admin_model.dart';
import 'package:flutter_app/shared/network/end_point.dart';
import 'package:flutter_app/shared/network/local/Dio_Helper/Dio_Healper.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class getAllAdminCubit extends Cubit<get_all_admin_State> {
  getAllAdminCubit() : super(getAllAdminInitialState());

  static getAllAdminCubit get(context) => BlocProvider.of(context);

  GetAllAdminModel getAllAdminModel = GetAllAdminModel(); // Initialize here

  void getAllAdminData() {
    emit(getAllAdminLodingState());
    DioHelper.getData(
      url: GetAllAdmins,
      token: saveThing.token_login,
    ).then((value) {
      getAllAdminModel = GetAllAdminModel.fromJson(value.data); // Remove 'dynamic'
      print(getAllAdminModel.data);
      print(getAllAdminModel.data![0].fullName);
      print(getAllAdminModel.status);
      print(getAllAdminModel.data?.length);
      print("aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa");

      emit(getAllAdminSuccessState());
    }).catchError((error) {
      print(error.toString());
      emit(getAllAdminErrorState(error));
    });
  }
}
