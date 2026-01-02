import 'package:flutter/foundation.dart';

class AppConfig {
  static const String webBaseUrl = "http://localhost:5000/api";
  static const String mobileBaseUrl = "http://10.0.2.2:5000/api";

  static String get baseUrl => kIsWeb ? webBaseUrl : mobileBaseUrl;
}
