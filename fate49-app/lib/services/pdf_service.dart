import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import '../models/analysis_result.dart';

class PdfService {
  static Future<Uint8List> generatePDF(AnalysisResult result, String language) async {
    final pdf = pw.Document();
    final isKorean = language == 'ko';

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(40),
        build: (pw.Context context) {
          final List<pw.Widget> widgets = [];
          
          widgets.add(
            pw.Header(
              level: 0,
              child: pw.Text(
                isKorean ? 'FATE49 AI 상세 분석 결과' : 'FATE49 AI Detailed Analysis',
                style: pw.TextStyle(fontSize: 24, fontWeight: pw.FontWeight.bold),
              ),
            ),
          );
          
          widgets.add(pw.SizedBox(height: 20));
          
          // 성격 핵심
          if (result.personalitySummary.isNotEmpty || result.detailedAnalysis?['personality_core'] != null) {
            widgets.add(
              pw.Text(
                isKorean ? '성격 핵심' : 'Personality Core',
                style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold),
              ),
            );
            widgets.add(pw.SizedBox(height: 10));
            widgets.add(
              pw.Text(
                result.personalitySummary.isNotEmpty 
                    ? result.personalitySummary 
                    : result.detailedAnalysis!['personality_core'].toString(),
              ),
            );
            widgets.add(pw.SizedBox(height: 20));
          }
          
          // 상세 분석 섹션들
          if (result.detailedAnalysis != null) {
            if (result.detailedAnalysis!['saju_analysis'] != null) {
              widgets.add(
                pw.Text(
                  isKorean ? '사주 상세 분석' : 'Detailed Saju Analysis',
                  style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold),
                ),
              );
              widgets.add(pw.SizedBox(height: 10));
              widgets.add(pw.Text(result.detailedAnalysis!['saju_analysis'].toString()));
              widgets.add(pw.SizedBox(height: 20));
            }
            
            if (result.detailedAnalysis!['astrology_analysis'] != null) {
              widgets.add(
                pw.Text(
                  isKorean ? '점성술 심층 분석' : 'In-depth Astrology Analysis',
                  style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold),
                ),
              );
              widgets.add(pw.SizedBox(height: 10));
              widgets.add(pw.Text(result.detailedAnalysis!['astrology_analysis'].toString()));
              widgets.add(pw.SizedBox(height: 20));
            }
            
            if (result.detailedAnalysis!['strategic_advice'] != null && 
                result.detailedAnalysis!['strategic_advice'] is Map) {
              final advice = result.detailedAnalysis!['strategic_advice'] as Map;
              
              widgets.add(
                pw.Text(
                  isKorean ? '인생 전략 제안' : 'Strategic Advice',
                  style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold),
                ),
              );
              widgets.add(pw.SizedBox(height: 10));
              
              if (advice['career'] != null) {
                widgets.add(
                  pw.Text(
                    isKorean ? '커리어' : 'Career',
                    style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold),
                  ),
                );
                widgets.add(pw.Text(advice['career'].toString()));
                widgets.add(pw.SizedBox(height: 10));
              }
              
              if (advice['love'] != null) {
                widgets.add(
                  pw.Text(
                    isKorean ? '연애' : 'Love',
                    style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold),
                  ),
                );
                widgets.add(pw.Text(advice['love'].toString()));
                widgets.add(pw.SizedBox(height: 10));
              }
              
              if (advice['wealth'] != null) {
                widgets.add(
                  pw.Text(
                    isKorean ? '재물' : 'Wealth',
                    style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold),
                  ),
                );
                widgets.add(pw.Text(advice['wealth'].toString()));
                widgets.add(pw.SizedBox(height: 10));
              }
              
              if (advice['timing'] != null) {
                widgets.add(
                  pw.Text(
                    isKorean ? '시기 전략' : 'Timing Strategy',
                    style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold),
                  ),
                );
                widgets.add(pw.Text(advice['timing'].toString()));
                widgets.add(pw.SizedBox(height: 20));
              }
            }
          }
          
          // 연령대별 분석
          if (result.ageAnalysis != null && result.ageAnalysis!.isNotEmpty) {
            widgets.add(
              pw.Text(
                isKorean ? '연령대별 분석' : 'Age-based Analysis',
                style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold),
              ),
            );
            widgets.add(pw.SizedBox(height: 10));
            
            result.ageAnalysis!.forEach((ageGroup, content) {
              widgets.add(
                pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      ageGroup,
                      style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold),
                    ),
                    pw.Text(content),
                    pw.SizedBox(height: 10),
                  ],
                ),
              );
            });
          }
          
          return widgets;
        },
      ),
    );

    return pdf.save();
  }
}
