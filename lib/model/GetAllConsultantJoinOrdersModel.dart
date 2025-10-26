
class GetAllConsultantJoinOrdersModel {
  List<Consultants>? consultants;

  GetAllConsultantJoinOrdersModel({this.consultants});

  GetAllConsultantJoinOrdersModel.fromJson(Map<String, dynamic> json) {
    consultants = json["consultants"] == null ? null : (json["consultants"] as List).map((e) => Consultants.fromJson(e)).toList();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    if(consultants != null) {
      _data["consultants"] = consultants?.map((e) => e.toJson()).toList();
    }
    return _data;
  }
}

class Consultants {
  int? id;
  String? name;
  String? email;
  String? phoneNumber;
  int? age;
  int? yearsOfExperience;
  String? languages;
  String? country;
  String? aboutYou;
  String? createdAt;
  String? updatedAt;
  List<String>? domainNames;
  List<ConsultantJoinOrderDomain>? consultantJoinOrderDomain;

  Consultants({this.id, this.name, this.email, this.phoneNumber, this.age, this.yearsOfExperience, this.languages, this.country, this.aboutYou, this.createdAt, this.updatedAt, this.domainNames, this.consultantJoinOrderDomain});

  Consultants.fromJson(Map<String, dynamic> json) {
    id = json["id"];
    name = json["Name"];
    email = json["Email"];
    phoneNumber = json["PhoneNumber"];
    age = json["Age"];
    yearsOfExperience = json["YearsOfExperience"];
    languages = json["Languages"];
    country = json["Country"];
    aboutYou = json["AboutYou"];
    createdAt = json["created_at"];
    updatedAt = json["updated_at"];
    domainNames = json["domainNames"] == null ? null : List<String>.from(json["domainNames"]);
    consultantJoinOrderDomain = json["consultant_join_order_domain"] == null ? null : (json["consultant_join_order_domain"] as List).map((e) => ConsultantJoinOrderDomain.fromJson(e)).toList();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["id"] = id;
    _data["Name"] = name;
    _data["Email"] = email;
    _data["PhoneNumber"] = phoneNumber;
    _data["Age"] = age;
    _data["YearsOfExperience"] = yearsOfExperience;
    _data["Languages"] = languages;
    _data["Country"] = country;
    _data["AboutYou"] = aboutYou;
    _data["created_at"] = createdAt;
    _data["updated_at"] = updatedAt;
    if(domainNames != null) {
      _data["domainNames"] = domainNames;
    }
    if(consultantJoinOrderDomain != null) {
      _data["consultant_join_order_domain"] = consultantJoinOrderDomain?.map((e) => e.toJson()).toList();
    }
    return _data;
  }
}

class ConsultantJoinOrderDomain {
  int? id;
  String? domainName;
  String? createdAt;
  String? updatedAt;
  Pivot? pivot;

  ConsultantJoinOrderDomain({this.id, this.domainName, this.createdAt, this.updatedAt, this.pivot});
  ConsultantJoinOrderDomain.fromJson(Map<String, dynamic> json) {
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
  int? consultantJoinOrderId;
  int? domainId;

  Pivot({this.consultantJoinOrderId, this.domainId});

  Pivot.fromJson(Map<String, dynamic> json) {
    consultantJoinOrderId = json["consultant_join_order_id"];
    domainId = json["domain_id"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["consultant_join_order_id"] = consultantJoinOrderId;
    _data["domain_id"] = domainId;
    return _data;
  }
}