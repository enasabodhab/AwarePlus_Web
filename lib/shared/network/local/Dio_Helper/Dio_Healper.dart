import 'package:dio/dio.dart';
import 'package:flutter_app/componennt/Save_thing.dart';

class DioHelper {
  static Dio? dio;

  static init() {
    dio = Dio(BaseOptions(
      baseUrl: 'http://192.168.251.118:8000/api/',
      receiveDataWhenStatusError: true,
    ));
  }

  static Future<Response> getData({
    required String url,
    Map<String, dynamic>? query,
    String lang = 'en',
    dynamic token,
  }) async {
    dio!.options.headers = {
      'Content-Type': 'application/json',
      'lang': lang,
      'Authorization': 'Bearer ${token}'
    };
    return await dio!.get(url, queryParameters: query);
  }

  static Future<Response> postData({
    required String url,
    Map<String, dynamic>? query,
    dynamic data, // يجب أن يكون من نوع FormData
    dynamic token,
    String lang = 'en',
  }) async {
    dio!.options.headers = {
      'Authorization': 'Bearer ${token}',
      'Content-Type': data is FormData ? 'multipart/form-data' : 'application/json',
      'lang': lang,
    };
    return await dio!.post(
      url,
      queryParameters: query,
      data: data,
    );
  }

  static Future<Response> putData({
    required String url,
    Map<String, dynamic>? query,
     Map<String, dynamic>? data,
    dynamic token,
    String lang = 'en',
  }) async {
    dio!.options.headers = {
      'Content-Type': 'application/json',
      'lang': lang,
      'Authorization': 'Bearer ${token}'
    };
    return await dio!.put(
      url,
      queryParameters: query,
      data: data,
    );
  }

  static Future<Response> deleteData({
    required String url,
    Map<String, dynamic>? query,
    String lang = 'en',
    dynamic token,
  }) async {
    dio!.options.headers = {
      'Content-Type': 'application/json',
      'lang': lang,
      'Authorization': 'Bearer ${token}'
    };
    return await dio!.delete(
      url,
      queryParameters: query,
    );
  }

  // Add consultant function
  static Future<Response> addConsultant({
    required String fullName,
    required String email,
    required String password,
    required int age,
    required String country,
    required int yearsOfExperience,
    required String phoneNumber,
    required String aboutYou,
    required List<int> languages,
    required List<int> domains,
  }) async {
    FormData formData = FormData.fromMap({
      'FullName': fullName,
      'email': email,
      'password': password,
      'Age': age,
      'Country': country,
      'YearsOfExperience': yearsOfExperience,
      'PhoneNumber': phoneNumber,
      'AboutYou': aboutYou,
      'languages': languages,
      'domains': domains,
    });

    dio!.options.headers = {
      'Authorization': 'Bearer ${saveThing.token_login}',
      'Content-Type': 'multipart/form-data',
    };

    return await dio!.post('AddConsultant', data: formData);
  }
}
