// 에러 핸들링 미들웨어

function errorHandler(err, req, res, next) {
  console.error('Error:', err);

  // OpenAI API 에러
  if (err.response) {
    return res.status(err.response.status || 500).json({
      status: 'error',
      message: err.response.data?.error?.message || 'OpenAI API error',
      code: err.response.status
    });
  }

  // 타임아웃 에러
  if (err.code === 'ETIMEDOUT' || err.message.includes('timeout')) {
    return res.status(504).json({
      status: 'error',
      message: 'Request timeout. Please try again.',
      code: 504
    });
  }

  // 일반 에러
  res.status(err.status || 500).json({
    status: 'error',
    message: err.message || 'Internal server error',
    code: err.status || 500
  });
}

module.exports = errorHandler;
