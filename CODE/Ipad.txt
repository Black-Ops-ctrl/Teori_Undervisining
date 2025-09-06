import 'package:flutter/material.dart';
import 'package:ipad/API/GraphQLConfig.dart';
import 'package:ipad/Screens/Order_Form/bottom.dart';
import 'package:ipad/Screens/Order_Form/header.dart';
import 'package:ipad/Screens/Order_Form/middle.dart';
import 'package:graphql/client.dart';
import 'package:url_launcher/url_launcher.dart';


class OrderScreen extends StatefulWidget {
  final int productId;

  const OrderScreen({super.key, required this.productId});
  @override
  State<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen> {
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  bool isLoading = false;

  bool _isPhoneNumberValid(String phoneNumber) {
    if (phoneNumber.length < 9 || phoneNumber[0] != '+') {
      return false;
    }

    final phoneWithoutPlus = phoneNumber.substring(1);
    return int.tryParse(phoneWithoutPlus) != null;
  }

  void _showCustomSnackBar(String message, {bool isError = false}) {
    final snackBar = SnackBar(
      behavior: SnackBarBehavior.floating,
      margin: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
      padding: const EdgeInsets.all(16),
      backgroundColor: isError ? Colors.red.shade600 : Colors.green.shade600,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
      ),
      content: Row(
        children: [
          Icon(
            isError ? Icons.error_outline : Icons.check_circle_outline,
            color: Colors.white,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              message,
              style: const TextStyle(color: Colors.white, fontSize: 16),
            ),
          ),
        ],
      ),
      duration: const Duration(seconds: 3),
    );

    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }

  Future<void> _launchURL() async {
    final Uri url = Uri.parse('https://min.teoriundervisning.dk/login');
    if (!await launchUrl(
      url,
      mode: LaunchMode.inAppWebView,
    )) {
      throw Exception('Could not launch $url');
    }
  }

  void _submitStudentProduct() async {
    final firstName = firstNameController.text.trim();
    final lastName = lastNameController.text.trim();
    final email = emailController.text.trim();
    final phoneNumber = phoneController.text.trim();

    if (firstName.isEmpty || lastName.isEmpty || email.isEmpty || phoneNumber.isEmpty) {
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

    setState(() {
      isLoading = true;
    });

    final mutation = '''
    mutation {
      CreateStudentProduct(student_phone_number: "$phoneNumber", product_id: ${widget.productId})
    }
  ''';

    print('📤 Sending mutation:\n$mutation');

    final client = GraphQLConfig.client.value;
    final result = await client.mutate(
      MutationOptions(document: gql(mutation)),
    );

    setState(() {
      isLoading = false;
    });

    if (result.hasException) {
      print('❌ GraphQL Exception:');
      if (result.exception!.graphqlErrors.isNotEmpty) {
        for (var error in result.exception!.graphqlErrors) {
          print('➡️ Message: ${error.message}');
          print('➡️ Path: ${error.path}');
          print('➡️ Location: ${error.locations}');
          print('➡️ Extensions: ${error.extensions}');
        }
      } else if (result.exception!.linkException != null) {
        print('📡 Link Exception: ${result.exception!.linkException}');
      }

      _showCustomSnackBar('Ordre mislykkedes', isError: true);
    } else if (result.data != null) {
      print('✅ API responded with data: ${result.data}');
      _showCustomSnackBar('Videre til login');

      await Future.delayed(const Duration(seconds: 3));
      _launchURL();

      firstNameController.clear();
      lastNameController.clear();
      emailController.clear();
      phoneController.clear();
    } else {
      print('⚠️ API returned null response');
      _showCustomSnackBar('Ingen data fra server', isError: true);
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
    return WillPopScope(
      onWillPop: () async {
        Navigator.pop(context);
        return false;
      },
      child: Scaffold(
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
                  onForwardPressed: _submitStudentProduct,
                  isLoading: isLoading,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
