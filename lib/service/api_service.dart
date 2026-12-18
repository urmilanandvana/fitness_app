import 'package:fitness_app/service/base_api_service.dart';

class ApiService extends BaseApiService {
  static final ApiService _instance = ApiService._internal();
  factory ApiService() => _instance;
  ApiService._internal();
}
