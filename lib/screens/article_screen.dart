import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../controllers/article_controller.dart';

class ArticleScreen extends StatelessWidget {
  const ArticleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Inject the controller with GetX
    final ArticleController controller = Get.put(ArticleController());

    return Scaffold(
      appBar: AppBar(title: Text('Article')),
      body: WebViewWidget(
        controller: controller.webViewController,
      ), // Use controller from GetX
    );
  }
}
