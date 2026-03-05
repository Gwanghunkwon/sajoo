class AnalysisResult {
  final String personalitySummary;
  final String todayFortune;
  final String? sajuSummary;
  final String? astrologySummary;
  final String? faceSummary;
  final List<String> intersectionKeywords;
  final int wordCount;

  // 유료 분석 전용 필드
  final Map<String, dynamic>? detailedAnalysis;
  final Map<String, String>? ageAnalysis; // 연령대별 분석

  AnalysisResult({
    required this.personalitySummary,
    required this.todayFortune,
    this.sajuSummary,
    this.astrologySummary,
    this.faceSummary,
    required this.intersectionKeywords,
    required this.wordCount,
    this.detailedAnalysis,
    this.ageAnalysis,
  });

  factory AnalysisResult.fromJson(Map<String, dynamic> json) {
    // 무료 분석 응답
    if (json['personality_summary'] != null) {
      return AnalysisResult(
        personalitySummary: json['personality_summary'] ?? '',
        todayFortune: json['today_fortune'] ?? '',
        sajuSummary: json['saju_summary'],
        astrologySummary: json['astrology_summary'],
        faceSummary: json['face_summary'],
        intersectionKeywords: List<String>.from(json['intersection_keywords'] ?? []),
        wordCount: json['word_count'] ?? 0,
      );
    }
    
    // 유료 분석 응답
    final data = json['data'] ?? json;
    return AnalysisResult(
      personalitySummary: data['personality_core'] ?? '',
      todayFortune: '',
      sajuSummary: null,
      astrologySummary: null,
      faceSummary: null,
      intersectionKeywords: data['cross_consistent_traits']?['keywords'] != null
          ? List<String>.from(data['cross_consistent_traits']['keywords'])
          : [],
      wordCount: data['word_count'] ?? 0,
      detailedAnalysis: {
        'personality_core': data['personality_core'],
        'saju_analysis': data['saju_analysis'],
        'astrology_analysis': data['astrology_analysis'],
        'face_reading_analysis': data['face_reading_analysis'],
        'palmistry_analysis': data['palmistry_analysis'],
        'cross_consistent_traits': data['cross_consistent_traits'],
        'strategic_advice': data['strategic_advice'],
      },
      ageAnalysis: data['age_analysis'] != null 
          ? Map<String, String>.from(data['age_analysis'])
          : null,
    );
  }
}
