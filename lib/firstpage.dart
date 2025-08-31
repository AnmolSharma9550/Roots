import 'dart:async';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:untitled/Welcome.dart';
import 'package:untitled/changePassword.dart';
import 'package:untitled/views/login/login.dart';

class Loading extends StatefulWidget {
  const Loading({super.key});

  @override
  State<Loading> createState() => _LoadingState();
}

class _LoadingState extends State<Loading> {
  @override
  void initState() {
    super.initState();
    _initializeSharedPreference();
  }

    Future<void>_initializeSharedPreference()async {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      Timer(Duration(seconds: 2), () {
        final bool? isLogin = prefs.getBool('isLogin');

        if(isLogin == true){
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> Welcome()));
        }else{
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => Login()),
          );
        }
      });
    }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset('assets/images/bg.png'),
          Center(
            child: Stack(
              children: [
                Image.asset(
                  'assets/images/logo.png',
                  height: 100,
                  width: 300,
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
