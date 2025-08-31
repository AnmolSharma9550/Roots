import 'package:flutter/material.dart';
import 'package:untitled/myOrder.dart';

class Ordersummary extends StatefulWidget {
  const Ordersummary({super.key});

  @override
  State<Ordersummary> createState() => _OrdersummaryState();
}

class _OrdersummaryState extends State<Ordersummary> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => MyOrder()),
              );
            },
            icon: Icon(
              Icons.arrow_back,
              color: Colors.white,
            )),
        title: Text(
          'Order Summary',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        backgroundColor: Color(0xff063970),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Order Summary' , style: TextStyle(color: Color(0xff063970),fontWeight: FontWeight.w600, fontSize: 18),),
                Column(
                  children: [
                    Text('Order ID', style: TextStyle(color: Colors.grey),),
                    SizedBox(height: 3),
                    Text('#RT5487' , style: TextStyle(fontWeight: FontWeight.bold),),
                  ],
                )
              ],
            ),
            SizedBox(height: 20),
            SizedBox(
              height: 70,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Image.asset('assets/images/product_4.png', height: 60, width: 60 , fit:BoxFit.cover,),
                      SizedBox(width: 15),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Text('Product Name', style: TextStyle(fontWeight: FontWeight.w500),),
                          Text('Quantity : 2' , style: TextStyle(color: Colors.grey),),
                          Text('Size : 250 ml' , style: TextStyle(color: Colors.grey),),

                        ],
                      )
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 20),
                    child: Text('₹ 186', style: TextStyle(fontWeight: FontWeight.bold , fontSize: 15),),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            SizedBox(
              height: 70,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Image.asset('assets/images/product_6.png', height: 60, width: 60 , fit:BoxFit.cover,),
                      SizedBox(width: 15),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Text('Product Name', style: TextStyle(fontWeight: FontWeight.w500),),
                          Text('Quantity : 5' , style: TextStyle(color: Colors.grey),),
                          Text('Size : 250 ml' , style: TextStyle(color: Colors.grey),),

                        ],
                      )
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 20),
                    child: Text('₹ 1867', style: TextStyle(fontWeight: FontWeight.bold , fontSize: 15),),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            SizedBox(
              height: 70,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Image.asset('assets/images/product_2.png', height: 60, width: 60 , fit:BoxFit.cover,),
                      SizedBox(width: 15),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Text('Product Name', style: TextStyle(fontWeight: FontWeight.w500),),
                          Text('Quantity : 2' , style: TextStyle(color: Colors.grey),),
                          Text('Size : 250 ml' , style: TextStyle(color: Colors.grey),),

                        ],
                      )
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 20),
                    child: Text('₹ 250', style: TextStyle(fontWeight: FontWeight.bold , fontSize: 15),),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            SizedBox(
              height: 70,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Image.asset('assets/images/product_5.png', height: 60, width: 60 , fit:BoxFit.cover,),
                      SizedBox(width: 15),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Text('Product Name', style: TextStyle(fontWeight: FontWeight.w500),),
                          Text('Quantity : 1' , style: TextStyle(color: Colors.grey),),
                          Text('Size : 250 ml' , style: TextStyle(color: Colors.grey),),

                        ],
                      )
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 20),
                    child: Text('₹ 100', style: TextStyle(fontWeight: FontWeight.bold , fontSize: 15),),
                  ),
                ],
              ),
            ),

            Row(
              children: [
                Text('Sub Total',style: TextStyle(color: Colors.grey),),
                Text('₹ 186.70',style: TextStyle(color: Colors.grey),),
              ],
            )
          ],
        ),
      ),
    );
  }
}
