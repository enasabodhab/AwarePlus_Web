class Get_Admin_by_id_model {
  String? status;
  Data? data;

  Get_Admin_by_id_model({this.status, this.data});

  factory Get_Admin_by_id_model.fromJson(Map<String, dynamic> json) {
    return Get_Admin_by_id_model(
      status: json['status'],
      data: json['data'] != null ? Data.fromJson(json['data']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  int? id;
  String? fullName;
  String? email;
  dynamic emailVerifiedAt; // استخدام dynamic بدلاً من Null
  int? roleId;
  String? createdAt;
  String? updatedAt;
  dynamic stripeId; // استخدام dynamic بدلاً من Null
  dynamic pmType; // استخدام dynamic بدلاً من Null
  dynamic pmLastFour; // استخدام dynamic بدلاً من Null
  dynamic trialEndsAt; // استخدام dynamic بدلاً من Null

  Data({
    this.id,
    this.fullName,
    this.email,
    this.emailVerifiedAt,
    this.roleId,
    this.createdAt,
    this.updatedAt,
    this.stripeId,
    this.pmType,
    this.pmLastFour,
    this.trialEndsAt,
  });

  factory Data.fromJson(Map<String, dynamic> json) {
    return Data(
      id: json['id'],
      fullName: json['FullName'],
      email: json['email'],
      emailVerifiedAt: json['Email_verified_at'],
      roleId: json['role_id'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      stripeId: json['stripe_id'],
      pmType: json['pm_type'],
      pmLastFour: json['pm_last_four'],
      trialEndsAt: json['trial_ends_at'],
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['id'] = this.id;
    data['FullName'] = this.fullName;
    data['email'] = this.email;
    data['Email_verified_at'] = this.emailVerifiedAt;
    data['role_id'] = this.roleId;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['stripe_id'] = this.stripeId;
    data['pm_type'] = this.pmType;
    data['pm_last_four'] = this.pmLastFour;
    data['trial_ends_at'] = this.trialEndsAt;
    return data;
  }
}
