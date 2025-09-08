import 'package:flutter/material.dart';

class MyTextDvider extends StatelessWidget {
  final String text;
  final Color color ;
  const MyTextDvider({super.key , required this.text , required this.color});

  @override
  Widget build(BuildContext context) {
    return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Row(
                children: [
                  Expanded(child: Divider(thickness: 1, color: color)),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: Text(text , style: TextStyle(color : color , fontWeight: FontWeight.bold),),
                  ),
                  Expanded(child: Divider(thickness: 1, color: color)),
                ],
              ),
            );
  }
}