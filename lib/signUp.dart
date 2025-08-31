import 'package:flutter/material.dart';
import 'package:untitled/APIService/login/login_service.dart';
import 'package:untitled/Welcome.dart';
import 'package:untitled/views/login/login.dart';

import 'models/signUpModel.dart';

class signUp extends StatefulWidget {
  const signUp({super.key});

  @override
  State<signUp> createState() => _signUpState();
}

class _signUpState extends State<signUp> {
  String _errorMessage = '';

  var _firstNameController = TextEditingController();
  var _lastNameController = TextEditingController();
  var _emailController = TextEditingController();
  var _passwordController = TextEditingController();
  var _gstController = TextEditingController();
  var _categoryController = TextEditingController();

  final ApiService _apiService = ApiService();

  void _validation() {
    String first_name = _firstNameController.text.toString();
    String last_name = _lastNameController.text.toString();
    String email = _emailController.text.toString();
    String password = _passwordController.text.toString();
    String gst = _gstController.text.toString();
    String category_id = _categoryController.text;

    _SignUP(first_name, last_name, email, password, gst, category_id);
  }

  void _SignUP(String first_name, String last_name, String email,
      String password, String gst, String category_id) async {
    try {
      SignUpModel? user = (await _apiService.SignUp(
          first_name, last_name, email, password, gst, category_id));

      if (user != null) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const Welcome()),
        );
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xffa5dcdb),
        leading: IconButton(
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (context)=> Login()));
            },
            icon: Icon(
              Icons.arrow_back,
              color: Color(0xff063970),
            )),
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            'assets/images/bg.png',
            fit: BoxFit.cover,
          ),
          SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height:100),
                Container(
                  height: MediaQuery.sizeOf(context).height/1.4+20,
                  width: MediaQuery.sizeOf(context).width/1-25,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: Colors.white,
                  ),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 5),
                        child: Text(
                          'Sign Up',
                          style: TextStyle(
                              color: Colors.blue,
                              fontSize: 40,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                      SizedBox(height: 50),
                      SizedBox(
                        width: MediaQuery.sizeOf(context).width - 60,
                        child: TextField(
                          controller: _firstNameController,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(13),
                            ),
                            prefixIcon: Icon(Icons.drive_file_rename_outline),
                            hintText: ' First Name',
                            hintStyle: TextStyle(
                              color: Colors.grey,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 15,
                      ),
                      SizedBox(
                        width: MediaQuery.sizeOf(context).width - 60,
                        child: TextField(
                          controller: _lastNameController,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(13),
                            ),
                            prefixIcon: Icon(Icons.drive_file_rename_outline),
                            hintText: '  Last Name',
                            hintStyle: TextStyle(
                              color: Colors.grey,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 15,
                      ),
                      SizedBox(
                        width: MediaQuery.sizeOf(context).width - 60,
                        child: TextField(
                          controller: _emailController,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(13),
                            ),
                            prefixIcon: Icon(Icons.email_outlined),
                            hintText: '  E-mail',
                            hintStyle: TextStyle(
                              color: Colors.grey,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 15,
                      ),
                      SizedBox(
                        width: MediaQuery.sizeOf(context).width - 60,
                        child: TextField(
                          controller: _passwordController,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(13),
                            ),
                            prefixIcon: Icon(Icons.password),
                            hintText: '  Password',
                            hintStyle: TextStyle(
                              color: Colors.grey,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 15,
                      ),
                      SizedBox(
                        width: MediaQuery.sizeOf(context).width - 60,
                        child: TextField(
                          controller: _gstController,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(13),
                            ),
                            prefixIcon: Icon(Icons.phone_android),
                            hintText: '  Phone Number',
                            hintStyle: TextStyle(
                              color: Colors.grey,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 15,
                      ),
                      SizedBox(
                        width: MediaQuery.sizeOf(context).width - 60,
                        child: TextField(
                          controller: _categoryController,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(13),
                            ),
                            prefixIcon: Icon(Icons.category),
                            hintText: '  Category ID',
                            hintStyle: TextStyle(
                              color: Colors.grey,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 65,
                      ),
                      ElevatedButton(
                        onPressed: () {
                          _validation();
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => Login()),
                          );

                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                            content: Text('Details Saved'),
                            duration: Duration(seconds: 2),
                          ));
                        },
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xff063970),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(13),
                            ),
                            minimumSize: Size(250, 55)),
                        child: Text(
                          'Save Details',
                          style: TextStyle(color: Colors.white, fontSize: 16),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
