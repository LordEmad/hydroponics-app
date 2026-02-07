import 'dart:convert';
import 'package:http/http.dart' as http;

class BlynkService {
  // TODO: Replace with your actual Blynk auth token
  static const String authToken = 'GUajY4FA9BXlKSu-cUyHkSergJh8-VBv';
  static const String baseUrl = 'https://blynk.cloud/external/api';

  // Get value from a virtual pin
  Future<dynamic> getVirtualPin(String pin) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/get?token=$authToken&$pin'),
      );

      if (response.statusCode == 200) {
        // Blynk returns just the value
        return double.tryParse(response.body) ?? response.body;
      } else {
        throw Exception('Failed to get pin value: ${response.statusCode}');
      }
    } catch (e) {
      print('Error getting virtual pin $pin: $e');
      return null;
    }
  }

  // Set value to a virtual pin
  Future<bool> setVirtualPin(String pin, dynamic value) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/update?token=$authToken&$pin=$value'),
      );

      if (response.statusCode == 200) {
        return true;
      } else {
        throw Exception('Failed to set pin value: ${response.statusCode}');
      }
    } catch (e) {
      print('Error setting virtual pin $pin: $e');
      return false;
    }
  }

  // Get multiple pins at once
  Future<Map<String, dynamic>> getMultiplePins(List<String> pins) async {
    Map<String, dynamic> values = {};

    for (String pin in pins) {
      values[pin] = await getVirtualPin(pin);
    }

    return values;
  }

  // Check if device is online
  Future<bool> isDeviceOnline() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/isHardwareConnected?token=$authToken'),
      );

      if (response.statusCode == 200) {
        return response.body.toLowerCase() == 'true';
      }
      return false;
    } catch (e) {
      print('Error checking device status: $e');
      return false;
    }
  }
}

/*
BLYNK SETUP INSTRUCTIONS:

1. Get your Blynk Auth Token:
   - Open Blynk app or web console
   - Go to your device settings
   - Copy the Auth Token
   - Replace 'YOUR_BLYNK_AUTH_TOKEN_HERE' above


2. Virtual Pin Mapping (example):
   V0 - Temperature sensor
   V1 - Humidity sensor
   V2 - pH Level sensor
   V3 - Water Level sensor
   V4 - Water Pump control (0=OFF, 1=ON)
   V5 - Grow Lights control (0=OFF, 1=ON)

3. Usage in your app:

   // Get sensor value
   BlynkService blynk = BlynkService();
   double temp = await blynk.getVirtualPin('V0');

   // Set control value
   await blynk.setVirtualPin('V4', 1); // Turn pump ON

   // Check device status
   bool isOnline = await blynk.isDeviceOnline();

4. Add to pubspec.yaml:
   dependencies:
     http: ^1.1.0

5. Install package:
   flutter pub get
*/
