import 'package:employee_attendance_app/Features/Authentication/presentation/views/login_screen.dart';
import 'package:employee_attendance_app/Features/home/data/model/user.dart';
import 'package:employee_attendance_app/Features/home/presentation/views/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthCheck extends StatefulWidget {
  const AuthCheck({super.key});

  @override
  State<AuthCheck> createState() => _AuthCheckState();
}

class _AuthCheckState extends State<AuthCheck> {
  bool userAvailable = false ;
 late SharedPreferences sharedPreferences ;
  @override
  void initState() {
    
    super.initState();
    getCurrentUser();
  }
  void getCurrentUser() async{
sharedPreferences = await SharedPreferences.getInstance();
try{
if(sharedPreferences.getString('employeeId') != null){
  setState(() {
    User.employeeId = sharedPreferences.getString('employeeId')! ;
    userAvailable = true ;
  });
}
}catch(e){
setState(() {
  userAvailable = false ;
});
}
  }
  @override
  Widget build(BuildContext context) {
    return userAvailable ? HomeScreen() : LoginScreen() ;
  } 
}
