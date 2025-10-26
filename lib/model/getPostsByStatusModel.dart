class GetPostsByStatusModel {
  bool? success;
  List<Posts>? posts;

  GetPostsByStatusModel({this.success, this.posts});

  GetPostsByStatusModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['posts'] != null) {
      posts = <Posts>[];
      json['posts'].forEach((v) {
        posts!.add(new Posts.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    if (this.posts != null) {
      data['posts'] = this.posts!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Posts {
  int? id;
  bool? isAccepted;
  String? body;
  String? image;
  int? consultantId;
  String? createdAt;
  String? updatedAt;
  Consultant? consultant;

  Posts(
      {this.id,
        this.isAccepted,
        this.body,
        this.image,
        this.consultantId,
        this.createdAt,
        this.updatedAt,
        this.consultant});

  Posts.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    isAccepted = json['isAccepted'];
    body = json['Body'];
    image = json['Image'];
    consultantId = json['consultant_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    consultant = json['consultant'] != null
        ? new Consultant.fromJson(json['consultant'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['isAccepted'] = this.isAccepted;
    data['Body'] = this.body;
    data['Image'] = this.image;
    data['consultant_id'] = this.consultantId;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    if (this.consultant != null) {
      data['consultant'] = this.consultant!.toJson();
    }
    return data;
  }
}

class Consultant {
  int? id;
  int? userId;
  String? image;
  String? fullName;

  Consultant({this.id, this.userId, this.image, this.fullName});

  Consultant.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    image = json['Image'];
    fullName = json['FullName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['user_id'] = this.userId;
    data['Image'] = this.image;
    data['FullName'] = this.fullName;
    return data;
  }
}
