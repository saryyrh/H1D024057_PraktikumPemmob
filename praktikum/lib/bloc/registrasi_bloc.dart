import 'dart:convert';

import 'package:belajarflutter/helpers/api.dart';
import 'package:belajarflutter/helpers/api_url.dart';
import 'package:belajarflutter/model/registrasi.dart';

class RegistrasiBloc {
  static Future<Registrasi> registrasi({
    String? nama,
    String? email,
    String? password,
  }) async {
    const String apiUrl = ApiUrl.registrasi;
    final body = {'nama': nama, 'email': email, 'password': password};
    final response = await Api().post(apiUrl, body);
    final jsonObj = json.decode(response.body);
    return Registrasi.fromJson(jsonObj);
  }
}
