import 'dart:developer';

import 'package:cherlish/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:cherlish/l10n/app_localizations.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../main.dart';
import '../../widget/bottom_nav.dart';
import '../../widget/text_widget.dart';

class WebviewScreen extends StatefulWidget {
  String accountLink;
  String? whereComeTo;

  WebviewScreen({super.key, required this.accountLink, this.whereComeTo});

  @override
  State<WebviewScreen> createState() => WebviewScreenState();
}

class WebviewScreenState extends State<WebviewScreen> {
  WebViewController? _controller;
  int progress = 0;
  bool _isLoading = true;
  bool isDone = false;

  bool isAnotherWebView = false;

  //
  final GlobalKey webViewKey = GlobalKey();
  InAppWebViewController? webView;

  // InAppWebViewController? webViewController;
  // PullToRefreshController? pullToRefreshController;
  String url = '';

  bool isPaymentProcessing = false;

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        if ((await _controller?.canGoBack() == true)) {
          await _controller?.goBack();
          return false;
        } else {
          Navigator.pop(navigator.currentContext!, false);
          return true;
        }
      },
      child: Scaffold(
          appBar: AppBar(
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () async {
                if ((await _controller?.canGoBack() == true)) {
                  await _controller?.goBack();
                  setState(() {});
                } else {
                  Navigator.pop(navigator.currentContext!, false);
                }
              },
            ),
            backgroundColor: kRedDE,
            title: TextWidget(
              text: AppLocalizations.of(context)?.payment ?? 'Payment',
              color: Colors.white,
            ),
          ),
          body: isAnotherWebView
              ? InAppWebView(
                  initialUrlRequest: URLRequest(url: Uri.parse(widget.accountLink)),
                  onWebViewCreated: (InAppWebViewController controller) {
                    webView = controller;
                  },
                  onLoadStop: (controller, url) {
                    //  try {
                    //   if (Platform.isIOS) {
                    //     navigate();
                    //   }
                    // } catch (e) {
                    //   print("execption $e");
                    // }
                    print("on load stop is $url");
                  },
                  onLoadStart: (controller, url) {
                    print("on load stop is $url");
                  },
                )
              : Container(
                  child: _isLoading
                      ? Center(
                          child: SizedBox(
                            width: MediaQuery.of(context).size.width / 2,
                            child: LinearProgressIndicator(
                              color: kRedDE,
                              backgroundColor: kPureWhite,
                              value: double.parse('$progress') / 100,
                            ),
                          ),
                        )
                      : WebViewWidget(
                          controller: _controller!,
                        ),
                )),
    );
  }

  @override
  void dispose() {
    progress = 0;

    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    webviewSetup();
  }

  Future<void> navigate() async {
    await Future.delayed(const Duration(seconds: 4));
    SchedulerBinding.instance.addPostFrameCallback((_) {
      if (widget.whereComeTo == "Profile") {
        Navigator.pushAndRemoveUntil(navigator.currentContext!, MaterialPageRoute(builder: (context) => const BottomBarScreen()), (route) => false);
      } else {
        Navigator.pushAndRemoveUntil(navigator.currentContext!, MaterialPageRoute(builder: (context) => const BottomBarScreen()), (route) => false);
      }
    });
  }

  void webviewSetup() async {
    _controller = WebViewController();

    await _controller?.setJavaScriptMode(JavaScriptMode.unrestricted);

    await _controller?.setNavigationDelegate(
      NavigationDelegate(
        onWebResourceError: (error) {
          log(error.description);
          log(error.errorCode.toString());
          // log(error.toString());
        },
        onProgress: (val) {
          setState(() {
            progress = val;
          });
        },
        onPageStarted: (url) {},
        onPageFinished: (val) {
          setState(() {
            _isLoading = false;
            isPaymentProcessing = false;
          });
          final uri = Uri.parse(val);
          log("fsfds${uri.path}");
          if (uri.path == "/dating-admin/return-new") {
            isDone = true;
            navigate();
            // if (Platform.isAndroid) {
            //   try {
            //   } catch (e) {
            //     print("exceptino is $e");
            //   }
            // }
          }
        },
        onUrlChange: (val) async {
          final uri = Uri.parse(val.url ?? "");
          log(val.url ?? "");
          if (uri.path == "/dating-admin/return-new") {
            setState(() {
              isPaymentProcessing = true;
            });
            // try {
            //   if (Platform.isIOS) {
            //     navigate();
            //   }
            // } catch (e) {
            //   print("execption $e");
            // }
            //9166585813
            /* showGeneralDialog(
              context: context,
              barrierColor: kPureWhite,
              barrierDismissible: false,
              barrierLabel: 'Dialog',
              transitionDuration: const Duration(milliseconds: 400),
              pageBuilder: (context, __, ___) {
                return AlertDialog(
                  contentPadding: EdgeInsets.zero,
                  insetPadding: EdgeInsets.zero,
                  elevation: 0,
                  title: Column(
                    children: <Widget>[
                      Lottie.asset(kThankYouLottie),
                      heightGap(10.0),
                      Text(
                        textAlign: TextAlign.center,
                        AppLocalizations.of(context)
                                ?.please_wait_for_payment_in_processing ??
                            'Please wait payment in processing.',
                        style: kRegularTextStyle.copyWith(
                            color: kBlack, fontSize: 22),
                      ),
                    ],
                  ),
                );
              },
            ).then((value) {
              context.read<RegisterProvider>().clearData();
            });*/
          }
        },
      ),
    );
    await _controller?.loadRequest(Uri.parse(widget.accountLink));
  }
}
