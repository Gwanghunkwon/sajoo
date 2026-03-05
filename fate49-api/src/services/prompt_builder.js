// 프롬프트 빌더

function buildFreePrompt(data) {
  const { name, birthdate, birthtime, language } = data;
  const isKorean = language === 'ko';

  return isKorean
    ? `이름: ${name}
생년월일: ${birthdate}
출생시간: ${birthtime}

다음 체계를 통합 분석하여 간결한 요약을 제공하세요. 각 섹션을 명확히 구분하여 작성하세요:

**기본 성격 요약:**
(3~5문장으로 성격 특성을 요약)

**오늘의 운세:**
(오늘 하루의 운세를 간단히 요약)

**사주 핵심:**
(사주 명리학 관점에서의 핵심 1줄 요약)

**별자리 핵심:**
(서양 점성술 관점에서의 핵심 1줄 요약)

${data.faceImage ? '**관상 핵심:**\n(관상학 관점에서의 핵심 1줄 요약)\n' : ''}
**교집합 핵심 키워드:**
(위 분석들에서 공통적으로 나타나는 키워드 3개를 나열)

총 800~1,000자 이내로 작성하세요.`
    : `Name: ${name}
Birthdate: ${birthdate}
Birth Time: ${birthtime}

Provide a concise summary integrating the following systems. Clearly separate each section:

**Basic Personality Summary:**
(Summarize personality traits in 3-5 sentences)

**Today's Fortune:**
(Briefly summarize today's fortune)

**Saju Core:**
(One-line summary from Saju perspective)

**Astrology Core:**
(One-line summary from Western astrology perspective)

${data.faceImage ? '**Face Reading Core:**\n(One-line summary from face reading perspective)\n' : ''}
**Intersection Keywords:**
(List 3 keywords that commonly appear across the above analyses)

Write within 800-1,000 characters.`;
}

function buildPremiumPrompt(data) {
  const { name, birthdate, birthtime, language } = data;
  const isKorean = language === 'ko';
  
  // 현재 나이 계산
  const birthYear = parseInt(birthdate.split('-')[0]);
  const currentYear = new Date().getFullYear();
  const currentAge = currentYear - birthYear;
  const maxAge = Math.ceil((currentAge + 50) / 10) * 10;

  return isKorean
    ? `이름: ${name}
생년월일: ${birthdate}
출생시간: ${birthtime}

다음 구조로 상세 분석을 제공하세요. 각 섹션을 명확히 구분하여 작성하세요:

**1. Personality Core (성격 핵심)**
[성격의 핵심 특성을 요약]

**2. Saju Analysis (사주 상세 분석)**
- 오행 강약 분석
- 기질 분석
- 인생 흐름 3단계 (과거/현재/미래)

**3. Astrology Analysis (점성술 심층 분석)**
- 태양/달/행성 해석
- 관계/직업 특성

${data.faceImage ? '**4. Face Reading Analysis (관상 상세 분석)**\n- 이마/눈/코/턱 구분 분석\n' : ''}
${data.palmImage ? '**5. Palmistry Analysis (손금 상세 분석)**\n- 생명선/심장선/머리선/운명선 분석\n' : ''}
**6. Cross-Consistent Traits Only (교집합 분석)**
- 공통 키워드 추출 (2회 이상 등장한 것만)
- 핵심 기질 정의

**7. Strategic Advice (인생 전략 제안)**
- 커리어: [내용]
- 연애: [내용]
- 재물: [내용]
- 시기 전략: [내용]

**8. Age-based Analysis (연령대별 분석)**
현재 나이: ${currentAge}세
- 10대: [내용]
- 20대: [내용]
- 30대: [내용]
${currentAge >= 40 ? '- 40대: [내용]\n' : ''}${currentAge >= 50 ? '- 50대: [내용]\n' : ''}${currentAge >= 60 ? '- 60대: [내용]\n' : ''}${currentAge >= 70 ? '- 70대: [내용]\n' : ''}${currentAge >= 80 ? '- 80대: [내용]\n' : ''}${currentAge >= 90 ? '- 90대: [내용]\n' : ''}- ${maxAge}대: [내용]

총 3,000~5,000자로 작성하세요. 공통적으로 2회 이상 등장하는 성향만 교집합으로 인정하고, 모순되는 분석은 배제하세요. 의료/법률 조언은 금지합니다.`
    : `Name: ${name}
Birthdate: ${birthdate}
Birth Time: ${birthtime}

Provide detailed analysis in the following structure. Clearly separate each section:

**1. Personality Core**
[Summarize core personality traits]

**2. Saju Analysis**
- Five elements strength analysis
- Temperament analysis
- Life flow (3 stages: past/present/future)

**3. Astrology Analysis**
- Sun/Moon/Planet interpretation
- Relationship/Career characteristics

${data.faceImage ? '**4. Face Reading Analysis**\n- Forehead/Eyes/Nose/Chin analysis\n' : ''}
${data.palmImage ? '**5. Palmistry Analysis**\n- Life line/Heart line/Head line/Fate line analysis\n' : ''}
**6. Cross-Consistent Traits Only**
- Common keywords extraction (only those appearing 2+ times)
- Core temperament definition

**7. Strategic Advice**
- Career: [content]
- Love: [content]
- Wealth: [content]
- Timing strategy: [content]

**8. Age-based Analysis**
Current age: ${currentAge} years old
- 10s: [content]
- 20s: [content]
- 30s: [content]
${currentAge >= 40 ? '- 40s: [content]\n' : ''}${currentAge >= 50 ? '- 50s: [content]\n' : ''}${currentAge >= 60 ? '- 60s: [content]\n' : ''}${currentAge >= 70 ? '- 70s: [content]\n' : ''}${currentAge >= 80 ? '- 80s: [content]\n' : ''}${currentAge >= 90 ? '- 90s: [content]\n' : ''}- ${maxAge}s: [content]

Write 3,000-5,000 characters. Only traits appearing 2+ times are considered intersection. Exclude contradictory analyses. Do not provide medical or legal advice.`;
}

