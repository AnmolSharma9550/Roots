import 'package:flutter/material.dart';
import 'package:untitled/Welcome.dart';

class salesReport extends StatefulWidget {
  const salesReport({super.key});

  @override
  State<salesReport> createState() => _salesReportState();
}

class _salesReportState extends State<salesReport> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading:IconButton(onPressed: (){
          Navigator.push(context,
              MaterialPageRoute(builder : (context) => Welcome()),
          );
        }, icon: Icon(Icons.arrow_back, color: Colors.white,)),
        title: Text(
          'Sales Report',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
        ),
        centerTitle: true,
        backgroundColor: Color(0xff063970),
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('From Date'),
                    SizedBox(
                      height: 8,
                    ),
                    Padding(
                      padding: const EdgeInsets.only(right: 5),
                      child: Container(
                        // height: MediaQuery.sizeOf(context).height/2,
                        width: MediaQuery.sizeOf(context).width / 2 - 70,
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: 'DD/MM/YYYY',
                            hintStyle: TextStyle(
                              color: Colors.grey,
                              fontSize: 13,
                            ),
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(13)),
                            suffixIcon: Icon(Icons.calendar_month_outlined),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('End Date'),
                    SizedBox(
                      height: 8,
                    ),
                    Padding(
                      padding: const EdgeInsets.only(right: 5),
                      child: Container(
                        // height: MediaQuery.sizeOf(context).height/2,
                        width: MediaQuery.sizeOf(context).width / 2 - 70,
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: 'DD/MM/YYYY',
                            hintStyle: TextStyle(
                              color: Colors.grey,
                              fontSize: 13,
                            ),
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(13)),
                            suffixIcon: Icon(Icons.calendar_month_outlined),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 26),
                  child: Column(
                    children: [
                      ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                              backgroundColor: Color(0xff063970),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(13),
                              ),
                              minimumSize: Size(0, 57)),
                          child: Text(
                            'SUBMIT',
                            style: TextStyle(color: Colors.white),
                          )),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(
              height: 40,
            ),
            Row(
              children: [
                Text(
                  'Monthly Sales Target',
                  style: TextStyle(
                    color: Color(0xff063970),
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
            SizedBox(
              height: 20,
            ),
            Container(
              child: SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Column(
                    children: [
                      DataTable(columns: [
                        DataColumn(
                            label: Text(
                          'Sr. No',
                          style:
                              TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                        )),
                        DataColumn(
                            label: Text(
                              'Date',
                              style:
                              TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                            )),
                        DataColumn(
                            label: Text(
                              'Achieve Target',
                              style:
                              TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                            )),
                        DataColumn(
                            label: Text(
                              'Total Target',
                              style:
                              TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                            )),
                        DataColumn(
                            label: Text(
                              'View',
                              style:
                              TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                            )),
                      ], rows: [
                        DataRow(cells: [
                          DataCell(Text('1')),
                          DataCell(Text('01/08/2024')),
                          DataCell(Text('₹ 1,15,000')),
                          DataCell(Text('₹ 2,30,000')),
                          DataCell(ElevatedButton(
                            onPressed: (){},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Color(0xff063970),
                              minimumSize: Size(0, 30),
                              shape:RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: Text('View',style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),),
                          )),
                        ])
                      ]),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
