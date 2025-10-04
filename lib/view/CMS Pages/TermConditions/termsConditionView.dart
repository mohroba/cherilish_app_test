
import 'package:cherlish/Provider/csmProvider.dart';
import 'package:cherlish/widget/helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:provider/provider.dart';

import '../../../utils/app_colors.dart';
import '../../../utils/text_style.dart';
import 'package:cherlish/l10n/app_localizations.dart';

class TermsConditionsView extends StatefulWidget {
  const TermsConditionsView({super.key});

  @override
  State<TermsConditionsView> createState() => _TermsConditionsViewState();
}

class _TermsConditionsViewState extends State<TermsConditionsView> {
/*  @override
  void initState() {
    Future.delayed(const Duration(seconds: 0), () async {
      await termsConditionsAPi();
      setState(() {});
    });
    super.initState();
  }

  TermsConditionsModel? termsConditionsModel;

  //  Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤  About Us Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  Future<void> termsConditionsAPi() async {
    Map<String, dynamic> jsonData = {};
    showLoader(context);
    await apiProvider.callTermsConditionsApi(jsonData).then((response) {
      Navigator.pop(context);
      if (response.success == true) {
        termsConditionsModel = response;

        setState(() {});
        // 
      } else {
        
        log('Something Went Wrong...');
      }
    });
  }*/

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
                onTap: (){
                  Navigator.pop(context);
                },
                child: const Icon(Icons.arrow_back)),
            widthGap(15.0),
            Text(
              AppLocalizations.of(context)?.terms_conditions??"Terms & Conditions",
              style: kRegularTextStyle.copyWith(fontSize: 15),
            ),
          ],
        ),
      ),
      body: Consumer<CSMProvider>(
        builder: (context,termsConditionsValue,child) {
          return RefreshIndicator(
            color: kRedE9,
            backgroundColor: kBackground,
            onRefresh: () async {
              await termsConditionsValue.termsConditionsAPi();
            },
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    heightGap(4.0),
                    Html(data: termsConditionsValue.termsConditionsModel?.data?.description ?? "")
                    //   Text(
                    //       '''My Auto Store recently received the 2023 Certified Automotive Recycler (CAR) and Recall certification from the Automotive Recyclers Association (ARA), who is the voice of the professional automotive recycling industry. The certification allows more than airbag sales, it also provides a guideline of compliance and excellence for businesses to follow a strict set of US standards through the CAR program.\n\nMy Auto Store is the latest business certified to sell recycled air bags and we are among a small group of businesses certified to sell airbags in the United States this year. As an authorized recycled OEM non-deployed vehicle airbag reseller, customers can legally purchase airbags on our website. Our airbags are a good alternative to ordering a new replacement for a fraction of the price.''')
                  ],
                ),
              ),
            ),
          );
        }
      ),
    );
  }
}
