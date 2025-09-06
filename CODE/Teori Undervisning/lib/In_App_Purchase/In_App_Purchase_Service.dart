import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:in_app_purchase/in_app_purchase.dart';

import '../Mobile Screen/Order_Form/Vertical_Form/Order_form_Vertical.dart';

class InAppPurchaseService {
  final InAppPurchase _iap = InAppPurchase.instance;

  final Map<int, String> _productIdMap = {
    980: '980',
    981: '981',
    982: '982',
    983: '983',
    984: '984',
    985: '985',
  };

  /// ✅ Fetch all product details at startup or for debugging
  Future<void> fetchAllProducts() async {
    final isAvailable = await _iap.isAvailable();
    print("🛒 Store Available: $isAvailable");

    if (!isAvailable) {
      print("❌ Store not available.");
      return;
    }

    final Set<String> productIds = _productIdMap.values.toSet();

    final ProductDetailsResponse response =
    await _iap.queryProductDetails(productIds);

    if (response.notFoundIDs.isNotEmpty) {
      print("❌ Not found product IDs: ${response.notFoundIDs}");
    }

    if (response.productDetails.isEmpty) {
      print("⚠️ No product details returned.");
    } else {
      print("✅ Found products:");
      for (var product in response.productDetails) {
        print("➡️ ID: ${product.id}, Title: ${product.title}, Price: ${product.price}");
      }
    }
  }

  /// 🛒 Handle purchase flow for a single product
  Future<void> handlePurchase(BuildContext context, int productId) async {
    final String? iapProductId = _productIdMap[productId];
    if (iapProductId == null) {
      _showError("Ukendt produkt-id.");
      return;
    }

    final available = await _iap.isAvailable();
    print("IAP Available: $available");
    if (!available) {
      _showError("App Store ikke tilgængelig.");
      return;
    }

    final ProductDetailsResponse response =
    await _iap.queryProductDetails({iapProductId});

    print("✅ Product fetch attempted for ID: $iapProductId");

    if (response.notFoundIDs.isNotEmpty) {
      print("❌ Not found product IDs: ${response.notFoundIDs}");
    }

    if (response.productDetails.isEmpty) {
      _showError("Produkt ikke fundet.");
      return;
    }

    final ProductDetails productDetails = response.productDetails.first;
    print("✅ Found product: ${productDetails.id}, title: ${productDetails.title}, price: ${productDetails.price}");

    StreamSubscription<List<PurchaseDetails>>? subscription;

    subscription = _iap.purchaseStream.listen((purchases) async {
      print("Purchase Stream: $purchases");
      for (final purchase in purchases) {
        if (purchase.productID == iapProductId) {
          print("Purchase Status: ${purchase.status}");
          if (purchase.status == PurchaseStatus.purchased) {
            await _iap.completePurchase(purchase);
            subscription?.cancel();

            // ✅ Navigate to Order Form page
            Get.to(() => OrderScreenVertical(productId: productId));
          } else if (purchase.status == PurchaseStatus.error) {
            _showError("Køb mislykkedes.");
            subscription?.cancel();
          }
        }
      }
    }, onError: (error) {
      print("Purchase Stream Error: $error");
      _showError("Fejl ved køb: $error");
      subscription?.cancel();
    });

    final PurchaseParam purchaseParam = PurchaseParam(
      productDetails: productDetails,
    );
    await _iap.buyNonConsumable(purchaseParam: purchaseParam);
  }

  void _showError(String message) {
    Get.snackbar(
      "Fejl",
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.red.shade600,
      colorText: Colors.white,
      margin: const EdgeInsets.symmetric(horizontal: 14),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
      borderRadius: 32,
      icon: const Icon(Icons.error_outline, color: Colors.white),
      duration: const Duration(seconds: 3),
      snackStyle: SnackStyle.FLOATING,
    );
  }


  restorePurchases(){
    _iap.restorePurchases();
  }

}
