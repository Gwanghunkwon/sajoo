const OpenAI = require('openai');

const openai = new OpenAI({
  apiKey: process.env.OPENAI_API_KEY
});

// 무료 분석용 (GPT-4o Mini)
async function analyzeWithMini(prompt, imageBase64 = null) {
  const messages = [
    {
      role: 'system',
      content: 'You are a professional fortune teller who combines Saju (Korean fortune telling), Western astrology, face reading, palmistry, and intuitive divination. Provide accurate and meaningful analysis.'
    },
    {
      role: 'user',
      content: imageBase64 
        ? [
            { type: 'text', text: prompt },
            { type: 'image_url', image_url: { url: `data:image/jpeg;base64,${imageBase64}` } }
          ]
        : prompt
    }
  ];

  const response = await openai.chat.completions.create({
    model: 'gpt-4o-mini',
    messages: messages,
    max_tokens: 1000,
    temperature: 0.7,
    timeout: 30000 // 30초 타임아웃
  });

  return response.choices[0].message.content;
}

// 유료 분석용 (GPT-4 Turbo 또는 GPT-5.2)
async function analyzeWithTurbo(prompt, imageBase64 = null) {
  const messages = [
    {
      role: 'system',
      content: 'You are a professional fortune teller who combines Saju (Korean fortune telling), Western astrology, face reading, palmistry, and intuitive divination. Provide detailed, comprehensive analysis. Do not provide medical or legal advice.'
    },
    {
      role: 'user',
      content: imageBase64 
        ? [
            { type: 'text', text: prompt },
            { type: 'image_url', image_url: { url: `data:image/jpeg;base64,${imageBase64}` } }
          ]
        : prompt
    }
  ];

  const response = await openai.chat.completions.create({
    model: 'gpt-4-turbo-preview', // GPT-5.2 출시 시 변경
    messages: messages,
    max_tokens: 5000,
    temperature: 0.7,
    timeout: 60000 // 60초 타임아웃
  });

  return response.choices[0].message.content;
}

module.exports = {
  analyzeWithMini,
  analyzeWithTurbo
};
