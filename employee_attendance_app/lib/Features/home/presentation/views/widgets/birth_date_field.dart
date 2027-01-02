
import 'package:employee_attendance_app/Features/home/presentation/views/widgets/field.dart';
import 'package:employee_attendance_app/constants.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class BirthDateField extends StatelessWidget {
  const BirthDateField({
    super.key,
    required this.screenWidth,
    required this.birth,
    required this.onDateSelected,
  });

  final double screenWidth;
  final String? birth;
  final ValueChanged<String> onDateSelected;

  Future<void> _selectDate(BuildContext context) async {
    final value = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: kPrimaryColor,
              secondary: kPrimaryColor,
              onSecondary: Colors.white,
            ),
          ),
          child: child!,
        );
      },
    );

    if (value == null) return;

    onDateSelected(DateFormat('dd/MM/yyyy').format(value));
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _selectDate(context),
      child: Fieldd(
        screenWidth: screenWidth,
        text: birth ?? 'Date of birth',
        title: 'Date of Birth',
      ),
    );
  }
}
