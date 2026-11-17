import 'dart:convert';

import 'package:belajarflutter/helpers/api.dart';
import 'package:belajarflutter/helpers/api_url.dart';
import 'package:belajarflutter/model/login.dart';

class LoginBloc {
  static Future<Login> login({String? email, String? password}) async {
    const String apiUrl = ApiUrl.login;
    final body = {'email': email, 'password': password};
    final response = await Api().post(apiUrl, body);
    final jsonObj = json.decode(response.body);
    return Login.fromJson(jsonObj);
  }
}
