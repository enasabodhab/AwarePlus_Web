class GetAllConsultantsModel {
  List<Consultants>? consultants;

  GetAllConsultantsModel({this.consultants});

  GetAllConsultantsModel.fromJson(Map<String, dynamic> json) {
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
  int? userId;
  String? image;
  int? age;
  String? country;
  int? yearsOfExperience;
  String? phoneNumber;
  dynamic availableTime;
  String? aboutYou;
  dynamic sessionPrice;
  String? createdAt;
  String? updatedAt;
  String? fullName;
   bool? is_follower;
   bool? is_favorite;
  int ? paidFees ;
  List<String>? domainNames;
  int? numberOfFollowers;
  List<Domains>? domains;

  Consultants({this.id, this.userId, this.image, this.age, this.country, this.yearsOfExperience, this.phoneNumber, this.availableTime, this.aboutYou, this.sessionPrice, this.createdAt, this.updatedAt, this.fullName, this.domainNames, this.numberOfFollowers, this.domains,this.is_favorite,this.is_follower});

  Consultants.fromJson(Map<String, dynamic> json) {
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
    is_follower = json['is_follower'];
    is_favorite = json['is_favorite'] ;
    int ? paidFees ;
    domainNames = json["domainNames"] == null ? null : List<String>.from(json["domainNames"]);
    numberOfFollowers = json["numberOfFollowers"];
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
    _data["SessionPrice"] = sessionPrice;
    _data["created_at"] = createdAt;
    _data["updated_at"] = updatedAt;
    _data["FullName"] = fullName;
    _data["paidFees"] = paidFees;
    if(domainNames != null) {
      _data["domainNames"] = domainNames;
    }
    _data["numberOfFollowers"] = numberOfFollowers;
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