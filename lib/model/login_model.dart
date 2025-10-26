class LoginModel{
late String status;
late UserData user;
late Authorisation authorisation;
LoginModel.fromJson(Map<String, dynamic> json){
  status= json['status'];
  user= (json['user'] != null ? UserData.fromJson(json['user']) : null)! ;
  authorisation= (json['authorisation'] != null ?Authorisation.fromJson(json['authorisation']): null)!;



}


}
class UserData{
  late int id ;
  late String FullName;
  late String email;
  late int role_id;
  late String created_at;
  late String updated_at;

 UserData.fromJson(Map<String, dynamic> json){
   id= json['id'];
      FullName= json['FullName'];
      email= json['email'];
      role_id= json['role_id'];
      created_at= json['created_at'];
      updated_at= json['updated_at'];


 }




}

class Authorisation{

  late String token;
  late String type;


  Authorisation.fromJson(Map<String, dynamic> json){
    token= json['token'];
    type= json['type'];



  }



}