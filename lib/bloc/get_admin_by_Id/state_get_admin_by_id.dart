
import 'package:flutter_app/model/login_model.dart';

abstract class get_admin_by_id_State{}
class get_admin_by_idInitialState extends get_admin_by_id_State{}

class get_admin_by_idLodingState extends get_admin_by_id_State{}

class get_admin_by_idSuccessState extends get_admin_by_id_State{

}

class get_admin_by_idErrorState extends get_admin_by_id_State{
  final String error;
  get_admin_by_idErrorState(this.error);
}

