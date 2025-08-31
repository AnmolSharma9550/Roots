import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:untitled/profile.dart';

class editProfile extends StatefulWidget {
  const editProfile({super.key});

  @override
  State<editProfile> createState() => _editProfileState();
}

class _editProfileState extends State<editProfile> {
  // late TextEditingController _idController = TextEditingController();
  // late TextEditingController _nameController = TextEditingController();
  // late TextEditingController _phoneController = TextEditingController();
  // late TextEditingController _emailController = TextEditingController();
  // late TextEditingController _cityController = TextEditingController();
  // late TextEditingController _stateController = TextEditingController();
  // late TextEditingController _adminController = TextEditingController();
  //
  // @override
  // void initState() {
  //   super.initState();
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Profile()),
              );
            },
            icon: Icon(
              Icons.arrow_back,
              color: Colors.white,
            )),
        backgroundColor: Color(0xff063970),
        centerTitle: true,
        title: Text(
          'Edit Profile',
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(22),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset('assets/images/profile_2.png', height: 150),
                ],
              ),
              SizedBox(height: 70),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'User ID :',
                    style: TextStyle(fontSize: 15),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: Color(0xffe5e9f2),
                      borderRadius: BorderRadius.circular(9),
                    ),
                    height: 40,
                    width: 180,
                    child: TextField(
                      // controller: _idController,
                      textAlign: TextAlign.center,
                      // textAlignVertical: TextAlignVertical.top,
                      style: TextStyle(
                        fontSize: 15,
                      ),
                      decoration: InputDecoration(
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.all(10),
                          hintText: 'Enter your ID',
                          hintStyle: TextStyle(
                            color: Colors.grey,
                          )),
                    ),
                  ),
                ],
              ),
              Divider(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Name :',
                    style: TextStyle(fontSize: 15),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: Color(0xffe5e9f2),
                      borderRadius: BorderRadius.circular(9),
                    ),
                    height: 40,
                    width: 180,
                    child: TextField(
                      // controller: _nameController,
                      textAlign: TextAlign.center,
                      // textAlignVertical: TextAlignVertical.top,
                      style: TextStyle(
                        fontSize: 15,
                      ),
                      decoration: InputDecoration(
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.all(10),
                          hintText: 'Enter your Name',
                          hintStyle: TextStyle(
                            color: Colors.grey,
                          )),
                    ),
                  ),
                ],
              ),
              Divider(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Phone Number :',
                    style: TextStyle(fontSize: 15),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: Color(0xffe5e9f2),
                      borderRadius: BorderRadius.circular(9),
                    ),
                    height: 40,
                    width: 180,
                    child: TextField(
                      keyboardType: TextInputType.phone,
                      // controller: _phoneController,
                      textAlign: TextAlign.center,
                      // textAlignVertical: TextAlignVertical.top,
                      style: TextStyle(
                        fontSize: 15,
                      ),
                      decoration: InputDecoration(
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.all(10),
                          hintText: 'Enter your Phone No.',
                          hintStyle: TextStyle(
                            color: Colors.grey,
                          )),
                    ),
                  ),
                ],
              ),
              Divider(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'E-Mail :',
                    style: TextStyle(fontSize: 15),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: Color(0xffe5e9f2),
                      borderRadius: BorderRadius.circular(9),
                    ),
                    height: 40,
                    width: 180,
                    child: TextField(
                      keyboardType: TextInputType.emailAddress,
                      // controller: _emailController,
                      textAlign: TextAlign.center,
                      // textAlignVertical: TextAlignVertical.top,
                      style: TextStyle(
                        fontSize: 15,
                      ),
                      decoration: InputDecoration(
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.all(10),
                          hintText: 'Enter your E-Mail',
                          hintStyle: TextStyle(
                            color: Colors.grey,
                          )),
                    ),
                  ),
                ],
              ),
              Divider(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'City :',
                    style: TextStyle(fontSize: 15),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: Color(0xffe5e9f2),
                      borderRadius: BorderRadius.circular(9),
                    ),
                    height: 40,
                    width: 180,
                    child: TextField(
                      // controller: _cityController,
                      textAlign: TextAlign.center,
                      // textAlignVertical: TextAlignVertical.top,
                      style: TextStyle(
                        fontSize: 15,
                      ),
                      decoration: InputDecoration(
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.all(10),
                          hintText: 'Enter your City',
                          hintStyle: TextStyle(
                            color: Colors.grey,
                          )),
                    ),
                  ),
                ],
              ),
              Divider(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'State :',
                    style: TextStyle(fontSize: 15),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: Color(0xffe5e9f2),
                      borderRadius: BorderRadius.circular(9),
                    ),
                    height: 40,
                    width: 180,
                    child: TextField(
                      // controller: _stateController,
                      textAlign: TextAlign.center,
                      // textAlignVertical: TextAlignVertical.top,
                      style: TextStyle(
                        fontSize: 15,
                      ),
                      decoration: InputDecoration(
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.all(10),
                          hintText: 'Enter your State',
                          hintStyle: TextStyle(
                            color: Colors.grey,
                          )),
                    ),
                  ),
                ],
              ),
              Divider(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Sub Admin Member ID :',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: Color(0xffe5e9f2),
                      borderRadius: BorderRadius.circular(9),
                    ),
                    height: 40,
                    width: 180,
                    child: TextField(
                      // controller: _adminController,
                      textAlign: TextAlign.center,
                      // textAlignVertical: TextAlignVertical.top,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                      decoration: InputDecoration(
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.all(10),
                          hintText: 'Enter your ID',
                          hintStyle: TextStyle(
                            color: Colors.grey,
                          )),
                    ),
                  ),
                ],
              ),
              Divider(),
              SizedBox(height: 110),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                      onPressed: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context)=> Profile()));
                        // setState(() async {
                        //   final SharedPreferences prefs =
                        //       await SharedPreferences.getInstance();
                        //   await prefs.setString(
                        //       'id', _idController.text.toString());
                        //   await prefs.setString(
                        //       'name', _nameController.text.toString());
                        //   await prefs.setString(
                        //       'phone', _phoneController.text.toString());
                        //   await prefs.setString(
                        //       'email', _emailController.text.toString());
                        //   await prefs.setString(
                        //       'city', _cityController.text.toString());
                        //   await prefs.setString(
                        //       'state', _stateController.text.toString());
                        //   await prefs.setString(
                        //       'admin', _adminController.text.toString());
                        //
                        //   Navigator.push(
                        //     context,
                        //     MaterialPageRoute(builder: (builder) => Profile()),
                        //   );
                        //
                        //   ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                        //     content: Text('Profile Updated'),
                        //     duration: Duration(seconds: 2),
                        //   ));
                        // });
                      },
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        backgroundColor: Color(0xff063970),
                        minimumSize: Size(388, 53),
                      ),
                      child: Text(
                        'Update Profile',
                        style: TextStyle(
                            fontSize: 15,
                            color: Colors.white,
                            fontWeight: FontWeight.bold),
                      )),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
