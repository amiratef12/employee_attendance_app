import 'package:employee_attendance_app/Features/home/data/model/user.dart';
import 'package:employee_attendance_app/Features/home/presentation/views/widgets/field.dart';
import 'package:employee_attendance_app/Features/home/presentation/views/widgets/text_field.dart';
import 'package:employee_attendance_app/core/utils/functions/internet_connection.dart';
import 'package:employee_attendance_app/core/utils/functions/snack_bar.dart';
import 'package:flutter/material.dart' hide TextField;
import 'package:employee_attendance_app/Features/home/data/repositories/profile_repository.dart';
import 'package:employee_attendance_app/Features/home/presentation/views/widgets/profile_picture.dart';
import 'package:employee_attendance_app/Features/home/presentation/views/widgets/birth_date_field.dart';
import 'package:employee_attendance_app/Features/home/presentation/views/widgets/profile_save_button.dart';
class ProfileScreenBody extends StatefulWidget {
  const ProfileScreenBody({super.key});

  @override
  State<ProfileScreenBody> createState() => _ProfileScreenBodyState();
}

class _ProfileScreenBodyState extends State<ProfileScreenBody> {
  String? birth;
  late final TextEditingController firstNameController;
  late final TextEditingController lastNameController;
  late final TextEditingController addressController;
  late final ProfileRepository _profileRepository;

  @override
  void initState() {
    super.initState();
    _profileRepository = ProfileRepository();
    firstNameController = TextEditingController();
    lastNameController = TextEditingController();
    addressController = TextEditingController();
  }

  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    addressController.dispose();

    super.dispose();
  }

  Future<void> _saveProfile() async {
  final firstName = firstNameController.text.trim();
  final lastName = lastNameController.text.trim();
  final birthDate = birth;
  final address = addressController.text.trim();

  if (firstName.isEmpty) {
    showSnackBar('Please enter your first name', context);
    return;
  }

  if (lastName.isEmpty) {
    showSnackBar('Please enter your last name', context);
    return;
  }

  if (birthDate == null || birthDate.isEmpty) {
    showSnackBar('Please enter your birth date', context);
    return;
  }

  if (address.isEmpty) {
    showSnackBar('Please enter your address', context);
    return;
  }

  try {
    // Check internet connection
    final hasInternet = await checkInternetConnection();

    if (!hasInternet) {
      if (!mounted) return;

      showSnackBar('No internet connection!', context);
      return;
    }

    await _profileRepository.updateProfile(
      employeeId: User.employeeId,
      firstName: firstName,
      lastName: lastName,
      birthDate: birthDate,
      address: address,
    );

    if (!mounted) return;

    setState(() {
      User.canEdit = false;
      User.firstName = firstName;
      User.lastName = lastName;
      User.birthDate = birthDate;
      User.address = address;
    });

    showSnackBar('Profile updated successfully', context);
  } catch (e) {
    debugPrint('Update Profile Error: $e');

    if (!mounted) return;

    showSnackBar(
      'Unable to update profile. Please try again.',
      context,
    );
  }
}

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    return SingleChildScrollView(
      padding: EdgeInsets.all(20),
      child: Column(
        children: [
          ProfilePicture(
            onImageUploaded: (imageUrl) {
              setState(() {
                User.profilePicLink = imageUrl;
              });
            },
          ),
          Align(
            alignment: Alignment.center,
            child: Text(
              'Employee ${User.employeeId}',
              style: TextStyle(fontFamily: 'NexaBold', fontSize: 18),
            ),
          ),
          SizedBox(height: 24),
          User.canEdit
              ? TextFieldd(
                  hint: 'First name',
                  title: 'First Name',
                  controller: firstNameController,
                )
              : Fieldd(
                  screenWidth: screenWidth,
                  text: User.firstName,
                  title: 'First name',
                ),
          User.canEdit
              ? TextFieldd(
                  hint: 'Last name',
                  title: 'Last Name',
                  controller: lastNameController,
                )
              : Fieldd(
                  screenWidth: screenWidth,
                  text: User.lastName,
                  title: 'Last name',
                ),

          User.canEdit
              ? BirthDateField(
                  screenWidth: screenWidth,
                  birth: birth,
                  onDateSelected: (value) {
                    setState(() {
                      birth = value;
                    });
                  },
                )
              : Fieldd(
                  screenWidth: screenWidth,
                  text: User.birthDate,
                  title: 'Date of Birth',
                ),
          User.canEdit
              ? TextFieldd(
                  hint: 'Address',
                  title: 'Address',
                  controller: addressController,
                )
              : Fieldd(
                  screenWidth: screenWidth,
                  text: User.address,
                  title: "address",
                ),
          User.canEdit
              ? ProfileSaveButton(
                  screenWidth: screenWidth,
                  onPressed: _saveProfile,
                )
              : const SizedBox(),
        ],
      ),
    );
  }
}
