import 'package:employee_attendance_app/constants.dart';
import 'package:flutter/material.dart';

Widget customField(String hint, double screenWidth ,TextEditingController controller, bool obscure, double screenHeight){
    return Container(
      margin: EdgeInsets.only(bottom: 12),
                width: screenWidth,
                decoration: BoxDecoration(
                  color: Colors.white ,
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 10,
                      offset: Offset(2, 2)
                    )
                  ]
                ),
                child: Row(
                  children: [
                    SizedBox(
                      width: screenWidth / 6,
                      child: Icon(Icons.person,color: kPrimaryColor,size: screenWidth / 15,),
                    ),
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(right: screenWidth / 12),
                        child: TextFormField(
                          enabled: true,
                          controller: controller,
                          maxLines: 1,
                          enableSuggestions: false,
                          autocorrect: false,
                          decoration: InputDecoration(
                            contentPadding: EdgeInsets.symmetric(vertical: screenHeight / 35),
                            border: InputBorder.none,
                            hintText: hint,
                            
                          ),
                          obscureText: obscure,
                        ),
                      ),
                    )
                  ],
                ),
              );
  }