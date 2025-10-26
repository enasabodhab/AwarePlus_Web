
class GetConsultantByIdModel {
  String? status;
  Data? data;

  GetConsultantByIdModel({this.status, this.data});

  GetConsultantByIdModel.fromJson(Map<String, dynamic> json) {
    status = json["status"];
    data = json["data"] == null ? null : Data.fromJson(json["data"]);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["status"] = status;
    if(data != null) {
      _data["data"] = data?.toJson();
    }
    return _data;
  }
}

class Data {
  int? id;
  int? userId;
  String? image;
  int? age;
  int? paidFees;
  String? country;
  int? yearsOfExperience;
  String? phoneNumber;
  dynamic availableTime;
  String? aboutYou;
  dynamic sessionPrice;
  String? createdAt;
  String? updatedAt;
  String? fullName;
  int? numberOfFollowers;
  List<String>? domainNames;
  List<Domains>? domains;

  Data({this.id, this.userId, this.image, this.age, this.country, this.yearsOfExperience, this.phoneNumber, this.availableTime, this.aboutYou, this.sessionPrice, this.createdAt, this.updatedAt, this.fullName, this.numberOfFollowers, this.domainNames, this.domains});

  Data.fromJson(Map<String, dynamic> json) {
    id = json["id"];
    userId = json["user_id"];
    image = json["Image"];
    age = json["Age"];
    country = json["Country"];
    yearsOfExperience = json["YearsOfExperience"];
    phoneNumber = json["PhoneNumber"];
    availableTime = json["AvailableTime"];
    aboutYou = json["AboutYou"];
    sessionPrice = json["SessionPrice"];
    createdAt = json["created_at"];
    updatedAt = json["updated_at"];
    fullName = json["FullName"];
    paidFees = json["paidFees"];
    numberOfFollowers = json["numberOfFollowers"];
    domainNames = json["domainNames"] == null ? null : List<String>.from(json["domainNames"]);
    domains = json["domains"] == null ? null : (json["domains"] as List).map((e) => Domains.fromJson(e)).toList();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["id"] = id;
    _data["user_id"] = userId;
    _data["Image"] = image;
    _data["Age"] = age;
    _data["Country"] = country;
    _data["YearsOfExperience"] = yearsOfExperience;
    _data["PhoneNumber"] = phoneNumber;
    _data["AvailableTime"] = availableTime;
    _data["AboutYou"] = aboutYou;
    _data["paidFees"] = paidFees;
    _data["SessionPrice"] = sessionPrice;
    _data["created_at"] = createdAt;
    _data["updated_at"] = updatedAt;
    _data["FullName"] = fullName;
    _data["numberOfFollowers"] = numberOfFollowers;
    if(domainNames != null) {
      _data["domainNames"] = domainNames;
    }
    if(domains != null) {
      _data["domains"] = domains?.map((e) => e.toJson()).toList();
    }
    return _data;
  }
}

class Domains {
  int? id;
  String? domainName;
  String? createdAt;
  String? updatedAt;
  Pivot? pivot;

  Domains({this.id, this.domainName, this.createdAt, this.updatedAt, this.pivot});

  Domains.fromJson(Map<String, dynamic> json) {
    id = json["id"];
    domainName = json["DomainName"];
    createdAt = json["created_at"];
    updatedAt = json["updated_at"];
    pivot = json["pivot"] == null ? null : Pivot.fromJson(json["pivot"]);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["id"] = id;
    _data["DomainName"] = domainName;
    _data["created_at"] = createdAt;
    _data["updated_at"] = updatedAt;
    if(pivot != null) {
      _data["pivot"] = pivot?.toJson();
    }
    return _data;
  }
}

class Pivot {
  int? consultantId;
  int? domainId;

  Pivot({this.consultantId, this.domainId});

  Pivot.fromJson(Map<String, dynamic> json) {
    consultantId = json["consultant_id"];
    domainId = json["domain_id"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["consultant_id"] = consultantId;
    _data["domain_id"] = domainId;
    return _data;
  }
}