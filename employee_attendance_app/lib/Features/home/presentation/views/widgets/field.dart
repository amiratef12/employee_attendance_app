import 'package:flutter/material.dart';

class Fieldd extends StatelessWidget {
  const Fieldd({super.key, required this.screenWidth, required this.text , required this.title});
final double screenWidth ;
final String text ;
final String title ;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: Text(title,style: TextStyle(fontFamily: 'NexaBold',color: Colors.black87),),
        ),
        Container(
          height: kToolbarHeight,
          width: screenWidth,
          margin: EdgeInsets.only(bottom: 12),
          padding: EdgeInsets.only(left: 11),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
            border: Border.all(
              color: Colors.black54
            )
        
          ),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(text,style: TextStyle(
              fontFamily: 'NexaBold',
                      color: Colors.black54,fontSize: 16),),
          ),
        ),
      ],
    );
  }
}