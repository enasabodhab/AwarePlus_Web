class GetReviewsConsultantModel {
  late int review_id;
  late String review;
  late String user_name;



  GetReviewsConsultantModel.fromJson(Map<String, dynamic> json) {
    review_id = json['review_id'] ?? 0;
    review = json['review'] ?? '';
    user_name = json['user_name'] ?? '';


  }
}