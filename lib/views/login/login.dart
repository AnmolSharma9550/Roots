import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:untitled/Welcome.dart';
import 'package:untitled/signUp.dart';

import '../../APIService/login/login_service.dart';
import '../../models/login/response/login_response_model.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  String _errorMessage = '';
  bool _showPassword = false;
  var _firstController = TextEditingController();
  var _secondController = TextEditingController();
  final ApiService _apiService = ApiService();

  void _validation() {
    String email = _firstController.text.toString();
    String password = _secondController.text.toString();
    _login(email, password);
  }

  void _login(String email, String password) async {
    try {
      User? user = await _apiService.login(email, password);

      String? FirstName = user?.firstName.toString();
      String? LastName = user?.lastName.toString();
      String? Email = user?.email.toString();
      String? Password = user?.password.toString();
      String? Gst = user?.gst.toString();
      String? Category = user?.categoryId.toString();

      if (user != null) {
        final SharedPreferences prefs = await SharedPreferences.getInstance();
        await prefs.setBool('isLogin', true);

        await prefs.setString('firstName', FirstName ?? '');
        await prefs.setString('lastName', LastName ?? '');
        await prefs.setString('email', Email ?? '');
        await prefs.setString('password', Password ?? '');
        await prefs.setString('gst', Gst ?? '');
        await prefs.setString('category', Category ?? '');

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const Welcome()),
        );

        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text('Logged in'),
          duration: Duration(seconds: 2),
        ));
      } else {
        // Show error message
        setState(() {
          _errorMessage = 'Invalid login credentials';
        });
      }
    } catch (e) {
      // Show error message
      setState(() {
        _errorMessage = e.toString();
      });
    }
  }

  // void _validation(){
  //   setState(() async {
  //     var first = _firstController.text.length;
  //     var second = _secondController.text.length;
  //
  //     if(first == 10 && second >=6 && second <= 16){
  //       final SharedPreferences prefs = await SharedPreferences.getInstance();
  //       await prefs.setBool('isLogin', true);
  //
  //       Navigator.push(context,
  //           MaterialPageRoute(builder: (context) => Welcome()),
  //       );
  //
  //       ScaffoldMessenger.of(context).showSnackBar(
  //           SnackBar(content: Text('Logged in'),
  //             duration: Duration(seconds: 2),)
  //       );
  //     }else {
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         SnackBar(content: Text('Enter valid Details !'),
  //         duration: Duration(seconds: 2),)
  //       );
  //     }
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffc0edee),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 25, right: 25, top: 60),
              child: Column(
                children: [
                  Image.asset(
                    'assets/images/login.png',
                    height: MediaQuery.sizeOf(context).height / 3,
                    width: MediaQuery.sizeOf(context).width,
                  ),
                  Container(
                    height: MediaQuery.sizeOf(context).height / 2 + 50,
                    width: MediaQuery.sizeOf(context).width,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(9),
                      color: Colors.white,
                    ),
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: Text(
                            'Sign in',
                            style: TextStyle(
                              color: Colors.blue,
                              fontSize: 25,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 20,
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 25, right: 25),
                          child: TextField(
                            // maxLength: 10,
                            controller: _firstController,
                            // keyboardType: TextInputType.number,
                            cursorColor: Colors.black54,
                            decoration: InputDecoration(
                              focusedBorder: UnderlineInputBorder(
                                borderSide: BorderSide(color: Colors.blue),
                              ),
                              prefixIcon: Icon(Icons.email),
                              hintText: 'E-Mail',
                              hintStyle: TextStyle(color: Colors.grey),
                              iconColor: Colors.grey,
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 30,
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 25, right: 25),
                          child: TextField(
                            maxLength: 16,
                            obscureText: !this._showPassword,
                            controller: _secondController,
                            cursorColor: Colors.black54,
                            decoration: InputDecoration(
                              focusedBorder: UnderlineInputBorder(
                                borderSide: BorderSide(color: Colors.blue),
                              ),
                              prefixIcon: Icon(Icons.lock),
                              hintText: 'Password',
                              suffixIcon: IconButton(
                                onPressed: () {
                                  setState(() =>
                                      this._showPassword = !this._showPassword);
                                },
                                icon: Icon(
                                  Icons.remove_red_eye,
                                  color: this._showPassword
                                      ? Colors.blue
                                      : Colors.black12,
                                ),
                              ),
                              hintStyle: TextStyle(
                                color: Colors.grey,
                              ),
                              iconColor: Colors.grey,
                            ),
                          ),
                        ),
                        SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(
                              "Do not have Account ?",
                              style:
                                  TextStyle(color: Colors.blue, fontSize: 15),
                            ),
                            TextButton(
                                onPressed: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) => signUp()));
                                },
                                child: Text(
                                  'Create New',
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: Colors.blue,
                                    decoration: TextDecoration.underline,
                                    decorationColor: Colors.blue,
                                    decorationThickness: 3,
                                  ),
                                )),
                          ],
                        ),
                        SizedBox(height: 50),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: ElevatedButton(
                                onPressed: () {
                                  _validation();
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.blue,
                                  minimumSize: Size(200, 50),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                child: Text(
                                  'LOGIN',
                                  style: TextStyle(
                                      color: Colors.white, fontSize: 20),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
