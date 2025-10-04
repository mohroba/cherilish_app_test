// import 'package:cherlish/Provider/csmProvider.dart';
// import 'package:cherlish/widget/helper.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_html/flutter_html.dart';
// import 'package:cherlish/l10n/app_localizations.dart';
// import 'package:provider/provider.dart';
// import '../../../utils/app_colors.dart';
// import '../../../utils/text_style.dart';
//
// class PrivacyPolicyView extends StatefulWidget {
//   const PrivacyPolicyView({super.key});
//
//   @override
//   State<PrivacyPolicyView> createState() => _PrivacyPolicyViewState();
// }
//
// class _PrivacyPolicyViewState extends State<PrivacyPolicyView> {
//
//
//   @override
//   Widget build(BuildContext context) {
//     return Consumer<CSMProvider>(
//       builder: (context,privacyPolicyValue,child) {
//         return Scaffold(
//           backgroundColor: kBackground,
//           appBar: AppBar(
//             backgroundColor: kRedDE,
//             automaticallyImplyLeading: false,
//             title: Row(
//               children: [
//                 GestureDetector(
//                     onTap: () {
//                       Navigator.pop(context);
//                     },
//                     child: const Icon(Icons.arrow_back)),
//                 widthGap(15.0),
//                 Text(
//                   AppLocalizations.of(context)?.privacy_policy??"Privacy Policy",
//                   style: kRegularTextStyle.copyWith(fontSize: 15),
//                 ),
//               ],
//             ),
//           ),
//           body: RefreshIndicator(
//             color: kRedE9,
//             backgroundColor: kBackground,
//             onRefresh: () async {
//               await privacyPolicyValue.privacyPolicyAPi();
//             },
//             child: SingleChildScrollView(
//               child: Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12.0),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     heightGap(4.0),
//                     Html(data: privacyPolicyValue.termsConditionsModel?.data?.description ?? "")
//                      ],
//                 ),
//               ),
//             ),
//           ),
//         );
//       }
//     );
//   }
// }
import 'dart:convert';
import 'package:cherlish/Provider/csmProvider.dart';
import 'package:cherlish/widget/helper.dart';
import 'package:flutter/material.dart';
import 'package:cherlish/l10n/app_localizations.dart';
import 'package:provider/provider.dart';

import '../../../utils/app_colors.dart';
import '../../../utils/text_style.dart';
import 'package:webview_flutter/webview_flutter.dart';

class PrivacyPolicyView extends StatefulWidget {
  const PrivacyPolicyView({super.key});

  @override
  State<PrivacyPolicyView> createState() => _PrivacyPolicyViewState();
}

class _PrivacyPolicyViewState extends State<PrivacyPolicyView> {
  late final WebViewController _controller;

  @override
  void initState() {
    super.initState();
    final provider = Provider.of<CSMProvider>(context, listen: false);
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..loadRequest(Uri.dataFromString(
        provider.termsConditionsModel?.data?.description ?? "<p>No privacy policy available</p>",
        mimeType: 'text/html',
        encoding: Encoding.getByName('utf-8'),
      ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackground,
      appBar: AppBar(
        backgroundColor: kRedDE,
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            GestureDetector(
              onTap: () => Navigator.pop(context),
              child: const Icon(Icons.arrow_back),
            ),
            widthGap(15.0),
            Text(
              AppLocalizations.of(context)?.privacy_policy ?? "Privacy Policy",
              style: kRegularTextStyle.copyWith(fontSize: 15),
            ),
          ],
        ),
      ),
      body: WebViewWidget(controller: _controller),
    );
  }
}
