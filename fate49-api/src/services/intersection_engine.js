// 교집합 필터 엔진

function extractKeywords(text) {
  // 간단한 키워드 추출 (실제로는 더 정교한 NLP 필요)
  const words = text.toLowerCase()
    .replace(/[^\w\s가-힣]/g, ' ')
    .split(/\s+/)
    .filter(word => word.length > 2);
  
  // 빈도 계산
  const frequency = {};
  words.forEach(word => {
    frequency[word] = (frequency[word] || 0) + 1;
  });
  
  return frequency;
}

function findIntersection(analyses) {
  if (!analyses || analyses.length === 0) return [];
  
  // 각 분석에서 키워드 추출
  const keywordMaps = analyses.map(analysis => {
    if (!analysis || typeof analysis !== 'string') return {};
    return extractKeywords(analysis);
  }).filter(map => Object.keys(map).length > 0);
  
  if (keywordMaps.length === 0) return [];
  
  // 모든 분석에 공통으로 나타나는 키워드 찾기
  const allKeywords = new Set();
  keywordMaps.forEach(map => {
    Object.keys(map).forEach(keyword => allKeywords.add(keyword));
  });
  
  const intersection = [];
  const keywordScores = {};
  
  allKeywords.forEach(keyword => {
    let totalFrequency = 0;
    let analysisCount = 0;
    
    keywordMaps.forEach(map => {
      if (map[keyword] && map[keyword] >= 2) { // 각 분석에서 2회 이상 등장
        totalFrequency += map[keyword];
        analysisCount++;
      }
    });
    
    // 2개 이상의 분석에서 2회 이상 등장한 키워드만 교집합으로 인정
    if (analysisCount >= 2) {
      keywordScores[keyword] = {
        frequency: totalFrequency,
        analysisCount: analysisCount
      };
    }
  });
  
  // 빈도와 분석 개수로 정렬
  const sorted = Object.entries(keywordScores)
    .sort((a, b) => {
      if (b[1].analysisCount !== a[1].analysisCount) {
        return b[1].analysisCount - a[1].analysisCount;
      }
      return b[1].frequency - a[1].frequency;
    })
    .map(entry => entry[0]);
  
  return sorted.slice(0, 10); // 상위 10개만 반환
}

function filterContradictions(analyses) {
  // 모순 키워드 쌍 정의 (예시)
  const contradictions = [
    ['내향적', '외향적'],
    ['적극적', '소극적'],
    ['introverted', 'extroverted'],
    ['active', 'passive']
  ];
  
  // 모순이 발견되면 해당 키워드 제거
  const filtered = analyses.map(analysis => {
    let result = analysis;
    contradictions.forEach(([word1, word2]) => {
      if (result.includes(word1) && result.includes(word2)) {
        // 둘 중 빈도가 낮은 것 제거 (간단한 예시)
        result = result.replace(new RegExp(word2, 'gi'), '');
      }
    });
    return result;
  });
  
  return filtered;
}

module.exports = {
  extractKeywords,
  findIntersection,
  filterContradictions
};
