const { analyzeWithTurbo } = require('./openai_service');

// 연령대별 분석 생성 (GPT 사용)
async function generateAgeAnalysisWithGPT(analyses, currentAge, language) {
  const isKorean = language === 'ko';
  const startAge = 10;
  const endAge = Math.ceil((currentAge + 50) / 10) * 10;
  
  const prompt = isKorean
    ? `다음 분석 결과를 바탕으로 연령대별 분석을 생성하세요:

${analyses.join('\n\n')}

현재 나이: ${currentAge}세

10대부터 ${endAge}대까지 각 연령대별로 인생 흐름과 특징을 분석하여 제공하세요.
각 연령대는 100~150자 정도로 작성하세요.

형식:
**10대:** [내용]
**20대:** [내용]
...
**${endAge}대:** [내용]`
    : `Based on the following analysis results, generate age-based analysis:

${analyses.join('\n\n')}

Current age: ${currentAge} years old

Analyze life flow and characteristics for each age group from 10s to ${endAge}s.
Write approximately 100-150 characters for each age group.

Format:
**10s:** [content]
**20s:** [content]
...
**${endAge}s:** [content]`;

  try {
    const result = await analyzeWithTurbo(prompt);
    return parseAgeAnalysis(result, isKorean);
  } catch (error) {
    console.error('Age analysis generation error:', error);
    // 폴백: 간단한 분석 반환
    return generateSimpleAgeAnalysis(analyses, currentAge, isKorean);
  }
}

function parseAgeAnalysis(text, isKorean) {
  const ageAnalysis = {};
  const agePattern = isKorean ? /(\d+)대[：:]\s*(.+?)(?=\d+대|$)/g : /(\d+)s[：:]\s*(.+?)(?=\d+s|$)/gi;
  
  let match;
  while ((match = agePattern.exec(text)) !== null) {
    const ageGroup = isKorean ? `${match[1]}대` : `${match[1]}s`;
    ageAnalysis[ageGroup] = match[2].trim();
  }
  
  return ageAnalysis;
}

function generateSimpleAgeAnalysis(analyses, currentAge, isKorean) {
  const ageAnalysis = {};
  const endAge = Math.ceil((currentAge + 50) / 10) * 10;
  
  for (let age = 10; age <= endAge; age += 10) {
    const ageGroup = isKorean ? `${age}대` : `${age}s`;
    ageAnalysis[ageGroup] = isKorean
      ? `이 연령대에는 분석 결과의 특성이 두드러지게 나타날 것으로 예상됩니다.`
      : `Characteristics from the analysis are expected to be prominent during this age.`;
  }
  
  return ageAnalysis;
}

module.exports = {
  generateAgeAnalysisWithGPT
};
