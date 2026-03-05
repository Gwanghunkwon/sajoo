// 다국어 지원 유틸리티

class Localization {
  static Map<String, Map<String, String>> translations = {
    'ko': {
      'app_name': 'FATE49 AI',
      'select_language': '언어를 선택하세요',
      'korean': '한국어',
      'english': 'English',
      'enter_info': '정보 입력',
      'name': '이름 (필수)',
      'birthdate': '생년월일 (필수)',
      'birthtime': '출생시간 (선택)',
      'face_photo': '얼굴 사진 업로드 (선택)',
      'palm_photo': '손 사진 업로드 (선택)',
      'start_free_analysis': '무료 분석 시작',
      'analyzing': '분석 중...',
      'analysis_result': '분석 결과',
      'personality_summary': '기본 성격 요약',
      'today_fortune': '오늘의 운세',
      'saju_summary': '사주 핵심',
      'astrology_summary': '별자리 핵심',
      'face_summary': '관상 핵심',
      'intersection_keywords': '교집합 핵심 키워드',
      'view_detailed_analysis': '상세 분석 보기 (9,900원)',
      'detailed_analysis': '상세 분석 결과',
      'save_pdf': 'PDF 저장',
      'error': '오류',
      'retry': '다시 시도',
    },
    'en': {
      'app_name': 'FATE49 AI',
      'select_language': 'Select Language',
      'korean': '한국어',
      'english': 'English',
      'enter_info': 'Enter Information',
      'name': 'Name (Required)',
      'birthdate': 'Birthdate (Required)',
      'birthtime': 'Birth Time (Optional)',
      'face_photo': 'Upload Face Photo (Optional)',
      'palm_photo': 'Upload Palm Photo (Optional)',
      'start_free_analysis': 'Start Free Analysis',
      'analyzing': 'Analyzing...',
      'analysis_result': 'Analysis Result',
      'personality_summary': 'Personality Summary',
      'today_fortune': 'Today\'s Fortune',
      'saju_summary': 'Saju Summary',
      'astrology_summary': 'Astrology Summary',
      'face_summary': 'Face Reading Summary',
      'intersection_keywords': 'Intersection Keywords',
      'view_detailed_analysis': 'View Detailed Analysis (₩9,900)',
      'detailed_analysis': 'Detailed Analysis Result',
      'save_pdf': 'Save PDF',
      'error': 'Error',
      'retry': 'Retry',
    },
  };

  static String translate(String key, String language) {
    return translations[language]?[key] ?? key;
  }
}
