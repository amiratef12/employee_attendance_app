
import 'package:flutter/material.dart';

class LocationInfo extends StatelessWidget {
  const LocationInfo({
    super.key,
    required this.location,
  });

  final String location;

  @override
  Widget build(BuildContext context) {
    if (location.isEmpty) {
      return const SizedBox();
    }

    return Text(
      'location : $location',
      style: const TextStyle(
        fontSize: 16,
        color: Colors.black,
      ),
    );
  }
}
