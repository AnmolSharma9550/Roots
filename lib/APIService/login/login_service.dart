import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:untitled/models/signUpModel.dart';

import '../../models/login/response/login_response_model.dart';

class ApiService {
  static const String baseUrl = 'http://shozoo.co.in/api/mt3';

  Future<User?> login(String email, String password) async {
    final url = Uri.parse('$baseUrl/login.php');
    print('Requesting URL: $url');

    try {
      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/x-www-form-urlencoded',
        },
        body: {
          'email': email,
          'password': password,
        },
      );

      print('Response status: ${response.statusCode}');
      print('Response body: ${response.body}');

      if (response.statusCode == 200) {
        final responseData = jsonDecode(response.body);
        print('Response Data: $responseData');

        if (responseData['id'] != null) {
          return User.fromJson(responseData);
        } else {
          throw Exception('Invalid login credentials');
        }
      } else {
        throw Exception('Failed to login: ${response.reasonPhrase}');
      }
    } catch (e) {
      print('Error: $e');
      throw e;
    }
  }

  Future<SignUpModel?> SignUp(String first_name, String last_name, String email,
      String password, String gst, String category_id) async {
    final url = Uri.parse('$baseUrl/signup.php');
    print('Requesting URL: $url');

    try {
      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/x-www-form-urlencoded',
        },
        body: {
          'first_name': first_name,
          'last_name': last_name,
          'email': email,
          'password': password,
          'gst': gst,
          'category_id': category_id,
        },
      );

      print('Response status: ${response.statusCode}');
      print('Response body: ${response.body}');

      if (response.statusCode == 200) {
        final responseData = jsonDecode(response.body);
        print('Response Data: $responseData');

        // if (responseData['id'] != null) {
        //   return SignUpModel.fromJson(responseData);
      } else {
        throw Exception('Invalid login credentials');
      }
      // } else {
      //   throw Exception('Failed to login: ${response.reasonPhrase}');
      // }
    } catch (e) {
      print('Error: $e');
      throw e;
    }
    return null;
  }
}
