import 'package:flutter/foundation.dart';
import 'package:dio/dio.dart';
import '../models/analysis_request.dart';
import '../models/analysis_result.dart';

class ApiService extends ChangeNotifier {
  final Dio _dio = Dio();
  static const String baseUrl = 'http://43.201.70.215:3000/api/v1'; // 프로덕션 환경

  ApiService() {
    _dio.options.baseURL = baseUrl;
    _dio.options.connectTimeout = const Duration(seconds: 30);
    _dio.options.receiveTimeout = const Duration(seconds: 30);
  }

  Future<AnalysisResult> analyzeFree(AnalysisRequest request) async {
    try {
      final response = await _dio.post(
        '/analyze/free',
        data: request.toJson(),
      );

      if (response.statusCode == 200) {
        return AnalysisResult.fromJson(response.data['data']);
      } else {
        throw Exception('분석 실패: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('분석 중 오류 발생: $e');
    }
  }

  Future<AnalysisResult> analyzePremium(
    AnalysisRequest request,
    String paymentId,
  ) async {
    try {
      final response = await _dio.post(
        '/analyze/premium',
        data: {
          ...request.toJson(),
          'payment_id': paymentId,
        },
      );

      if (response.statusCode == 200) {
        return AnalysisResult.fromJson(response.data['data']);
      } else {
        throw Exception('분석 실패: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('분석 중 오류 발생: $e');
    }
  }

  Future<bool> verifyPayment(String paymentId, String platform) async {
    try {
      final response = await _dio.post(
        '/verify-payment',
        data: {
          'payment_id': paymentId,
          'platform': platform,
        },
      );

      return response.statusCode == 200 && response.data['status'] == 'success';
    } catch (e) {
      return false;
    }
  }
}
