import 'package:flutter/material.dart';
import '../models/analysis_result.dart';
import 'upgrade_prompt.dart';

class FreeResultScreen extends StatelessWidget {
  final AnalysisResult result;
  final String language;
  final dynamic originalRequest; // AnalysisRequest 또는 null

  const FreeResultScreen({
    super.key,
    required this.result,
    required this.language,
    this.originalRequest,
  });

  bool get _isKorean => language == 'ko';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isKorean ? '분석 결과' : 'Analysis Result'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _isKorean ? '기본 성격 요약' : 'Personality Summary',
                      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    Text(result.personalitySummary),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _isKorean ? '오늘의 운세' : 'Today\'s Fortune',
                      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    Text(result.todayFortune),
                  ],
                ),
              ),
            ),
            if (result.sajuSummary != null) ...[
              const SizedBox(height: 20),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _isKorean ? '사주 핵심' : 'Saju Summary',
                        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 10),
                      Text(result.sajuSummary!),
                    ],
                  ),
                ),
              ),
            ],
            if (result.astrologySummary != null) ...[
              const SizedBox(height: 20),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _isKorean ? '별자리 핵심' : 'Astrology Summary',
                        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 10),
                      Text(result.astrologySummary!),
                    ],
                  ),
                ),
              ),
            ],
            if (result.faceSummary != null) ...[
              const SizedBox(height: 20),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _isKorean ? '관상 핵심' : 'Face Reading Summary',
                        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 10),
                      Text(result.faceSummary!),
                    ],
                  ),
                ),
              ),
            ],
            const SizedBox(height: 20),
            Card(
              color: Colors.purple.shade50,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _isKorean ? '교집합 핵심 키워드' : 'Intersection Keywords',
                      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: result.intersectionKeywords.map((keyword) {
                        return Chip(
                          label: Text(keyword),
                          backgroundColor: Colors.purple.shade200,
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => UpgradePromptScreen(
                      language: language,
                      originalRequest: originalRequest,
                    ),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 15),
                backgroundColor: Colors.purple,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 50),
              ),
              child: Text(
                _isKorean ? '상세 분석 보기 (9,900원)' : 'View Detailed Analysis (₩9,900)',
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
