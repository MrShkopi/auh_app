import 'package:flutter/material.dart';


class MyButton1 extends StatelessWidget {
  final String buttonText;
  final Function ()? ontap ; 
  const MyButton1({super.key , required this.buttonText , required this.ontap });
  
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ontap,
      child: Container(
        padding: EdgeInsets.all(15),
        margin: EdgeInsets.symmetric(horizontal: 25),
        decoration: BoxDecoration(
          color: Colors.blueGrey, 
          borderRadius: BorderRadius.circular(8)
        ),
        child: Center(child: Text(buttonText , style: TextStyle( fontSize: 16 , fontWeight: FontWeight.bold , color: Colors.grey[200]),)
        ,
      )),
      
    );
  }
}