// class GetAllCoursesinDashboardModel {
//   List<AllCoursesinDashboardModel>? data;
//
//   GetAllCoursesinDashboardModel({this.data});
//
//   GetAllCoursesinDashboardModel.fromJson(List<dynamic> jsonList) {
//     data = <AllCoursesinDashboardModel>[];
//     jsonList.forEach((element) {
//       data!.add(AllCoursesinDashboardModel.fromJson(element));
//     });
//   }
//
//
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     if (this.data != null) {
//       data['data'] = this.data!.map((v) => v.toJson()).toList();
//     }
//     return data;
//   }
// }
//
//
//   class  AllCoursesinDashboardModel {
//
//     int? id;
//     String? courseName;
//     String? coverPhoto;
//     String? description;
//     String? price;
//     Null? isAccepted;
//     int ?consultantId;
//     int? domainId;
//     String? createdAt;
//     String? updatedAt;
//     String? consultantName;
//
//     AllCoursesinDashboardModel({this.id,
//       this.courseName,
//       this.coverPhoto,
//       this.description,
//       this.price,
//       this.isAccepted,
//       this.consultantId,
//       this.domainId,
//       this.createdAt,
//       this.updatedAt,
//       this.consultantName});
//
//     AllCoursesinDashboardModel.fromJson(Map<String, dynamic> json) {
//       id = json['id'];
//       courseName = json['CourseName'];
//       coverPhoto = json['CoverPhoto'];
//       description = json['Description'];
//       price = json['Price'];
//       isAccepted = json['isAccepted'];
//       consultantId = json['consultant_id'];
//       domainId = json['domain_id'];
//       createdAt = json['created_at'];
//       updatedAt = json['updated_at'];
//       consultantName = json['ConsultantName'];
//     }
//
//     Map<String, dynamic> toJson() {
//       final Map<String, dynamic> data = new Map<String, dynamic>();
//       data['id'] = this.id;
//       data['CourseName'] = this.courseName;
//       data['CoverPhoto'] = this.coverPhoto;
//       data['Description'] = this.description;
//       data['Price'] = this.price;
//       data['isAccepted'] = this.isAccepted;
//       data['consultant_id'] = this.consultantId;
//       data['domain_id'] = this.domainId;
//       data['created_at'] = this.createdAt;
//       data['updated_at'] = this.updatedAt;
//       data['ConsultantName'] = this.consultantName;
//       return data;
//     }
//
//   }
class GetAllCoursesinDashboardModel{
  late int id;
  late String courseName;
  String? coverPhoto;
  late String description;
  late  String price;
  dynamic? isAccepted; // يمكن أن يكون قيمة من نوع Null أو أي نوع آخر حسب البيانات
  late int consultantId;
  late  int domainId;
  late String createdAt;
  late String updatedAt;
  late String consultantName;

  // GetAllCoursesinDashboardModel({
  //   this.id,
  //   this.courseName,
  //   this.coverPhoto,
  //   this.description,
  //   this.price,
  //   this.isAccepted,
  //   this.consultantId,
  //   this.domainId,
  //   this.createdAt,
  //   this.updatedAt,
  //   this.consultantName,
  // });

  GetAllCoursesinDashboardModel.fromJson(Map<String, dynamic> json) {
    id = json['id']?? 0;
    courseName = json['CourseName']?? '';
    coverPhoto = json['CoverPhoto'];
    description = json['Description']?? '';
    price = json['Price'] ?? 0;
    isAccepted = json['isAccepted'];
    consultantId = json['consultant_id']?? 0;
    domainId = json['domain_id']?? 0;
    createdAt = json['created_at']?? '';
    updatedAt = json['updated_at']?? '';
    consultantName = json['ConsultantName']?? '';
  }


}