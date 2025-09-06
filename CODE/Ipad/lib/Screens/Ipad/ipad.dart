import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:ipad/Screens/Ipad/Bottom_Section/Bottom.dart';
import 'Header_Section/Header.dart';
import 'Middle_Section/Middle.dart';

class IpadScreen extends StatelessWidget {
  const IpadScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            HeaderSection(),
            MiddleSection(),
            BottomSection(
                onBackPressed: () async {
                  final Uri url = Uri.parse('https://min.teoriundervisning.dk/quiz/free');
                  if (!await launchUrl(
                    url,
                    mode: LaunchMode.inAppWebView,
                  )) {
                    throw Exception('Could not launch $url');
                  }
                },
                onForwardPressed: () async {
                  final Uri url = Uri.parse('https://min.teoriundervisning.dk/login');
                  if (!await launchUrl(
                  url,
                  mode: LaunchMode.inAppWebView,
                  )) {
                  throw Exception('Could not launch $url');
                  }
              },
            ),
          ],
        ),
      ),
    );
  }
}
