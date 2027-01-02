 import 'package:flutter/material.dart';

void showSnackBar(String text,BuildContext context){
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      behavior: SnackBarBehavior.floating,
      content: Text(text)));
  }