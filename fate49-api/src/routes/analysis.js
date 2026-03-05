const express = require('express');
const router = express.Router();
const { analyzeFree, analyzePremium } = require('../services/analysis_service');
const { validateImageSize } = require('../utils/image_processor');

// 무료 분석
router.post('/analyze/free', async (req, res) => {
  try {
    const { name, birthdate, birthtime, language, face_image, palm_image } = req.body;

    // 입력 검증
    if (!name || !birthdate || !language) {
      return res.status(400).json({
        status: 'error',
        message: 'Missing required fields: name, birthdate, language'
      });
    }

    // 이름 길이 검증
    if (name.length < 2 || name.length > 20) {
      return res.status(400).json({
        status: 'error',
        message: 'Name must be between 2 and 20 characters'
      });
    }

    // 이미지 크기 검증
    if (face_image) {
      const faceValidation = validateImageSize(face_image);
      if (!faceValidation.valid) {
        return res.status(400).json({
          status: 'error',
          message: `Face image size ${faceValidation.size.toFixed(2)}MB exceeds limit ${faceValidation.maxSize}MB`
        });
      }
    }

    if (palm_image) {
      const palmValidation = validateImageSize(palm_image);
      if (!palmValidation.valid) {
        return res.status(400).json({
          status: 'error',
          message: `Palm image size ${palmValidation.size.toFixed(2)}MB exceeds limit ${palmValidation.maxSize}MB`
        });
      }
    }

    const result = await analyzeFree({
      name,
      birthdate,
      birthtime: birthtime || '12:00',
      language,
      faceImage: face_image,
      palmImage: palm_image
    });

    res.json({
      status: 'success',
      data: result
    });
  } catch (error) {
    console.error('Free analysis error:', error);
    res.status(500).json({
      status: 'error',
      message: error.message || 'Analysis failed'
    });
  }
});

// 유료 분석
router.post('/analyze/premium', async (req, res) => {
  try {
    const { name, birthdate, birthtime, language, face_image, palm_image, payment_id } = req.body;

    // 입력 검증
    if (!name || !birthdate || !language || !payment_id) {
      return res.status(400).json({
        status: 'error',
        message: 'Missing required fields: name, birthdate, language, payment_id'
      });
    }

    // 이름 길이 검증
    if (name.length < 2 || name.length > 20) {
      return res.status(400).json({
        status: 'error',
        message: 'Name must be between 2 and 20 characters'
      });
    }

    // 이미지 크기 검증
    if (face_image) {
      const faceValidation = validateImageSize(face_image);
      if (!faceValidation.valid) {
        return res.status(400).json({
          status: 'error',
          message: `Face image size ${faceValidation.size.toFixed(2)}MB exceeds limit ${faceValidation.maxSize}MB`
        });
      }
    }

    if (palm_image) {
      const palmValidation = validateImageSize(palm_image);
      if (!palmValidation.valid) {
        return res.status(400).json({
          status: 'error',
          message: `Palm image size ${palmValidation.size.toFixed(2)}MB exceeds limit ${palmValidation.maxSize}MB`
        });
      }
    }

    // TODO: 결제 검증 로직 추가 (실제 스토어 API 연동 필요)

    const result = await analyzePremium({
      name,
      birthdate,
      birthtime: birthtime || '12:00',
      language,
      faceImage: face_image,
      palmImage: palm_image
    });

    res.json({
      status: 'success',
      data: result
    });
  } catch (error) {
    console.error('Premium analysis error:', error);
    res.status(500).json({
      status: 'error',
      message: error.message || 'Analysis failed'
    });
  }
});

// 결제 검증
router.post('/verify-payment', async (req, res) => {
  try {
    const { payment_id, platform } = req.body;

    // TODO: 실제 결제 검증 로직 구현
    // App Store / Google Play 결제 검증

    res.json({
      status: 'success',
      verified: true
    });
  } catch (error) {
    console.error('Payment verification error:', error);
    res.status(500).json({
      status: 'error',
      message: error.message || 'Payment verification failed'
    });
  }
});

module.exports = router;
