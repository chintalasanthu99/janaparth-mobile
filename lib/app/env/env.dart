import 'package:flutter_dotenv/flutter_dotenv.dart';

class Env {
  Env._();

  static String get baseUrl {
    return dotenv.env['BASE_URL'] ?? '';
  }
}