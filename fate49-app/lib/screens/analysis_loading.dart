import 'package:flutter/material.dart';
import '../models/analysis_request.dart';
import '../services/api_service.dart';
import 'free_result.dart';
import 'upgrade_prompt.dart';

class AnalysisLoadingScreen extends StatefulWidget {
  final AnalysisRequest request;

  const AnalysisLoadingScreen({super.key, required this.request});

  @override
  State<AnalysisLoadingScreen> createState() => _AnalysisLoadingScreenState();
}

class _AnalysisLoadingScreenState extends State<AnalysisLoadingScreen> {
  final ApiService _apiService = ApiService();
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _performAnalysis();
  }

  Future<void> _performAnalysis() async {
    try {
      final result = await _apiService.analyzeFree(widget.request);
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => FreeResultScreen(
              result: result,
              language: widget.request.language,
              originalRequest: widget.request,
            ),
          ),
        );
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
        _error = e.toString();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isKorean = widget.request.language == 'ko';

    return Scaffold(
      body: Center(
        child: _isLoading
            ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const CircularProgressIndicator(),
                  const SizedBox(height: 20),
                  Text(
                    isKorean ? '분석 중...' : 'Analyzing...',
                    style: const TextStyle(fontSize: 18),
                  ),
                ],
              )
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error, size: 64, color: Colors.red),
                  const SizedBox(height: 20),
                  Text(
                    isKorean ? '분석 실패' : 'Analysis Failed',
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Text(_error ?? ''),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text(isKorean ? '돌아가기' : 'Go Back'),
                  ),
                ],
              ),
      ),
    );
  }
}
