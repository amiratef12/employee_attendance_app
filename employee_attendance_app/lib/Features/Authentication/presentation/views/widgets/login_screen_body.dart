
import 'package:employee_attendance_app/Features/Authentication/presentation/views/widgets/custom_button.dart';
import 'package:employee_attendance_app/Features/Authentication/presentation/views/widgets/custom_icon.dart';
import 'package:employee_attendance_app/core/utils/functions/custom_field.dart';
import 'package:employee_attendance_app/core/utils/functions/field_title.dart';
import 'package:flutter/material.dart';
import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';

class LoginScreenBody extends StatefulWidget {
  const LoginScreenBody({super.key});

  @override
  State<LoginScreenBody> createState() => _LoginScreenBodyState();
}

class _LoginScreenBodyState extends State<LoginScreenBody> {
  final TextEditingController idController = TextEditingController();
  final TextEditingController passController = TextEditingController();

  @override
  void dispose() {
    idController.dispose();
    passController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final screenHeight = MediaQuery.sizeOf(context).height;

    final isKeyboardVisible =
        KeyboardVisibilityProvider.isKeyboardVisible(context);

    return Column(
      children: [
        isKeyboardVisible
            ? SizedBox(height: screenHeight / 16)
            : const CustomIcon(),

        Container(
          margin: EdgeInsets.only(
            top: screenHeight / 15,
            bottom: screenHeight / 20,
          ),
          child: Text(
            'Login',
            style: TextStyle(
              fontSize: screenWidth / 18,
              fontFamily: 'NexaBold',
            ),
          ),
        ),

        Container(
          margin: EdgeInsets.symmetric(
            horizontal: screenWidth / 12,
          ),
          alignment: Alignment.centerLeft,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              fieldTitle('Employee Id', screenWidth),
              customField(
                'Enter your employee id',
                screenWidth,
                idController,
                false,
                screenHeight,
              ),
              fieldTitle('Password', screenWidth),
              customField(
                'Enter your password',
                screenWidth,
                passController,
                true,
                screenHeight,
              ),
              CustomButton(
                idController: idController,
                passController: passController,
              ),
              SizedBox(height: 8,)
            ],
          ),
        ),
      ],
    );
  }
}
