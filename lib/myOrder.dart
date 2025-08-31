import 'package:flutter/material.dart';
import 'package:untitled/Welcome.dart';
import 'package:untitled/orderSummary.dart';

class MyOrder extends StatefulWidget {
  const MyOrder({super.key});

  @override
  State<MyOrder> createState() => _MyOrderState();
}

class _MyOrderState extends State<MyOrder> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: (){
          Navigator.push(context,
              MaterialPageRoute(builder: (context) => Welcome()),
          );
        }, icon: Icon(Icons.arrow_back , color: Colors.white,)),
        backgroundColor: Color(0xff063970),
        centerTitle: true,
        title: Text('My Order', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Text('My Orders',style: TextStyle(color: Color(0xff063970), fontWeight: FontWeight.w500, fontSize: 20),),
              ],
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Container(
                width: MediaQuery.sizeOf(context).width,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: DataTable(columns: [
                    DataColumn(label: Text('Sr. No')),
                    DataColumn(label: Text('Order ID')),
                    DataColumn(label: Text('Images')),
                    DataColumn(label: Text('Amount')),
                    DataColumn(label: Text('Action')),
                  ], rows: [
                    DataRow(cells: [
                      DataCell(Text('1')),
                      DataCell(Text('#RT2548')),
                      DataCell(Image.asset('assets/images/product_4.png',height: 30,width: 30,fit: BoxFit.cover,)),
                      DataCell(Text('₹ 300')),
                      DataCell(ElevatedButton(onPressed: (){
                        Navigator.push(context,
                            MaterialPageRoute(builder: (context) => Ordersummary()),
                        );
                      },
                        style:ElevatedButton.styleFrom(
                          backgroundColor: Color(0xff063970),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          minimumSize: Size(30, 30)
                        ),
                        child: Text('View summary', style: TextStyle(color: Colors.white),),)),
                    ]),

                  ]),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
