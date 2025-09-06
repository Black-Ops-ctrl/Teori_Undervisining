import 'dart:async';
import 'dart:developer';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:vertical_mobile/Mobile%20Screen/Home/vertical.dart';

class SplashController extends GetxController {
  final InAppPurchase _inAppPurchase = InAppPurchase.instance;
  bool _isAvailable = false;
  bool _hasActiveSubscription = false;
  final List<String> _validProductIds = ['980', '981', '982', '983', '984', '985'];

  @override
  void onInit() {
    super.onInit();

    // Delay to allow MediaQuery to be available
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _setOrientationBasedOnScreen();
    });

    _checkSubscriptionStatus();
  }

  /// 📱 Set orientation based on screen width
  void _setOrientationBasedOnScreen() {
    final width = MediaQuery.of(Get.context!).size.width;

    if (width > 440) {
      SystemChrome.setPreferredOrientations([
        DeviceOrientation.landscapeLeft,
        DeviceOrientation.landscapeRight,
      ]);
    } else {
      SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitUp,
        DeviceOrientation.portraitDown,
        DeviceOrientation.landscapeLeft,
        DeviceOrientation.landscapeRight,

      ]);
    }
  }

  /// 🧾 Subscription Checking
  Future<void> _checkSubscriptionStatus() async {
    try {
      _isAvailable = await _inAppPurchase.isAvailable();
      if (_isAvailable) {
        await _inAppPurchase.restorePurchases();

        final Stream<List<PurchaseDetails>> purchaseUpdates = _inAppPurchase.purchaseStream;
        final Completer<bool> completer = Completer();

        late StreamSubscription<List<PurchaseDetails>> subscription;
        subscription = purchaseUpdates.listen((purchases) {
          for (var purchase in purchases) {
            if (_validProductIds.contains(purchase.productID) &&
                purchase.status == PurchaseStatus.purchased) {
              _hasActiveSubscription = true;
              completer.complete(true);
              subscription.cancel();
              break;
            }
          }

          if (!_hasActiveSubscription && !completer.isCompleted) {
            completer.complete(false);
            subscription.cancel();
          }
        });

        final bool isSubscribed = await completer.future.timeout(Duration(seconds: 5), onTimeout: () {
          subscription.cancel();
          return false;
        });

        _navigateUser(isSubscribed);
      } else {
        _navigateUser(false); // Store not available
      }
    } catch (e) {
      print('Error checking subscription: $e');
      _navigateUser(false); // Fallback
    }
  }

  /// 🎯 Navigate based on subscription
  void _navigateUser(bool isSubscribed) {
    log("Subscription: $isSubscribed");
    if (!isSubscribed) {
      Get.off(() => VerticalScreen());
    } else {
      _launchURL();
    }
  }

  /// 🌐 Launch external login page
  Future<void> _launchURL() async {
    final Uri url = Uri.parse('https://min.teoriundervisning.dk/login');
    if (!await launchUrl(url, mode: LaunchMode.inAppWebView)) {
      throw Exception('Could not launch $url');
    }
  }
}
