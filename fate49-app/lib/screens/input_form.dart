import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'dart:convert';
import '../models/analysis_request.dart';
import '../services/api_service.dart';
import 'analysis_loading.dart';

class InputFormScreen extends StatefulWidget {
  final String language;

  const InputFormScreen({super.key, required this.language});

  @override
  State<InputFormScreen> createState() => _InputFormScreenState();
}

class _InputFormScreenState extends State<InputFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;
  File? _faceImage;
  File? _palmImage;
  final ImagePicker _picker = ImagePicker();

  bool get _isKorean => widget.language == 'ko';

  Future<void> _selectDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().subtract(const Duration(days: 365 * 25)),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  Future<void> _selectTime() async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: const TimeOfDay(hour: 12, minute: 0),
    );
    if (picked != null) {
      setState(() {
        _selectedTime = picked;
      });
    }
  }

  Future<void> _pickImage(bool isFace) async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        if (isFace) {
          _faceImage = File(image.path);
        } else {
          _palmImage = File(image.path);
        }
      });
    }
  }

  String? _encodeImage(File? image) {
    if (image == null) return null;
    final bytes = image.readAsBytesSync();
    return base64Encode(bytes);
  }

  Future<void> _submitForm() async {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(_isKorean ? '생년월일을 선택하세요' : 'Please select birthdate')),
      );
      return;
    }

    final birthdateStr = '${_selectedDate!.year}-${_selectedDate!.month.toString().padLeft(2, '0')}-${_selectedDate!.day.toString().padLeft(2, '0')}';
    final birthtimeStr = _selectedTime != null 
        ? '${_selectedTime!.hour.toString().padLeft(2, '0')}:${_selectedTime!.minute.toString().padLeft(2, '0')}'
        : null;

    // 정보 저장 (유료 분석 시 사용)
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('last_name', _nameController.text);
    await prefs.setString('last_birthdate', birthdateStr);
    if (birthtimeStr != null) {
      await prefs.setString('last_birthtime', birthtimeStr);
    }
    await prefs.setString('language', widget.language);

    final request = AnalysisRequest(
      name: _nameController.text,
      birthdate: birthdateStr,
      birthtime: birthtimeStr,
      language: widget.language,
      faceImage: _encodeImage(_faceImage),
      palmImage: _encodeImage(_palmImage),
    );

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AnalysisLoadingScreen(request: request),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isKorean ? '정보 입력' : 'Enter Information'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(
                  labelText: _isKorean ? '이름 (필수)' : 'Name (Required)',
                  border: const OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return _isKorean ? '이름을 입력하세요' : 'Please enter your name';
                  }
                  if (value.length < 2 || value.length > 20) {
                    return _isKorean ? '이름은 2~20자여야 합니다' : 'Name must be 2-20 characters';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              InkWell(
                onTap: _selectDate,
                child: InputDecorator(
                  decoration: InputDecoration(
                    labelText: _isKorean ? '생년월일 (필수)' : 'Birthdate (Required)',
                    border: const OutlineInputBorder(),
                  ),
                  child: Text(
                    _selectedDate != null
                        ? '${_selectedDate!.year}-${_selectedDate!.month.toString().padLeft(2, '0')}-${_selectedDate!.day.toString().padLeft(2, '0')}'
                        : _isKorean ? '날짜 선택' : 'Select date',
                  ),
                ),
              ),
              const SizedBox(height: 20),
              InkWell(
                onTap: _selectTime,
                child: InputDecorator(
                  decoration: InputDecoration(
                    labelText: _isKorean ? '출생시간 (선택)' : 'Birth Time (Optional)',
                    border: const OutlineInputBorder(),
                  ),
                  child: Text(
                    _selectedTime != null
                        ? '${_selectedTime!.hour.toString().padLeft(2, '0')}:${_selectedTime!.minute.toString().padLeft(2, '0')}'
                        : _isKorean ? '시간 선택 (기본값: 12:00)' : 'Select time (Default: 12:00)',
                  ),
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: () => _pickImage(true),
                icon: const Icon(Icons.face),
                label: Text(_isKorean ? '얼굴 사진 업로드 (선택)' : 'Upload Face Photo (Optional)'),
              ),
              if (_faceImage != null)
                Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: Image.file(_faceImage!, height: 100),
                ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: () => _pickImage(false),
                icon: const Icon(Icons.palm),
                label: Text(_isKorean ? '손 사진 업로드 (선택)' : 'Upload Palm Photo (Optional)'),
              ),
              if (_palmImage != null)
                Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: Image.file(_palmImage!, height: 100),
                ),
              const SizedBox(height: 40),
              ElevatedButton(
                onPressed: _submitForm,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  backgroundColor: Colors.purple,
                  foregroundColor: Colors.white,
                ),
                child: Text(
                  _isKorean ? '무료 분석 시작' : 'Start Free Analysis',
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }
}
