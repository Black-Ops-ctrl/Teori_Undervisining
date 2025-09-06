import 'dart:async';
import 'package:flutter/material.dart';
import 'package:graphql/client.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:vertical_mobile/Mobile%20Screen/Order_Form/Vertical_Form/bottom.dart';
import 'package:vertical_mobile/Mobile%20Screen/Order_Form/Vertical_Form/header.dart';
import 'package:vertical_mobile/Mobile%20Screen/Order_Form/Vertical_Form/middle.dart';
import '../../../API/GraphQLConfig.dart';
import 'package:url_launcher/url_launcher.dart';

class OrderScreenVertical extends StatefulWidget {
  final int productId;
  const OrderScreenVertical({super.key, required this.productId});

  @override
  State<OrderScreenVertical> createState() => _OrderScreenVerticalState();
}

class _OrderScreenVerticalState extends State<OrderScreenVertical> {
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final InAppPurchase _iap = InAppPurchase.instance;
  bool isLoading = false;
  late String _iapProductId; // Define product ID variable

  @override
  void initState() {
    super.initState();
    _iapProductId = widget.productId.toString(); // Set your product ID here
  }
  bool _isPhoneNumberValid(String phoneNumber) {
    return phoneNumber.length >= 9 && phoneNumber.startsWith('+') && int.tryParse(phoneNumber.substring(1)) != null;
  }

  void _showCustomSnackBar(String message, {bool isError = false}) {
    final snackBar = SnackBar(
      behavior: SnackBarBehavior.floating,
      margin: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
      padding: const EdgeInsets.all(16),
      backgroundColor: isError ? Colors.red.shade600 : Colors.green.shade600,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      content: Row(
        children: [
          Icon(isError ? Icons.error_outline : Icons.check_circle_outline, color: Colors.white),
          const SizedBox(width: 14),
          Expanded(child: Text(message, style: const TextStyle(color: Colors.white, fontSize: 16))),
        ],
      ),
      duration: const Duration(seconds: 3),
    );
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }

  Future<void> _launchURL() async {
    final Uri url = Uri.parse('https://min.teoriundervisning.dk/login');
    if (!await launchUrl(url, mode: LaunchMode.inAppWebView)) {
      throw Exception('Could not launch $url');
    }
  }

  Future<void> _purchaseAndSubmit() async {
    final firstName = firstNameController.text.trim();
    final lastName = lastNameController.text.trim();
    final email = emailController.text.trim();
    final phoneNumber = phoneController.text.trim();

    if ([firstName, lastName, email, phoneNumber].any((e) => e.isEmpty)) {
      _showCustomSnackBar('Alle felter er påkrævet!', isError: true);
      return;
    }
    if (!phoneNumber.startsWith('+')) {
      _showCustomSnackBar('Mobilnummer skal starte med "+"', isError: true);
      return;
    }

    if (!_isPhoneNumberValid(phoneNumber)) {
      _showCustomSnackBar('Mobilnummer skal være 8 cifre', isError: true);
      return;
    }
    if (!_isPhoneNumberValid(phoneNumber)) {
      _showCustomSnackBar('Ugyldigt mobilnummer', isError: true);
      return;
    }

    setState(() => isLoading = true);

    // Step 1: Fetch product details
    final bool available = await _iap.isAvailable();
    if (!available) {
      setState(() => isLoading = false);
      _showCustomSnackBar('App Store ikke tilgængelig', isError: true);
      return;
    }

    final ProductDetailsResponse response = await _iap.queryProductDetails({_iapProductId});
    if (response.productDetails.isEmpty) {
      setState(() => isLoading = false);
      _showCustomSnackBar('Produkt ikke fundet', isError: true);
      return;
    }

    final ProductDetails productDetails = response.productDetails.first;

    // Step 2: Listen for purchase updates
    StreamSubscription<List<PurchaseDetails>>? subscription;

    subscription = _iap.purchaseStream.listen(
          (purchases) async {
        for (final purchase in purchases) {
          if (purchase.productID == _iapProductId) {
            if (purchase.status == PurchaseStatus.purchased) {
              await _submitStudentProduct(phoneNumber);
              await _iap.completePurchase(purchase); // Finalize the purchase
              subscription?.cancel(); // Cancel the subscription after processing
            } else if (purchase.status == PurchaseStatus.error) {
              _showCustomSnackBar('Køb mislykkedes', isError: true);
              subscription?.cancel(); // Cancel subscription in case of error
            }
          }
        }
      },
      onDone: () => subscription?.cancel(),  // Ensures subscription is cancelled when done
      onError: (error) {
        _showCustomSnackBar('Fejl ved køb', isError: true);
        print("Purchase Stream Error: $error");
        subscription?.cancel(); // Cancel subscription in case of error
      },
    );

    // Step 3: Start the purchase process
    final PurchaseParam purchaseParam = PurchaseParam(productDetails: productDetails);
    await _iap.buyNonConsumable(purchaseParam: purchaseParam);
  }

  Future<void> _submitStudentProduct(String phoneNumber) async {
    final mutation = '''
      mutation {
        CreateStudentProduct(student_phone_number: "$phoneNumber", product_id: ${widget.productId})
      }
    ''';

    print('📤 Sending mutation after purchase approval:\n$mutation');
    final client = GraphQLConfig.client.value;

    final result = await client.mutate(MutationOptions(document: gql(mutation)));
    setState(() => isLoading = false);

    if (result.hasException) {
      _showCustomSnackBar('Ordre mislykkedes', isError: true);
      print('❌ GraphQL error: ${result.exception}');
    } else {
      _showCustomSnackBar('Videre til login');
      await Future.delayed(const Duration(seconds: 2));
      _launchURL();
      firstNameController.clear();
      lastNameController.clear();
      emailController.clear();
      phoneController.clear();
    }
  }

  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              HeaderSection(),
              MiddleSection(
                firstNameController: firstNameController,
                lastNameController: lastNameController,
                emailController: emailController,
                phoneController: phoneController,
              ),
              BottomSection(
                onForwardPressed: _purchaseAndSubmit,
                isLoading: isLoading,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
