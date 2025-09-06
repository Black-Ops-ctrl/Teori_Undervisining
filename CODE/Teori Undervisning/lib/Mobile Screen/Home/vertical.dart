import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'Bottom_Section/Bottom.dart';
import 'Header_Section/Header.dart';
import 'Middle_Section/Middle.dart';

class VerticalScreen extends StatelessWidget {
  const VerticalScreen({super.key});

  Future<void> _launchURL() async {
    final Uri url = Uri.parse('https://min.teoriundervisning.dk/login');
    if (!await launchUrl(
      url,
      mode: LaunchMode.inAppWebView,
    )) {
      throw Exception('Could not launch $url');
    }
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
              MiddleSection(),
              BottomSection(
                onForwardPressed: _launchURL,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
