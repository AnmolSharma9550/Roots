import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:untitled/changePassword.dart';
import 'package:untitled/views/login/login.dart';
import 'package:untitled/manageCustomers.dart';
import 'package:untitled/myOrder.dart';
import 'package:untitled/products.dart';
import 'package:untitled/profile.dart';
import 'package:untitled/salesReport.dart';

import 'Attendance.dart';

class Welcome extends StatefulWidget {
  const Welcome({super.key});

  @override
  State<Welcome> createState() => _WelcomeState();
}

class _WelcomeState extends State<Welcome> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 130,
        automaticallyImplyLeading: false,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.menu),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '   Welcome',
                      style: TextStyle(color: Colors.white, fontSize: 15),
                    ),
                    Text(
                      '  Ajay Singh',
                      style: TextStyle(
                          color: Colors.white, fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(
              height: 20,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Sales Target for July',
                      style: TextStyle(color: Colors.white, fontSize: 15),
                    ),
                    Text(
                      '₹10,000',
                      style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                          fontSize: 20),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      'Achieve Target',
                      style: TextStyle(color: Colors.white, fontSize: 15),
                    ),
                    Text(
                      '₹6,000 / ₹ 4,000',
                      style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                          fontSize: 20),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
        backgroundColor: Color(0xff063970),
        iconTheme: IconThemeData(
          color: Colors.white,
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  InkWell(
                    onTap:(){
                      Navigator.push(context,
                         MaterialPageRoute(builder: (context) => Attendance()),
                      );
                    },
                    child: Card(
                      elevation: 10,
                      shadowColor: Colors.black,
                      color: Colors.white,
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: SizedBox(
                          width: MediaQuery.sizeOf(context).width / 3,
                          height: MediaQuery.sizeOf(context).height / 3 - 190,
                          child: Column(
                            children: [
                              Image.asset(
                                'assets/images/attendance.png',
                                height:
                                    MediaQuery.sizeOf(context).height / 5 - 120,
                                width: MediaQuery.sizeOf(context).width / 5,
                              ),
                              Padding(
                                padding: const EdgeInsets.only(top: 20),
                                child: Text(
                                  'Attendance',
                                  style: TextStyle(
                                      color: Color(0xff063970),
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: (){
                      Navigator.push(context,
                          MaterialPageRoute(builder: (context) => salesReport()),
                      );
                    },
                    child: Card(
                      elevation: 10,
                      shadowColor: Colors.black,
                      color: Color(0xffffffff),
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: SizedBox(
                          width: MediaQuery.sizeOf(context).width / 3,
                          height: MediaQuery.sizeOf(context).height / 3 - 190,
                          child: Column(
                            children: [
                              Image.asset(
                                'assets/images/sales_reports.png',
                                height:
                                    MediaQuery.sizeOf(context).height / 5 - 120,
                                width: MediaQuery.sizeOf(context).width / 5,
                              ),
                              Padding(
                                padding: const EdgeInsets.only(top: 20),
                                child: Text(
                                  'Sales Reports',
                                  style: TextStyle(
                                      color: Color(0xff063970),
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  InkWell(
                    onTap: (){
                      Navigator.push(context,
                          MaterialPageRoute(builder: (context) => Products()),
                      );
                    },
                    child: Card(
                      elevation: 10,
                      shadowColor: Colors.black,
                      color: Color(0xffffffff),
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: SizedBox(
                          width: MediaQuery.sizeOf(context).width / 3,
                          height: MediaQuery.sizeOf(context).height / 3 - 190,
                          child: Column(
                            children: [
                              Image.asset(
                                'assets/images/products.png',
                                height:
                                    MediaQuery.sizeOf(context).height / 5 - 120,
                                width: MediaQuery.sizeOf(context).width / 5,
                              ),
                              Padding(
                                padding: const EdgeInsets.only(top: 20),
                                child: Text(
                                  'Products',
                                  style: TextStyle(
                                      color: Color(0xff063970),
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: (){
                      Navigator.push(context,
                          MaterialPageRoute(builder: (context) => MyOrder()),
                      );
                    },
                    child: Card(
                      elevation: 10,
                      shadowColor: Colors.black,
                      color: Color(0xffffffff),
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: SizedBox(
                          width: MediaQuery.sizeOf(context).width / 3,
                          height: MediaQuery.sizeOf(context).height / 3 - 190,
                          child: Column(
                            children: [
                              Image.asset(
                                'assets/images/my_orders.png',
                                height:
                                    MediaQuery.sizeOf(context).height / 5 - 120,
                                width: MediaQuery.sizeOf(context).width / 5,
                              ),
                              Padding(
                                padding: const EdgeInsets.only(top: 20),
                                child: Text(
                                  'My Orders',
                                  style: TextStyle(
                                      color: Color(0xff063970),
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  InkWell(
                    onTap:(){
                      Navigator.push(context,
                          MaterialPageRoute(builder: (context) =>
                              Attendance() ),
                      );
                    },
                    child:InkWell(
                      onTap: (){
                        Navigator.push(context,
                            MaterialPageRoute(builder: (context) => changePassword()),
                        );
                      },
                      child: Card(
                        elevation: 10,
                        shadowColor: Colors.black,
                        color: Color(0xffffffff),
                        child: Padding(
                          padding: const EdgeInsets.all(20),
                          child: SizedBox(
                            width: MediaQuery.sizeOf(context).width / 3,
                            height: MediaQuery.sizeOf(context).height / 3 - 190,
                            child: Column(
                              children: [
                                Image.asset(
                                  'assets/images/change_passwrod.png',
                                  height:
                                      MediaQuery.sizeOf(context).height / 5 - 120,
                                  width: MediaQuery.sizeOf(context).width / 5,
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(top: 20),
                                  child: Text(
                                    'Change Password',
                                    style: TextStyle(
                                        color: Color(0xff063970),
                                        fontSize: 15,
                                        fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: (){
                      Navigator.push(context,
                          MaterialPageRoute(builder: (context) => Profile()),
                      );
                    },
                    child: Card(
                      elevation: 10,
                      shadowColor: Colors.black,
                      color: Color(0xffffffff),
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: SizedBox(
                          width: MediaQuery.sizeOf(context).width / 3,
                          height: MediaQuery.sizeOf(context).height / 3 - 190,
                          child: Column(
                            children: [
                              Image.asset(
                                'assets/images/profile1.png',
                                height:
                                    MediaQuery.sizeOf(context).height / 5 - 120,
                                width: MediaQuery.sizeOf(context).width / 5,
                              ),
                              Padding(
                                padding: const EdgeInsets.only(top: 20),
                                child: Text(
                                  'Profile',
                                  style: TextStyle(
                                      color: Color(0xff063970),
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  InkWell(
                    onTap: (){
                      Navigator.push(context,
                          MaterialPageRoute(builder: (context) => Managecustomers()),
                      );
                    },
                    child: Card(
                      elevation: 10,
                      shadowColor: Colors.black,
                      color: Color(0xffffffff),
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: SizedBox(
                          width: MediaQuery.sizeOf(context).width / 3,
                          height: MediaQuery.sizeOf(context).height / 3 - 190,
                          child: Column(
                            children: [
                              Image.asset(
                                'assets/images/customers.png',
                                height:
                                    MediaQuery.sizeOf(context).height / 5 - 120,
                                width: MediaQuery.sizeOf(context).width / 5,
                              ),
                              Padding(
                                padding: const EdgeInsets.only(top: 20),
                                child: Text(
                                  'Manage Customers',
                                  style: TextStyle(
                                      color: Color(0xff063970),
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: (){;

                    showDialog(
                      context: context,
                      builder: (ctx) => AlertDialog(
                        title: const Text("Logout"),
                        content:
                        const Text("Are You Sure want to logout?"),
                        actions: <Widget>[
                          TextButton(
                            onPressed: () async {
                              final SharedPreferences prefs =
                              await SharedPreferences.getInstance();
                              await prefs.setBool('isLogin', false);

                              ScaffoldMessenger.of(context)
                                  .showSnackBar(SnackBar(
                                content: Text('Logged out'),
                                duration: Duration(seconds: 2),
                              ));
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => Login()),
                              );
                            },
                            child: Text("Logout"),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.of(ctx).pop();
                            },
                            child: const Text("Cancel"),
                          ),
                        ],
                      ),
                    );

                    },
                    child: Card(
                      elevation: 10,
                      shadowColor: Colors.black,
                      color: Color(0xffffffff),
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: SizedBox(
                          width: MediaQuery.sizeOf(context).width / 3,
                          height: MediaQuery.sizeOf(context).height / 3 - 190,
                          child: Column(
                            children: [
                              Image.asset(
                                'assets/images/logout.png',
                                height:
                                    MediaQuery.sizeOf(context).height / 5 - 120,
                                width: MediaQuery.sizeOf(context).width / 5,
                              ),
                              Padding(
                                padding: const EdgeInsets.only(top: 20),
                                child: Text(
                                  'Logout',
                                  style: TextStyle(
                                      color: Color(0xff063970),
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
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
