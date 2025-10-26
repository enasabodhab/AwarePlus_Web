
import 'package:flutter_app/model/login_model.dart';

abstract class get_all_admin_State{}
class getAllAdminInitialState extends get_all_admin_State{}

class getAllAdminLodingState extends get_all_admin_State{}

class getAllAdminSuccessState extends get_all_admin_State{

}

class getAllAdminErrorState extends get_all_admin_State{
  final String error;
  getAllAdminErrorState(this.error);
}

