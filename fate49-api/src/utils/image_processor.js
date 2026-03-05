// 이미지 처리 유틸리티

function validateImageSize(base64Image, maxSizeMB = 5) {
  if (!base64Image) return { valid: true };
  
  const sizeInBytes = (base64Image.length * 3) / 4;
  const sizeInMB = sizeInBytes / (1024 * 1024);
  
  return {
    valid: sizeInMB <= maxSizeMB,
    size: sizeInMB,
    maxSize: maxSizeMB
  };
}

function compressImageIfNeeded(base64Image, maxSizeMB = 5) {
  const validation = validateImageSize(base64Image, maxSizeMB);
  
  if (validation.valid) {
    return base64Image;
  }
  
  // 간단한 압축 (실제로는 이미지 라이브러리 사용 필요)
  // 여기서는 기본값 반환
  console.warn(`Image size ${validation.size.toFixed(2)}MB exceeds limit ${maxSizeMB}MB`);
  return base64Image; // 실제로는 압축 로직 필요
}

module.exports = {
  validateImageSize,
  compressImageIfNeeded
};
