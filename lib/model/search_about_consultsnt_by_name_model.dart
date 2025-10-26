class SearchAboutConsultsntByNameModel{
  late String message;
  late List<DataModel>data;
  SearchAboutConsultsntByNameModel.fromJson(Map<String, dynamic> json){
    message = json['message'] ?? '';

    data = [];
    if (json['data'] != null) {
      json['data'].forEach((element){
        data.add(DataModel.fromJson(element));

      });}

  }

}
class DataModel{
  late int id;

  late String full_name;
   String? image_url;
  late int years_of_experience;
  late int follower_count;


  DataModel.fromJson(Map<String, dynamic> json){
    id = json['id'] ?? 0;
    full_name = json['full_name'] ?? '';
    image_url = json['image_url']  is String ? json['image_url'] : null;

    years_of_experience = json['years_of_experience'] ?? 0;
    follower_count = json['follower_count'] ?? 0;



  }
}

