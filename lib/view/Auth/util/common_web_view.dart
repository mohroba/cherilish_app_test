import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class CommonWebView extends StatefulWidget {
  final String url;
  final Function(String) onGetToken;
  const CommonWebView({super.key, required this.url, required this.onGetToken});

  @override
  State<CommonWebView> createState() => _CommonWebViewState();
}

class _CommonWebViewState extends State<CommonWebView> {
  late final WebViewController _controller;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: WebViewWidget(controller: _controller),
    );
  }

  String getAuthorizationCode({
    required String url,
    required String redirectUrl,
  }) {
    String authorizationCode =
        url.replaceAll('$redirectUrl?code=', '').replaceAll('#_', '');
    debugPrint('authorization code: $authorizationCode');
    return authorizationCode;
  }

  String getUrl({
    required String appid,
    required String redirectUrl,
    String responseType = 'code',
  }) {
    return 'https://api.instagram.com/oauth/authorize?client_id=$appid&redirect_uri=$redirectUrl&scope=user_profile,user_media&response_type=$responseType';
  }

  @override
  void initState() {
    _controller = WebViewController();
    _controller
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0x00000000))
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            print('WebView is loading (progress : $progress%)');
          },
          onPageStarted: (String url) {
            print('Page started loading: $url');
          },
          onPageFinished: (String url) {
            print('Page finished loading: $url');
          },
          onWebResourceError: (WebResourceError error) {},
          onUrlChange: (UrlChange change) {
            String url = change.url ?? "";
            if (url.contains(widget.url)) {
              String accessToken =
                  getAuthorizationCode(url: url, redirectUrl: widget.url);
              widget.onGetToken(accessToken);
            }
          },
        ),
      )
      ..loadRequest(Uri.parse(
          getUrl(appid: "1019728786494620", redirectUrl: widget.url)));
    super.initState();
  }
}
