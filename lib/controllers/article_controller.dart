import 'package:get/get.dart';
import 'package:webview_flutter/webview_flutter.dart';

class ArticleController extends GetxController {
  late final WebViewController webViewController;

  @override
  void onInit() {
    super.onInit();
    final String url = Get.arguments as String; // Get URL from navigation
    webViewController = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..loadRequest(Uri.parse(url));
  }
}