function buildIndividualPrompts(data, type) {
  const { name, birthdate, birthtime, language } = data;
  const isKorean = language === 'ko';

  const prompts = {
    saju: isKorean
      ? `이름: ${name}, 생년월일: ${birthdate}, 출생시간: ${birthtime}
사주(명리학) 분석을 수행하세요.`
      : `Name: ${name}, Birthdate: ${birthdate}, Birth Time: ${birthtime}
Perform Saju (Korean fortune telling) analysis.`,
    
    astrology: isKorean
      ? `이름: ${name}, 생년월일: ${birthdate}, 출생시간: ${birthtime}
서양 점성술 분석을 수행하세요.`
      : `Name: ${name}, Birthdate: ${birthdate}, Birth Time: ${birthtime}
Perform Western astrology analysis.`,
    
    face: isKorean
      ? `이름: ${name}, 생년월일: ${birthdate}
제공된 얼굴 사진을 바탕으로 관상학 분석을 수행하세요.`
      : `Name: ${name}, Birthdate: ${birthdate}
Perform face reading analysis based on the provided face photo.`,
    
    palm: isKorean
      ? `이름: ${name}, 생년월일: ${birthdate}
제공된 손 사진을 바탕으로 손금 분석을 수행하세요.`
      : `Name: ${name}, Birthdate: ${birthdate}
Perform palmistry analysis based on the provided palm photo.`,
    
    divination: isKorean
      ? `이름: ${name}, 생년월일: ${birthdate}, 출생시간: ${birthtime}
신점 스타일의 직관적 메시지를 제공하세요.`
      : `Name: ${name}, Birthdate: ${birthdate}, Birth Time: ${birthtime}
Provide an intuitive divination-style message.`
  };

  return prompts[type];
}

module.exports = {
  buildFreePrompt,
  buildPremiumPrompt,
  buildIndividualPrompts
};
