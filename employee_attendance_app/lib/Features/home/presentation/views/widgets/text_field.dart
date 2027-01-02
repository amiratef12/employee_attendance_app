import 'package:flutter/material.dart';

class TextFieldd extends StatelessWidget {
  const TextFieldd({super.key, required this.hint, required this.title, required this.controller});
 final String hint ;
 final String title ;
 final TextEditingController controller ;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: Text(title),
        ),
        Container(
          margin: EdgeInsets.only(bottom: 12),
          child: TextFormField(
            controller: controller,
          cursorColor: Colors.black54,
          maxLines: 1, 
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(
              fontFamily: 'NexaBold',
              color: Colors.black54
            ),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(
                color: Colors.black54
              )
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(
                color: Colors.black54
              )
            )
          ),
            ),
        ),
      ],
    );
  }
}