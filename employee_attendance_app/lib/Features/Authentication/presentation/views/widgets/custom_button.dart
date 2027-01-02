
import 'package:employee_attendance_app/Features/Authentication/presentation/cubit/login_cubit.dart';
import 'package:employee_attendance_app/Features/Authentication/presentation/cubit/login_state.dart';
import 'package:employee_attendance_app/Features/home/presentation/views/home_screen.dart';
import 'package:employee_attendance_app/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CustomButton extends StatelessWidget {
  final TextEditingController idController;
  final TextEditingController passController;

  const CustomButton({
    super.key,
    required this.idController,
    required this.passController,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final screenHeight = MediaQuery.sizeOf(context).height;

    return BlocConsumer<LoginCubit, LoginState>(
      listener: (context, state) {
        if (state is LoginSuccess) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => const HomeScreen(),
            ),
          );
        }

        if (state is LoginFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.errorMessage)),
          );
        }
      },
      builder: (context, state) {
        return GestureDetector(
          onTap: state is LoginLoading
              ? null
              : () {
                  if (idController.text.trim().isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('رقم الموظف مازال فارغ'),
                      ),
                    );
                  } else if (passController.text.trim().isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('الباسورد مازال فارغ'),
                      ),
                    );
                  } else {
                    BlocProvider.of<LoginCubit>(context).login( employeeId: idController.text.trim(),
                          password: passController.text.trim(),);
                   
                  }
                },
          child: Container(
            height: 60,
            width: screenWidth,
            margin: EdgeInsets.only(top: screenHeight / 40),
            decoration: BoxDecoration(
              color: kPrimaryColor,
              borderRadius: BorderRadius.circular(30),
            ),
            child: Center(
              child: state is LoginLoading
                  ? const CircularProgressIndicator(
                      color: Colors.white,
                    )
                  : Text(
                      'LOGIN',
                      style: TextStyle(
                        fontFamily: 'NexaBold',
                        fontSize: screenWidth / 26,
                        color: Colors.white,
                        letterSpacing: 2,
                      ),
                    ),
            ),
          ),
        );
      },
    );
  }
}
