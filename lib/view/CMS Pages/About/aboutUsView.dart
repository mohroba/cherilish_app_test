
import 'package:cherlish/Provider/csmProvider.dart';
import 'package:cherlish/widget/helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:provider/provider.dart';

import '../../../utils/app_colors.dart';
import '../../../utils/text_style.dart';

import 'package:cherlish/l10n/app_localizations.dart';

class AboutUsView extends StatefulWidget {
  const AboutUsView({super.key});

  @override
  State<AboutUsView> createState() => _AboutUsViewState();
}

class _AboutUsViewState extends State<AboutUsView> {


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
                onTap: () {
                  Navigator.pop(context);
                },
                child: const Icon(Icons.arrow_back)),
            widthGap(15.0),
            Text(
              AppLocalizations.of(context)?.about_us ?? "About Us",
              style: kRegularTextStyle.copyWith(fontSize: 15),
            ),
          ],
        ),
      ),
      body: Consumer<CSMProvider>(
        builder: (context,aboutUsValue,child) {
          return RefreshIndicator(
            color: kRedE9,
            backgroundColor: kBackground,
            onRefresh: () async {
              await aboutUsValue.aboutUsAPi();
            },
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [heightGap(4.0), Html(data: aboutUsValue.termsConditionsModel?.data?.description ?? "")],
                ),
              ),
            ),
          );
        }
      ),
    );
  }
}
