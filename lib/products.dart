import 'package:flutter/material.dart';
import 'package:untitled/Welcome.dart';

class Products extends StatefulWidget {
  const Products({super.key});

  @override
  State<Products> createState() => _ProductsState();
}

class _ProductsState extends State<Products> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Products',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
        ),
        centerTitle: true,
        backgroundColor: Color(0xff063970),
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
      ),
      body: Column(
        children: [
          Container(
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: Container(
                      height: 50,
                      // color: Colors.red,
                      child: Padding(
                        padding: const EdgeInsets.only(top: 15),
                        child: Text(
                          'Category',
                          style: TextStyle(
                              color: Color(0xff063970),
                              fontWeight: FontWeight.w600,
                              fontSize: 15),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 6,
                    child: Container(
                      height: 40,
                      //color: Colors.green,
                      child: TextField(
                        style: TextStyle(
                          fontSize: 13,
                        ),
                        decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderSide: BorderSide(color: Colors.black87),
                            ),
                            contentPadding: EdgeInsets.all(10),
                            hintText: 'Select product',
                            hintStyle: TextStyle(
                              color: Colors.grey,
                            )),
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 15,
                  ),
                  Expanded(
                    flex: 3,
                    child: Container(
                      height: 40,
                      //color: Colors.blue,
                      child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xff063970),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(9),
                            ),
                          ),
                          child: Text(
                            'SEARCH',
                            style: TextStyle(color: Colors.white),
                          )),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Row(
            children: [
              DataTable(columns: [
                DataColumn(label: Text('Sr. No.')),
                DataColumn(label: Text('Image')),
                DataColumn(label: Text('Name')),
                DataColumn(label: Text('Price')),
                DataColumn(label: Text('Qty')),
                DataColumn(label: Text('Action')),
              ], rows: [
                DataRow(cells: [DataCell(Text('1'))]),
                DataRow(cells: [DataCell(Text('1'))]),
                DataRow(cells: [DataCell(Text('1'))]),
                DataRow(cells: [DataCell(Text('1'))]),
                DataRow(cells: [DataCell(Text('1'))]),
                DataRow(cells: [DataCell(Text('1'))]),
              ])
            ],
          )
        ],
      ),
    );
  }
}
