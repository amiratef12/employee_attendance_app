
import 'package:employee_attendance_app/Features/Authentication/presentation/cubit/login_cubit.dart';
import 'package:employee_attendance_app/Features/Authentication/presentation/views/widgets/login_screen_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
       create: (context) => LoginCubit(),
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        body: SafeArea(
          child: SingleChildScrollView(
            child:const LoginScreenBody(),
          ),
        ),
      ),
    );
  }
}
