const { analyzeWithMini, analyzeWithTurbo } = require('./openai_service');
const { buildFreePrompt, buildPremiumPrompt, buildIndividualPrompts } = require('./prompt_builder');
const { findIntersection, filterContradictions } = require('./intersection_engine');
const { generateAgeAnalysisWithGPT } = require('./age_analysis_service');

// 무료 분석
async function analyzeFree(data) {
  const prompt = buildFreePrompt(data);
  
  // GPT-4o Mini로 분석
  const result = await analyzeWithMini(prompt, data.faceImage);
  
  // 결과 파싱 개선
  const isKorean = data.language === 'ko';
  const lines = result.split('\n').filter(line => line.trim());
  
  // 섹션별 추출
  let personalitySummary = '';
  let todayFortune = '';
  let sajuSummary = '';
  let astrologySummary = '';
  let faceSummary = '';
  const keywords = [];
  
  let currentSection = '';
  for (const line of lines) {
    if (line.match(/성격|Personality|기본/i)) {
      currentSection = 'personality';
      continue;
    }
    if (line.match(/운세|Fortune|오늘/i)) {
      currentSection = 'fortune';
      continue;
    }
    if (line.match(/사주|Saju/i)) {
      currentSection = 'saju';
      continue;
    }
    if (line.match(/별자리|Astrology/i)) {
      currentSection = 'astrology';
      continue;
    }
    if (line.match(/관상|Face/i)) {
      currentSection = 'face';
      continue;
    }
    if (line.match(/키워드|Keywords?/i)) {
      const keywordMatch = line.match(/[:：]\s*(.+)/);
      if (keywordMatch) {
        keywords.push(...keywordMatch[1].split(/[,，]/).map(k => k.trim()).filter(k => k));
      }
      continue;
    }
    
    // 내용 추가
    if (currentSection === 'personality') {
      personalitySummary += line + ' ';
    } else if (currentSection === 'fortune') {
      todayFortune += line + ' ';
    } else if (currentSection === 'saju') {
      sajuSummary += line + ' ';
    } else if (currentSection === 'astrology') {
      astrologySummary += line + ' ';
    } else if (currentSection === 'face') {
      faceSummary += line + ' ';
    }
  }
  
  // 기본값 설정
  if (!personalitySummary) {
    personalitySummary = result.substring(0, Math.min(300, result.length));
  }
  if (!todayFortune) {
    const fortuneStart = result.indexOf(isKorean ? '운세' : 'Fortune');
    todayFortune = fortuneStart > 0 
      ? result.substring(fortuneStart, Math.min(fortuneStart + 300, result.length))
      : result.substring(Math.min(300, result.length), Math.min(600, result.length));
  }
  
  return {
    personality_summary: personalitySummary.trim() || result.substring(0, 200),
    today_fortune: todayFortune.trim() || result.substring(200, 400),
    saju_summary: sajuSummary.trim() || (result.match(/사주|Saju/i) ? result.substring(0, 100) : ''),
    astrology_summary: astrologySummary.trim() || (result.match(/별자리|Astrology/i) ? result.substring(0, 100) : ''),
    face_summary: data.faceImage ? (faceSummary.trim() || (result.match(/관상|Face/i) ? result.substring(0, 100) : '')) : null,
    intersection_keywords: keywords.slice(0, 3).length > 0 ? keywords.slice(0, 3) : extractKeywordsFromResult(result),
    word_count: result.length
  };
}

