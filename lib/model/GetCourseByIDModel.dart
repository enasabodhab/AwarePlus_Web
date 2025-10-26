
class GetCourseById {
  int? id;
  String? courseName;
  String? coverPhoto;
  String? description;
  String? price;
  dynamic isAccepted;
  int? consultantId;
  int? domainId;
  String? createdAt;
  String? updatedAt;
  String? consultantName;
  List<Videos>? videos;

  GetCourseById({this.id, this.courseName, this.coverPhoto, this.description, this.price, this.isAccepted, this.consultantId, this.domainId, this.createdAt, this.updatedAt, this.consultantName, this.videos});

  GetCourseById.fromJson(Map<String, dynamic> json) {
    id = json["id"];
    courseName = json["CourseName"];
    coverPhoto = json["CoverPhoto"];
    description = json["Description"];
    price = json["Price"];
    isAccepted = json["isAccepted"];
    consultantId = json["consultant_id"];
    domainId = json["domain_id"];
    createdAt = json["created_at"];
    updatedAt = json["updated_at"];
    consultantName = json["ConsultantName"];
    videos = json["videos"] == null ? null : (json["videos"] as List).map((e) => Videos.fromJson(e)).toList();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["id"] = id;
    _data["CourseName"] = courseName;
    _data["CoverPhoto"] = coverPhoto;
    _data["Description"] = description;
    _data["Price"] = price;
    _data["isAccepted"] = isAccepted;
    _data["consultant_id"] = consultantId;
    _data["domain_id"] = domainId;
    _data["created_at"] = createdAt;
    _data["updated_at"] = updatedAt;
    _data["ConsultantName"] = consultantName;
    if(videos != null) {
      _data["videos"] = videos?.map((e) => e.toJson()).toList();
    }
    return _data;
  }
}

class Videos {
  int? id;
  String? videoName;
  String? url;
  int? videoNumber;
  int? courseId;
  String? createdAt;
  String? updatedAt;

  Videos({this.id, this.videoName, this.url, this.videoNumber, this.courseId, this.createdAt, this.updatedAt});

  Videos.fromJson(Map<String, dynamic> json) {
    id = json["id"];
    videoName = json["VideoName"];
    url = json["URL"];
    videoNumber = json["VideoNumber"];
    courseId = json["course_id"];
    createdAt = json["created_at"];
    updatedAt = json["updated_at"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["id"] = id;
    _data["VideoName"] = videoName;
    _data["URL"] = url;
    _data["VideoNumber"] = videoNumber;
    _data["course_id"] = courseId;
    _data["created_at"] = createdAt;
    _data["updated_at"] = updatedAt;
    return _data;
  }
}