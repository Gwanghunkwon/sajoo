import 'package:in_app_purchase/in_app_purchase.dart';

class PaymentService {
  final InAppPurchase _inAppPurchase = InAppPurchase.instance;
  static const String premiumProductId = 'premium_analysis'; // TODO: 실제 상품 ID로 변경

  Stream<List<PurchaseDetails>> get purchaseStream => _inAppPurchase.purchaseStream;

  Future<bool> initialize() async {
    return await _inAppPurchase.isAvailable();
  }

  Future<List<ProductDetails>> getProducts() async {
    final ProductDetailsResponse response = await _inAppPurchase.queryProductDetails(
      {premiumProductId},
    );
    return response.productDetails;
  }

  Future<void> buyPremium() async {
    final products = await getProducts();
    if (products.isEmpty) {
      throw Exception('Product not found');
    }

    final PurchaseParam purchaseParam = PurchaseParam(
      productDetails: products.first,
    );

    await _inAppPurchase.buyNonConsumable(purchaseParam: purchaseParam);
  }

  Future<void> restorePurchases() async {
    await _inAppPurchase.restorePurchases();
  }
}
