import 'package:flutter/material.dart';
import 'package:untitled/Welcome.dart';
import 'package:untitled/addCustomers.dart';

class Managecustomers extends StatefulWidget {
  const Managecustomers({super.key});

  @override
  State<Managecustomers> createState() => _ManagecustomersState();
}

class _ManagecustomersState extends State<Managecustomers> {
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
          'Manage Customers',
          style: TextStyle(
              fontSize: 20, fontWeight: FontWeight.w500, color: Colors.white),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  // height: MediaQuery.sizeOf(context).height,
                  width: MediaQuery.sizeOf(context).width/1.5,
                  height: 40,
                  child: TextField(
                    decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(13),
                        ),
                        suffixIcon: IconButton(
                            onPressed: () {}, icon: Icon(Icons.search)),
                        hintText: 'Search Customers',
                        hintStyle: TextStyle(
                          color: Colors.grey,
                        ),
                      contentPadding: EdgeInsets.all(8),
                    ),
                  ),
                ),
                SizedBox(
                  width: MediaQuery.sizeOf(context).width/3-39,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(context,
                          MaterialPageRoute(builder: (context) => addCustomers()),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xff063970),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(13),
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.person_add,
                          color: Colors.white,
                        ),
                        Text(
                          '  Add',
                          style: TextStyle(color: Colors.white),
                        )
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(columns: [
              DataColumn(label: Text('Sr.')),
              DataColumn(label: Text('Name')),
              DataColumn(label: Text('Phone Number')),
              DataColumn(label: Text('GST')),
              DataColumn(label: Text('Action')),
            ], rows: [
              DataRow(cells: [
                DataCell(Text('1')),
                DataCell(Text('Jay Singh')),
                DataCell(Text('9876543210')),
                DataCell(Text('07FDSHY548')),
                DataCell(Row(
                  children: [
                    IconButton(onPressed: (){}, icon: Icon(Icons.edit, color: Colors.orange,)),
                    IconButton(onPressed: (){}, icon: Icon(Icons.delete, color: Colors.red,)),
                  ],
                )),
              ])
            ]),
          )
        ],
      ),
    );
  }
}
