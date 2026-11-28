import 'dart:async';
import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// StoreKit / In-App Purchase VIP subscription manager ($9.99/week).
///
/// Configure this product ID in App Store Connect (and Google Play Console) as
/// an auto-renewable weekly subscription priced at $9.99/week:
///   `catmeow.melody.vip.weekly`
class VipService extends ChangeNotifier {
  static final VipService instance = VipService._();
  VipService._();

  static const String weeklyProductId = 'catmeow.melody.vip.weekly';
  static const String _prefVipKey = 'pref_is_vip_user_v1';
  static const String fallbackWeeklyPrice = '\$9.99';

  final InAppPurchase _iap = InAppPurchase.instance;
  StreamSubscription<List<PurchaseDetails>>? _purchaseSub;

  bool _initialized = false;
  bool _isVip = false;
  bool _storeAvailable = false;
  bool _isLoading = false;
  ProductDetails? _weeklyProduct;
  String? _lastError;

  bool get isVip => _isVip;
  bool get storeAvailable => _storeAvailable;
  bool get isLoading => _isLoading;
  ProductDetails? get weeklyProduct => _weeklyProduct;
  String get displayPrice => _weeklyProduct?.price ?? fallbackWeeklyPrice;
  String? get lastError => _lastError;

  bool get _supportsStore => !kIsWeb && (Platform.isIOS || Platform.isAndroid);

  Future<void> init() async {
    if (_initialized) return;
    _initialized = true;

    final prefs = await SharedPreferences.getInstance();
    _isVip = prefs.getBool(_prefVipKey) ?? false;
    notifyListeners();

    if (!_supportsStore) return;

    try {
      _storeAvailable = await _iap.isAvailable();
      if (!_storeAvailable) return;

      _purchaseSub = _iap.purchaseStream.listen(
        _handlePurchaseUpdates,
        onError: (Object error) {
          _isLoading = false;
          _lastError = error.toString();
          notifyListeners();
        },
      );

      await loadProducts();
    } catch (e) {
      _lastError = e.toString();
    }
  }

  Future<void> loadProducts() async {
    if (!_supportsStore || !_storeAvailable) return;
    try {
      final response = await _iap.queryProductDetails({weeklyProductId});
      if (response.productDetails.isNotEmpty) {
        _weeklyProduct = response.productDetails.first;
        notifyListeners();
      }
    } catch (e) {
      _lastError = e.toString();
    }
  }

  /// Initiates the StoreKit / Play Billing weekly VIP subscription flow.
  Future<bool> buyWeeklyVip() async {
    _lastError = null;
    if (!_supportsStore || !_storeAvailable) {
      _lastError = 'Store is unavailable on this device.';
      notifyListeners();
      return false;
    }

    if (_weeklyProduct == null) {
      await loadProducts();
    }
    final product = _weeklyProduct;
    if (product == null) {
      _lastError = 'Subscription product ($weeklyProductId) not found in store.';
      notifyListeners();
      return false;
    }

    _isLoading = true;
    notifyListeners();

    try {
      final param = PurchaseParam(productDetails: product);
      return await _iap.buyNonConsumable(purchaseParam: param);
    } catch (e) {
      _isLoading = false;
      _lastError = e.toString();
      notifyListeners();
      return false;
    }
  }

  /// Restores previously purchased StoreKit / Play subscriptions.
  Future<void> restorePurchases() async {
    _lastError = null;
    if (!_supportsStore || !_storeAvailable) return;
    _isLoading = true;
    notifyListeners();
    try {
      await _iap.restorePurchases();
    } catch (e) {
      _lastError = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> _handlePurchaseUpdates(List<PurchaseDetails> purchases) async {
    for (final purchase in purchases) {
      if (purchase.productID != weeklyProductId) continue;

      switch (purchase.status) {
        case PurchaseStatus.pending:
          _isLoading = true;
          notifyListeners();
          break;
        case PurchaseStatus.purchased:
        case PurchaseStatus.restored:
          await _setVip(true);
          _isLoading = false;
          _lastError = null;
          notifyListeners();
          break;
        case PurchaseStatus.error:
          _isLoading = false;
          _lastError = purchase.error?.message ?? 'Purchase failed';
          notifyListeners();
          break;
        case PurchaseStatus.canceled:
          _isLoading = false;
          notifyListeners();
          break;
      }

      if (purchase.pendingCompletePurchase) {
        await _iap.completePurchase(purchase);
      }
    }
  }

  Future<void> _setVip(bool value) async {
    _isVip = value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_prefVipKey, value);
    notifyListeners();
  }

  @override
  void dispose() {
    _purchaseSub?.cancel();
    super.dispose();
  }
}
