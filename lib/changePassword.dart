import 'package:flutter/material.dart';
import 'package:untitled/Welcome.dart';
import 'package:untitled/editProfile.dart';
import 'package:untitled/firstpage.dart';
import 'package:untitled/profile.dart';

class changePassword extends StatefulWidget {
  const changePassword({super.key});

  @override
  State<changePassword> createState() => _homeState();
}

class _homeState extends State<changePassword> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: (){
          Navigator.push(context,
              MaterialPageRoute(builder: (context) => Welcome()),
          );
        }, icon: Icon(Icons.arrow_back, color: Colors.white,)),
        backgroundColor: Color(0xff063970),
        centerTitle: true,
        title: Text(
          "Change Password",
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 20),
            child: Column(
              children: [
                 Text(
                  "Change Your Password",
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.w800,
                    color: Colors.black,
                  ),
                ),
                SizedBox(height: 20,),
                Text('Enter a new password below to change', style: TextStyle(fontSize: 18, color: Colors.grey),),
                Text('your Password', style: TextStyle(fontSize: 18, color: Colors.grey),),
              ],
            ),
          ),
          SizedBox(height: 20,),
          Padding(
            padding: const EdgeInsets.all(10),
            child: TextField(
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                hintText: 'Demo@123',
                hintStyle: TextStyle(color: Colors.grey),
                contentPadding: EdgeInsets.symmetric(horizontal: 20),
                suffixIcon: Icon(Icons.remove_red_eye),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: TextField(
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                hintText: 'Re-enter new password',
                hintStyle: TextStyle(
                  color: Colors.grey
                ),
                contentPadding: EdgeInsets.symmetric(horizontal: 20),
                suffixIcon: Icon(Icons.remove_red_eye),
              ),
            ),
          ),
          SizedBox(height: 20,),
          SizedBox(
            child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Loading()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)
                  ),
                  backgroundColor: Color(0xff063970),
                  minimumSize: Size(410, 60),
                ),
                child: const Text(
                  'Reset Password',
                  style: TextStyle(color: Colors.white, fontSize: 20),
                )),
          ),
        ],
      ),
    );
  }
}
