import 'package:cherlish/utils/app_colors.dart';
import 'package:cherlish/widget/notification_icon_widget.dart';
import 'package:flutter/material.dart';
import 'package:cherlish/l10n/app_localizations.dart';

import '../../utils/app_images.dart';
import '../../utils/text_style.dart';
import 'Followers.dart';
import 'FollowingScreen.dart';

class MatchView extends StatefulWidget {
  const MatchView({super.key});

  @override
  State<MatchView> createState() => _MatchViewState();
}

class _MatchViewState extends State<MatchView> {
  TabController? tabController;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: kRedDE,
          automaticallyImplyLeading: false,
          centerTitle: false,
          title: Image.asset(kAppWhiteLogo, scale: 10),
          actions: const [
            Padding(
              padding: EdgeInsets.only(right: 15),
              child: NotificationIconWidget(),
            )
          ],
        ),
        backgroundColor: kBackground,
        body: Padding(
          padding: const EdgeInsets.only(right: 10.0, left: 10.0, top: 20.0),
          child: Column(
            children: [
              Container(
                height: 48,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: kGrayEE,
                ),
                child: TabBar(
                  controller: tabController,
                  padding: const EdgeInsets.all(4),
                  indicatorColor: Colors.transparent,
                  labelColor: kPureWhite,
                  physics: const NeverScrollableScrollPhysics(),
                  unselectedLabelColor: kGray68,
                  onTap: (value) {
                    // subscriptionProvider.filterPlan(index: value);
                  },
                  labelStyle: kRegularTextStyle.copyWith(
                    fontSize: 18,
                  ),
                  unselectedLabelStyle: kRegularTextStyle.copyWith(
                    fontSize: 18,
                  ),
                  indicator: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: kRedDE,
                  ),
                  tabs: [
                    Tab(
                      text: AppLocalizations.of(context)?.following ??
                          "Liked you",
                    ),
                    Tab(
                      text:
                          AppLocalizations.of(context)?.followers ?? "Matched",
                    ),
                  ],
                ),
              ),
              const Expanded(
                child: TabBarView(
                  physics: NeverScrollableScrollPhysics(),
                  children: [
                    LikedYouScreen(),
                    MatchedScreen(),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
  }
}
