class AnalysisRequest {
  final String name;
  final String birthdate; // YYYY-MM-DD
  final String? birthtime; // HH:MM
  final String language; // 'ko' or 'en'
  final String? faceImage; // base64 encoded
  final String? palmImage; // base64 encoded

  AnalysisRequest({
    required this.name,
    required this.birthdate,
    this.birthtime,
    required this.language,
    this.faceImage,
    this.palmImage,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'birthdate': birthdate,
      'birthtime': birthtime ?? '12:00',
      'language': language,
      if (faceImage != null) 'face_image': faceImage,
      if (palmImage != null) 'palm_image': palmImage,
    };
  }
}