// 유료 분석
async function analyzePremium(data) {
  // 5개 분석을 병렬로 실행
  const [sajuResult, astrologyResult, faceResult, palmResult, divinationResult] = await Promise.all([
    analyzeWithTurbo(buildIndividualPrompts(data, 'saju')),
    analyzeWithTurbo(buildIndividualPrompts(data, 'astrology')),
    data.faceImage ? analyzeWithTurbo(buildIndividualPrompts(data, 'face'), data.faceImage) : null,
    data.palmImage ? analyzeWithTurbo(buildIndividualPrompts(data, 'palm'), data.palmImage) : null,
    analyzeWithTurbo(buildIndividualPrompts(data, 'divination'))
  ]);
  
  // 모순 제거
  const filteredResults = filterContradictions([
    sajuResult,
    astrologyResult,
    faceResult,
    palmResult,
    divinationResult
  ].filter(Boolean));
  
  // 교집합 키워드 추출
  const intersectionKeywords = findIntersection(filteredResults);
  
  // 연령대별 분석 생성
  const birthYear = parseInt(data.birthdate.split('-')[0]);
  const currentYear = new Date().getFullYear();
  const currentAge = currentYear - birthYear;
  
  // GPT를 사용한 연령대별 분석 생성
  let ageAnalysis;
  try {
    ageAnalysis = await generateAgeAnalysisWithGPT(filteredResults, currentAge, data.language);
  } catch (error) {
    console.error('Age analysis error, using fallback:', error);
    ageAnalysis = generateAgeAnalysis(filteredResults, currentAge);
  }
  
  // 최종 프롬프트로 통합 분석 요청
  const finalPrompt = buildPremiumPrompt(data);
  const integratedResult = await analyzeWithTurbo(finalPrompt, data.faceImage);
  
  return {
    personality_core: integratedResult.substring(0, 500),
    saju_analysis: sajuResult,
    astrology_analysis: astrologyResult,
    face_reading_analysis: faceResult,
    palmistry_analysis: palmResult,
    cross_consistent_traits: {
      keywords: intersectionKeywords,
      description: `공통 키워드: ${intersectionKeywords.join(', ')}`
    },
    strategic_advice: {
      career: extractSection(integratedResult, '커리어', 'Career'),
      love: extractSection(integratedResult, '연애', 'Love'),
      wealth: extractSection(integratedResult, '재물', 'Wealth'),
      timing: extractSection(integratedResult, '시기', 'Timing')
    },
    age_analysis: ageAnalysis,
    word_count: integratedResult.length
  };
}

// 헬퍼 함수들
function extractKeywordsFromResult(text) {
  const keywords = [];
  const keywordPatterns = [
    /키워드[:\s]+([^\n]+)/i,
    /keywords?[:\s]+([^\n]+)/i
  ];
  
  keywordPatterns.forEach(pattern => {
    const match = text.match(pattern);
    if (match) {
      keywords.push(...match[1].split(/[,，]/).map(k => k.trim()).filter(k => k));
    }
  });
  
  return keywords.slice(0, 3);
}

function generateAgeAnalysis(analyses, currentAge) {
  const ageAnalysis = {};
  
  // 10대부터 현재나이+50까지
  const startAge = 10;
  const endAge = Math.ceil((currentAge + 50) / 10) * 10;
  
  for (let age = startAge; age <= endAge; age += 10) {
    const ageGroup = `${age}대`;
    const ageRange = age === startAge ? `${age}대 초반` : age === endAge ? `${age}대 후반` : `${age}대`;
    
    // 각 연령대별 특성 생성 (실제로는 GPT로 생성해야 함)
    const analysisText = analyses[0]?.substring(0, 200) || '분석 결과';
    ageAnalysis[ageGroup] = `이 연령대(${ageRange})에는 ${analysisText}의 특성이 두드러지게 나타날 것으로 예상됩니다. 이 시기에는 인생의 중요한 전환점이 있을 수 있으며, 각 분석 체계에서 공통적으로 나타난 특성들이 더욱 명확해질 것입니다.`;
  }
  
  return ageAnalysis;
}

function extractSection(text, koreanKeyword, englishKeyword) {
  const pattern = new RegExp(`(${koreanKeyword}|${englishKeyword})[:\s]+([^\n]+)`, 'i');
  const match = text.match(pattern);
  return match ? match[2].trim() : '';
}

module.exports = {
  analyzeFree,
  analyzePremium
};
