import 'package:flutter/material.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/analysis_request.dart';
import '../services/api_service.dart';
import '../services/payment_service.dart';
import 'premium_result.dart';
import 'analysis_loading.dart';

class UpgradePromptScreen extends StatefulWidget {
  final String language;
  final AnalysisRequest? originalRequest; // 원본 요청 저장

  const UpgradePromptScreen({super.key, required this.language, this.originalRequest});

  @override
  State<UpgradePromptScreen> createState() => _UpgradePromptScreenState();
}

class _UpgradePromptScreenState extends State<UpgradePromptScreen> {
  final PaymentService _paymentService = PaymentService();
  final ApiService _apiService = ApiService();
  bool _isAvailable = false;
  List<ProductDetails> _products = [];
  bool _isLoading = false;
  String? _errorMessage;

  bool get _isKorean => widget.language == 'ko';

  @override
  void initState() {
    super.initState();
    _initializePurchase();
    _setupPurchaseListener();
  }

  Future<void> _initializePurchase() async {
    final bool available = await _paymentService.initialize();
    if (!available) {
      setState(() {
        _isAvailable = false;
        _errorMessage = _isKorean ? '결제 시스템을 사용할 수 없습니다.' : 'Payment system is not available.';
      });
      return;
    }

    try {
      final products = await _paymentService.getProducts();
      setState(() {
        _isAvailable = available;
        _products = products;
      });
    } catch (e) {
      setState(() {
        _errorMessage = _isKorean ? '상품 정보를 불러올 수 없습니다.' : 'Failed to load products.';
      });
    }
  }

  void _setupPurchaseListener() {
    _paymentService.purchaseStream.listen((purchases) {
      for (var purchase in purchases) {
        if (purchase.status == PurchaseStatus.purchased) {
          _handlePurchaseSuccess(purchase);
        } else if (purchase.status == PurchaseStatus.error) {
          _handlePurchaseError(purchase.error!);
        }
        if (purchase.pendingCompletePurchase) {
          InAppPurchase.instance.completePurchase(purchase);
        }
      }
    });
  }

  Future<void> _handlePurchaseSuccess(PurchaseDetails purchase) async {
    if (widget.originalRequest == null) {
      // 원본 요청이 없으면 저장된 정보 불러오기
      final prefs = await SharedPreferences.getInstance();
      final name = prefs.getString('last_name');
      final birthdate = prefs.getString('last_birthdate');
      final birthtime = prefs.getString('last_birthtime');
      final language = prefs.getString('language') ?? widget.language;
      
      if (name == null || birthdate == null) {
        _showError(_isKorean ? '정보를 찾을 수 없습니다.' : 'Information not found.');
        return;
      }

      final request = AnalysisRequest(
        name: name,
        birthdate: birthdate,
        birthtime: birthtime,
        language: language,
      );

      _runPremiumAnalysis(request, purchase.purchaseID ?? '');
    } else {
      _runPremiumAnalysis(widget.originalRequest!, purchase.purchaseID ?? '');
    }
  }

  Future<void> _runPremiumAnalysis(AnalysisRequest request, String paymentId) async {
    setState(() {
      _isLoading = true;
    });

    try {
      // 결제 검증
      final verified = await _apiService.verifyPayment(
        paymentId,
        Theme.of(context).platform == TargetPlatform.iOS ? 'ios' : 'android',
      );

      if (!verified) {
        throw Exception(_isKorean ? '결제 검증 실패' : 'Payment verification failed');
      }

      // 유료 분석 실행
      final result = await _apiService.analyzePremium(request, paymentId);

      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => PremiumResultScreen(
              result: result,
              language: widget.language,
            ),
          ),
        );
      }
    } catch (e) {
      _showError(e.toString());
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  void _handlePurchaseError(IAPError error) {
    _showError(error.message);
  }

  void _showError(String message) {
    setState(() {
      _errorMessage = message;
      _isLoading = false;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  Future<void> _purchaseProduct() async {
    if (_products.isEmpty) {
      _showError(_isKorean ? '상품을 사용할 수 없습니다.' : 'Product not available.');
      return;
    }

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      await _paymentService.buyPremium();
    } catch (e) {
      _showError(e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isKorean ? '상세 분석 구매' : 'Purchase Detailed Analysis'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              color: Colors.purple.shade50,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    const Icon(Icons.stars, size: 64, color: Colors.purple),
                    const SizedBox(height: 20),
                    Text(
                      _isKorean ? '상세 분석의 특징' : 'Features of Detailed Analysis',
                      style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 20),
                    _buildFeature(_isKorean ? '사주 상세 분석' : 'Detailed Saju Analysis'),
                    _buildFeature(_isKorean ? '점성술 심층 분석' : 'In-depth Astrology Analysis'),
                    _buildFeature(_isKorean ? '관상 상세 분석' : 'Detailed Face Reading'),
                    _buildFeature(_isKorean ? '손금 상세 분석' : 'Detailed Palmistry'),
                    _buildFeature(_isKorean ? '신점 스타일 메시지' : 'Divine Message'),
                    _buildFeature(_isKorean ? '교집합 분석' : 'Intersection Analysis'),
                    _buildFeature(_isKorean ? '연령대별 분석 (10대~현재나이+50년)' : 'Age-based Analysis (10s~current age+50)'),
                    _buildFeature(_isKorean ? '인생 전략 제안' : 'Life Strategy Suggestions'),
                    _buildFeature(_isKorean ? 'PDF 저장 기능' : 'PDF Download'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 30),
            Text(
              _isKorean ? '가격: 9,900원 (1회 결제)' : 'Price: ₩9,900 (One-time payment)',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            if (_errorMessage != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 20),
                child: Text(
                  _errorMessage!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.red),
                ),
              ),
            if (_isLoading)
              const Center(child: CircularProgressIndicator())
            else if (_products.isNotEmpty)
              ElevatedButton(
                onPressed: _purchaseProduct,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  backgroundColor: Colors.purple,
                  foregroundColor: Colors.white,
                ),
                child: Text(
                  _isKorean ? '구매하기' : 'Purchase',
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              )
            else
              Text(
                _isKorean ? '결제 시스템을 준비 중입니다.' : 'Payment system is being prepared.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey.shade600),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeature(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          const Icon(Icons.check_circle, color: Colors.green),
          const SizedBox(width: 10),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }
}
