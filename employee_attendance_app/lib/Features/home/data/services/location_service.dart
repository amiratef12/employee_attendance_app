
import 'dart:convert';

import 'package:employee_attendance_app/Features/home/data/model/user.dart';
import 'package:http/http.dart' as http;

class LocationService {
  static Future<String?> getAddress() async {
    try {
      final url = Uri.https(
        'api.geoapify.com',
        '/v1/geocode/reverse',
        {
          'lat': User.lat.toString(),
          'lon': User.long.toString(),
          'apiKey': 'eddf4fb9253c46048c51781cf56e9e52',
          'format': 'json',
          'lang': 'en',
        },
      );

      final response = await http.get(url);

      if (response.statusCode == 429) {
        return 'RATE_LIMIT_EXCEEDED';
      }

      if (response.statusCode != 200) {
        return null;
      }

      final data = jsonDecode(response.body);

      if (data['results'] == null ||
          data['results'].isEmpty) {
        return null;
      }

      final address = data['results'][0];

      final addressParts = [
        address['street'],
        address['state'],
        address['postcode'],
        address['country'],
      ];

      return addressParts
          .where((value) =>
              value != null &&
              value.toString().trim().isNotEmpty)
          .join(' , ');
    } catch (e) {
      return null;
    }
  }
}
