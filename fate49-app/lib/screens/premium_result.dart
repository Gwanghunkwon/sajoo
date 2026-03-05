import 'package:flutter/material.dart';
import 'package:printing/printing.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import '../models/analysis_result.dart';
import '../services/pdf_service.dart';

class PremiumResultScreen extends StatelessWidget {
  final AnalysisResult result;
  final String language;

  const PremiumResultScreen({super.key, required this.result, required this.language});

  bool get _isKorean => language == 'ko';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isKorean ? '상세 분석 결과' : 'Detailed Analysis Result'),
        actions: [
          IconButton(
            icon: const Icon(Icons.download),
            onPressed: () => _savePDF(context),
            tooltip: _isKorean ? 'PDF 저장' : 'Save PDF',
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (result.detailedAnalysis != null) ...[
              _buildSection(
                _isKorean ? '성격 핵심' : 'Personality Core',
                result.personalitySummary.isNotEmpty ? result.personalitySummary : (result.detailedAnalysis!['personality_core']?.toString() ?? ''),
              ),
              if (result.detailedAnalysis!['saju_analysis'] != null)
                _buildSection(
                  _isKorean ? '사주 상세 분석' : 'Detailed Saju Analysis',
                  result.detailedAnalysis!['saju_analysis'].toString(),
                ),
              if (result.detailedAnalysis!['astrology_analysis'] != null)
                _buildSection(
                  _isKorean ? '점성술 심층 분석' : 'In-depth Astrology Analysis',
                  result.detailedAnalysis!['astrology_analysis'].toString(),
                ),
              if (result.detailedAnalysis!['face_reading_analysis'] != null)
                _buildSection(
                  _isKorean ? '관상 상세 분석' : 'Detailed Face Reading',
                  result.detailedAnalysis!['face_reading_analysis'].toString(),
                ),
              if (result.detailedAnalysis!['palmistry_analysis'] != null)
                _buildSection(
                  _isKorean ? '손금 상세 분석' : 'Detailed Palmistry',
                  result.detailedAnalysis!['palmistry_analysis'].toString(),
                ),
              if (result.detailedAnalysis!['cross_consistent_traits'] != null)
                _buildSection(
                  _isKorean ? '교집합 분석' : 'Intersection Analysis',
                  result.detailedAnalysis!['cross_consistent_traits']['description']?.toString() ?? 
                  result.detailedAnalysis!['cross_consistent_traits'].toString(),
                ),
              if (result.detailedAnalysis!['strategic_advice'] != null) ...[
                _buildSection(
                  _isKorean ? '인생 전략 제안' : 'Strategic Advice',
                  '',
                ),
                if (result.detailedAnalysis!['strategic_advice'] is Map) ...[
                  _buildSubSection(
                    _isKorean ? '커리어' : 'Career',
                    result.detailedAnalysis!['strategic_advice']['career']?.toString() ?? '',
                  ),
                  _buildSubSection(
                    _isKorean ? '연애' : 'Love',
                    result.detailedAnalysis!['strategic_advice']['love']?.toString() ?? '',
                  ),
                  _buildSubSection(
                    _isKorean ? '재물' : 'Wealth',
                    result.detailedAnalysis!['strategic_advice']['wealth']?.toString() ?? '',
                  ),
                  _buildSubSection(
                    _isKorean ? '시기 전략' : 'Timing Strategy',
                    result.detailedAnalysis!['strategic_advice']['timing']?.toString() ?? '',
                  ),
                ],
              ],
            ],
            if (result.ageAnalysis != null && result.ageAnalysis!.isNotEmpty) ...[
              const SizedBox(height: 20),
              Text(
                _isKorean ? '연령대별 분석' : 'Age-based Analysis',
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              ...result.ageAnalysis!.entries.map((entry) => _buildAgeCard(entry.key, entry.value)),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildSection(String title, String content) {
    if (content.isEmpty) return const SizedBox.shrink();
    
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Text(content),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSubSection(String title, String content) {
    if (content.isEmpty) return const SizedBox.shrink();
    
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 5),
          Text(content),
        ],
      ),
    );
  }

  Widget _buildAgeCard(String ageGroup, String content) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      color: Colors.purple.shade50,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              ageGroup,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 5),
            Text(content),
          ],
        ),
      ),
    );
  }

  Future<void> _savePDF(BuildContext context) async {
    try {
      final pdf = await PdfService.generatePDF(result, language);
      await Printing.layoutPdf(
        onLayout: (PdfPageFormat format) async => pdf,
      );
      
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(_isKorean ? 'PDF 저장 완료' : 'PDF saved')),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(_isKorean ? 'PDF 저장 실패: $e' : 'PDF save failed: $e')),
        );
      }
    }
  }
}
