
class GetAboutConsultantModel{
  late int years_of_experience;
  late String country;
  late int age;
  late String phone_number;
    dynamic session_price;
   String? available_time;

  late List<String> domains;
  late List<String> languages;


  GetAboutConsultantModel.fromJson(Map<String, dynamic> json){
    years_of_experience = json['years_of_experience'] ?? 0;
    country = json['country'] ?? '';
    age = json['age'] ?? 0;
    phone_number = json['phone_number'] ?? '';
    session_price = json['session_price'] ;
    available_time = json['available_time'] ;
    domains = List<String>.from(json['domains'] ?? []);
    languages = List<String>.from(json['languages'] ?? []);



  }
}
