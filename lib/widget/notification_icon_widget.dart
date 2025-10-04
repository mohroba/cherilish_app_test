import 'package:badges/badges.dart' as badges;
import 'package:cherlish/Provider/csmProvider.dart';
import 'package:cherlish/main.dart';
import 'package:cherlish/utils/app_colors.dart';
import 'package:cherlish/utils/app_images.dart';
import 'package:cherlish/utils/text_style.dart';
import 'package:cherlish/view/Auth/signup_view.dart';
import 'package:cherlish/view/Notification/notification_view.dart';
import 'package:cherlish/widget/logoutPopUp.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../Netowork Service/local_service/local_config.dart';

class NotificationIconWidget extends StatelessWidget {
  final String? guestUser;
  final Function()? onBackCallBack;
  const NotificationIconWidget(
      {super.key, this.guestUser, this.onBackCallBack});

  @override
  Widget build(BuildContext context) {
    print(
        " context.watch<CSMProvider>().notificationCountModel?.data?.count is ${context.watch<CSMProvider>().notificationCountModel?.data?.count}");
    return Padding(
      padding: EdgeInsets.only(
        top: context.watch<CSMProvider>().notificationCountModel?.data?.count !=
                0
            ? 15.0
            : 0,
        right: 10,
      ),
      child: InkWell(
        onTap: () async {
          bool isUserLoggedIn = sp!.getBool(LocalConfig.isLogin) == true;

          if (isUserLoggedIn) {
            await Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const NotificationView()),
            ).then((value) {
              onBackCallBack!();
            });
          } else {
            showDialog(
              context: context,
              builder: (BuildContext context) {
                return LogoutDialog(
                  titleWidget: Image.asset(kLogout, width: 100, height: 100),
                  message: "Please create an account to access this feature!",
                  messageStyle:
                      kRegularTextStyle.copyWith(color: kBlack12, fontSize: 16),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const SignUpView()),
                    );
                  },
                );
              },
            );
          }
        },
        child:
            context.read<CSMProvider>().notificationCountModel?.data?.count !=
                        null &&
                    context
                            .read<CSMProvider>()
                            .notificationCountModel!
                            .data!
                            .count! >
                        0
                ? badges.Badge(
                    badgeStyle: const badges.BadgeStyle(
                        padding: EdgeInsets.all(3), badgeColor: kPureWhite),
                    badgeContent: Text(
                      context
                                  .watch<CSMProvider>()
                                  .notificationCountModel!
                                  .data!
                                  .count! >
                              99
                          ? '99+'
                          : context
                              .watch<CSMProvider>()
                              .notificationCountModel!
                              .data!
                              .count
                              .toString(),
                      style: const TextStyle(color: kBlack, fontSize: 10),
                    ),
                    child: Image.asset(
                      kNotification,
                      height: 25,
                      width: 25,
                    ))
                : Align(
                    alignment: Alignment.center,
                    child: Image.asset(
                      kNotification,
                      height: 25,
                      width: 25,
                    )),
      ),
    );
  }
}
