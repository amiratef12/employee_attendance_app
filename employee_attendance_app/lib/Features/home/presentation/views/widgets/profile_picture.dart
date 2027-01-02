
import 'package:employee_attendance_app/Features/home/data/model/user.dart';
import 'package:employee_attendance_app/constants.dart';
import 'package:employee_attendance_app/core/utils/functions/pick_up_load_profile_pic.dart';
import 'package:flutter/material.dart';

class ProfilePicture extends StatelessWidget {
  const ProfilePicture({
    super.key,
    required this.onImageUploaded,
  });

  final ValueChanged<String> onImageUploaded;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        final imageUrl = await pickUpLoadProfilePic(context);

        if (imageUrl == null) return;

        onImageUploaded(imageUrl);
      },
      child: Container(
        margin: const EdgeInsets.only(top: 80, bottom: 24),
        height: 120,
        width: 120,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: kPrimaryColor,
        ),
        child: User.profilePicLink == ''
            ? const Icon(
                Icons.person,
                color: Colors.white,
                size: 80,
              )
            : ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  User.profilePicLink,
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: double.infinity,
                ),
              ),
      ),
    );
  }
}
