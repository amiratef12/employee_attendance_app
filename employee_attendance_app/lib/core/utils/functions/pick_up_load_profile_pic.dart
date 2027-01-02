import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:employee_attendance_app/Features/home/data/model/user.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';

Future<String?> pickUpLoadProfilePic(BuildContext context) async {
  
    final image = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      maxHeight: 512,
      maxWidth: 512,
      imageQuality: 90,
    );

    if (image == null){
      return null;
    } 

    var request = http.MultipartRequest(
      'POST',
      Uri.parse(
        'https://api.cloudinary.com/v1_1/njvma744/image/upload',
      ),
    );

    request.fields['upload_preset'] = 'ml_default';

    request.files.add(
      await http.MultipartFile.fromPath('file', image.path),
    );

    var response = await request.send();

    var responseData = await response.stream.bytesToString();
    var data = jsonDecode(responseData);

  
      String downloadURL = data['secure_url'];

      
      await FirebaseFirestore.instance
          .collection('Employee')
          .doc(User.id)
          .update({
        'profilePic': downloadURL,
      });
      

      

       User.profilePicLink = downloadURL;

  return downloadURL;
   
}