import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'dart:io';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

class ApiService {
  late Dio _dio;
  
  static String get _baseUrl {
    if (kIsWeb) {
      return dotenv.env['API_URL_WEB'] ?? 'http://localhost:3001/api';
    }
    // Mobile-only code path
    if (Platform.isAndroid) {
      return dotenv.env['API_URL_ANDROID'] ?? 'http://10.0.2.2:3001/api';
    }
    return dotenv.env['API_URL_IOS'] ?? 'http://localhost:3001/api';
  }

  static final String baseUrl = _baseUrl;

  ApiService() {
    _dio = Dio(BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ));

    // Add Auth Interceptor
    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) async {
        try {
          final user = FirebaseAuth.instance.currentUser;
          if (user != null) {
            final token = await user.getIdToken();
            options.headers['Authorization'] = 'Bearer $token';
          }
        } catch (e) {
          print('Error getting Firebase token: $e');
        }
        return handler.next(options);
      },
      onError: (DioException e, handler) {
        // Handle global errors (e.g., 401 Unauthorized)
        if (e.response?.statusCode == 401) {
          print('Unauthorized request - User might need to re-login');
        }
        return handler.next(e);
      },
    ));
  }

  Dio get client => _dio;

  // --- Specialists ---
  Future<Response> getSpecialists({String? category, String? search}) async {
    return _dio.get('/specialists', queryParameters: {
      if (category != null) 'category': category,
      if (search != null) 'search': search,
    });
  }

  // --- Health Reports ---
  Future<Response> getTrend(String patientId, String metric, String period) async {
    return _dio.get('/mobile/health-reports/$patientId/trend', queryParameters: {
      'metric': metric,
      'period': period,
    });
  }

  Future<Response> getComparison(String patientId, String metric) async {
    return _dio.get('/mobile/health-reports/$patientId/compare', queryParameters: {
      'metric': metric,
    });
  }

  // --- Hospital Tracker ---
  Future<Response> searchNearbyHospitals(double lat, double lng) async {
    return _dio.get('/hospital-tracker/search', queryParameters: {
      'lat': lat,
      'lng': lng,
    });
  }

  // --- Auth ---
  Future<Response> login(String email, String password) async {
    return _dio.post('/mobile/auth/login', data: {
      'email': email,
      'password': password,
    });
  }

  Future<Response> register(Map<String, dynamic> data) async {
    return _dio.post('/mobile/auth/register', data: data);
  }

  Future<Response> forgotPassword(String email) async {
    return _dio.post('/mobile/auth/forgot-password', data: {
      'email': email,
    });
  }

  Future<Response> getProfile() async {
    return _dio.get('/mobile/auth/profile');
  }

  Future<Response> updateProfile(Map<String, dynamic> data) async {
    return _dio.patch('/mobile/auth/profile', data: data);
  }

  // --- Notifications ---
  Future<Response> getNotifications({String? type, int? limit}) async {
    return _dio.get('/notifications/feed', queryParameters: {
      if (type != null) 'type': type,
      if (limit != null) 'limit': limit,
    });
  }

  Future<Response> markNotificationsAsRead(List<String> notificationIds) async {
    return _dio.patch('/notifications/read', data: {
      'notificationIds': notificationIds,
    });
  }

  Future<Response> markAllNotificationsAsRead() async {
    return _dio.post('/notifications/read-all');
  }

  Future<Response> getNotificationPreferences() async {
    return _dio.get('/notifications/preferences');
  }

  Future<Response> updateNotificationPreferences(Map<String, dynamic> data) async {
    return _dio.patch('/notifications/preferences', data: data);
  }

  // --- Telemetry & Alerts ---
  Future<Response> getAlerts(String patientId, {String? severity, int? limit}) async {
    return _dio.get('/telemetry/alerts/$patientId', queryParameters: {
      if (severity != null) 'severity': severity,
      if (limit != null) 'limit': limit,
    });
  }

  Future<Response> getHistory(String patientId, {int? limit}) async {
    return _dio.get('/telemetry/history/$patientId', queryParameters: {
      if (limit != null) 'limit': limit,
    });
  }

  Future<Response> getAlertDetail(String alertId) async {
    return _dio.get('/telemetry/alerts/detail/$alertId');
  }

  Future<Response> resolveAlert(String alertId) async {
    return _dio.patch('/telemetry/alerts/$alertId/resolve');
  }

  Future<Response> getLatestTelemetry(String patientId) async {
    return _dio.get('/telemetry/latest/$patientId');
  }

  // --- Health Reports ---
  Future<Response> getHealthReportSummary(String patientId, {required String period, required String date}) async {
    return _dio.get('/mobile/health-reports/$patientId/summary', queryParameters: {
      'period': period,
      'date': date,
    });
  }

  Future<Response> getHealthTrend(String patientId, {required String period, required String date, String? metric}) async {
    return _dio.get('/mobile/health-reports/$patientId/trend', queryParameters: {
      'period': period,
      'date': date,
      if (metric != null) 'metric': metric,
    });
  }

  Future<Response> getHealthComparison(String patientId, {required String period, required String date}) async {
    return _dio.get('/mobile/health-reports/$patientId/compare', queryParameters: {
      'period': period,
      'date': date,
    });
  }

  Future<Response> getSpecialistById(String id) async {
    return _dio.get('/specialists/$id');
  }

  // --- Emergency Contacts ---
  Future<Response> getEmergencyContacts() async {
    return _dio.get('/mobile/emergency-contacts');
  }

  Future<Response> addEmergencyContact(Map<String, dynamic> data) async {
    return _dio.post('/mobile/emergency-contacts', data: data);
  }

  Future<Response> updateEmergencyContact(String id, Map<String, dynamic> data) async {
    return _dio.patch('/mobile/emergency-contacts/$id', data: data);
  }

  Future<Response> deleteEmergencyContact(String id) async {
    return _dio.delete('/mobile/emergency-contacts/$id');
  }

  Future<Response> triggerSOS() async {
    return _dio.post('/mobile/emergency-contacts/sos');
  }
}
