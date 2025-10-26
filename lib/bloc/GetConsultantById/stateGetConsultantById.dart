
import 'package:flutter_app/model/login_model.dart';

abstract class stateGetConsultantById{}
class GetConsultantByIdInitialState extends stateGetConsultantById{}

class GetConsultantByIdLoadingState extends stateGetConsultantById{}

class GetConsultantByIdSuccessState extends stateGetConsultantById{

}

class GetConsultantByIdErrorState extends stateGetConsultantById{
  final String error;
  GetConsultantByIdErrorState(this.error);
}
class RatingConsultantProfaileForUserLoadingState extends stateGetConsultantById {}

class RatingConsultantProfaileForUserSuccessState extends stateGetConsultantById {}

class RatingConsultantProfaileForUserErrorState extends stateGetConsultantById {
  final String error;

  RatingConsultantProfaileForUserErrorState(this.error);
}
class AboutConsultantProfaileForUserLoadingState extends stateGetConsultantById {}

class AboutConsultantProfaileForUserSuccessState extends stateGetConsultantById {}

class AboutConsultantProfaileForUserErrorState extends stateGetConsultantById {
  final String error;

  AboutConsultantProfaileForUserErrorState(this.error);
}
