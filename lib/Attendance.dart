import 'package:flutter/material.dart';
import 'package:untitled/Welcome.dart';
import 'package:untitled/addProduct.dart';
import 'package:untitled/changePassword.dart';

class Attendance extends StatefulWidget {
  const Attendance({super.key});

  @override
  State<Attendance> createState() => _AttendanceState();
}

class _AttendanceState extends State<Attendance> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xff063970),
        centerTitle: true,
        leading: IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Welcome()),
              );
            },
            icon: Icon(
              Icons.arrow_back,
              color: Colors.white,
            )),
        title: Text(
          'Attendance',
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Column(
        children: [
          Row(children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Image.asset(
                'assets/images/mark.png',
                height: 30,
              ),
            ),
            Text(
              'Mark Attendance',
              style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 20),
            ),
          ]),
          SizedBox(height: 15,),
          Row(
            children: [
              Padding(
                padding: EdgeInsets.all(8),
              ),
              Container(
                height: 100,
                width: 395,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Colors.grey,
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '12 April, 2024 \n'
                        'Monday',
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(
                          child: IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.calendar_month_outlined),
                        iconSize: 70,
                      ))
                    ],
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (builder) => Welcome()),
                    );

                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Attendance Marked'),duration: Duration(seconds: 2),));
                  },
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    backgroundColor: Color(0xff063970),
                    minimumSize: Size(390, 50),
                  ),
                  child: Text(
                    'Mark Attendance',
                    style: TextStyle(fontSize: 20, color: Colors.white),
                  )),
            ],
          ),
        ],
      ),
    );
  }
}
