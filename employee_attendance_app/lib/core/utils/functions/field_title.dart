import 'package:flutter/material.dart';

Widget fieldTitle(String title,double screenWidth){
    return Container(
                margin: EdgeInsets.only(
                  bottom: 12
                ),
                child: Text(title,style: TextStyle(
                  fontSize: screenWidth / 26 ,
                  fontFamily: "NexaBold"
                ),),
              );
  }