import 'dart:developer';

import 'package:badges/badges.dart' as badges;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:cherlish/utils/size_gap.dart';
import 'package:cherlish/view/Chat/sender_chat.dart';
import 'package:cherlish/widget/NodataFound.dart';
import 'package:cherlish/widget/notification_icon_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';

import '../../Netowork Service/apis.dart';
import '../../Socket_io/socket_service.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_images.dart';
import '../../utils/text_style.dart';
import '../../widget/helper.dart';

class ChatView extends StatefulWidget {
  const ChatView({super.key});

  @override
  State<ChatView> createState() => _ChatViewState();
}

class _ChatViewState extends State<ChatView> {
  @override
  Widget build(BuildContext context) {
    return Consumer<SocketService>(builder: (context, value, child) {
      print("loader value is chat ${value.isLoading}");
      return Scaffold(
        backgroundColor: kBackground,
        appBar: AppBar(
          backgroundColor: kRedDE,
          automaticallyImplyLeading: false,
          title: Image.asset(kAppWhiteLogo, scale: 10),
          actions: const [
            Padding(
              padding: EdgeInsets.only(right: 15),
              child: NotificationIconWidget(),
            ),
          ],
        ),
        body: RefreshIndicator(
          color: kRedE9,
          backgroundColor: kBackground,
          onRefresh: () async {
            await context.read<SocketService>().chatList();
          },
          child: value.isLoading
              ? Center(
                  child: SizedBox(
                    child: Lottie.asset(kNoData),
                  ),
                )
              : value.chatListModel.isNotEmpty
                  ? ListView.builder(
                      scrollDirection: Axis.vertical,
                      shrinkWrap: true,
                      itemCount: value.chatListModel.length ?? 0,
                      itemBuilder: (context, index) {
                        var data = value.chatListModel[index];
                        log("chatData User Id --> ${data.chatData?.message ?? ""}");
                        return Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 2),
                          margin: const EdgeInsets.symmetric(vertical: 3),
                          decoration: const BoxDecoration(
                            color: kRedEBD,
                          ),
                          child: InkWell(
                            onTap: () async {
                              print("id - >>>  ${data.user?.id}");
                              print("chat Id ${data.id}");
                              /*    sp?.getBool(LocalConfig.isPremium) == true
                              ?*/
                              await Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => MyChatUI(
                                    id: data.user?.id ?? "",
                                    chatId: data.id,
                                    isLike: data.likeDoc?.isMatch,
                                    name:
                                        "${data.user?.firstName} ${data.user?.lastName}",
                                    profilePic: ApiConfig.imageUrl +
                                        (data.user?.profilePic ?? ""),
                                  ),
                                ),
                              ).then((value) async {
                                await context.read<SocketService>().chatList();
                              });
                              /* : showDialog(
                                  context: navigator.currentContext!,
                                  builder: (BuildContext context) {
                                    return UpgradeDialog(
                                      titleWidget: Image.asset(kLogout,
                                          width: 100, height: 100),
                                      message:
                                          "Your free plan is expire please update plan",
                                      messageStyle:
                                          kRegularTextStyle.copyWith(
                                              color: kBlack12,
                                              fontSize: 16),
                                      onTap: () {
                                        Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                                builder: (context) =>
                                                    SubscriptionView(
                                                      comeTo: "Profile",
                                                    )));
                                      },
                                    );
                                  });*/

                              log("Chat User Id --> ${data.user?.id ?? ""}");
                              log("chatData User Id --> ${data.chatData?.message ?? ""}");
                            },
                            child: Padding(
                              padding: const EdgeInsets.only(top: 10.0),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  CachedNetworkImage(
                                    fit: BoxFit.fill,
                                    imageUrl:
                                        "${ApiConfig.imageUrl}${data.user?.profilePic ?? ""}",
                                    imageBuilder: (context, image) =>
                                        CircleAvatar(
                                      backgroundColor: kTransparent,
                                      backgroundImage: NetworkImage(
                                        "${ApiConfig.imageUrl}${data.user?.profilePic ?? ""}",
                                      ),
                                      radius: 25,
                                    ),
                                    placeholder: (context, url) =>
                                        const CircularProgressIndicator(
                                      color: kRedDE,
                                    ),
                                    errorWidget: (context, url, error) =>
                                        Container(
                                      height: 50,
                                      width: 50,
                                      clipBehavior: Clip.antiAliasWithSaveLayer,
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          border: Border.all(color: kGrayA7),
                                          image: const DecorationImage(
                                              image: AssetImage(kNoProfile))),
                                    ),
                                  ),
                                  kWidthGap(10.0),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              "${data.user?.firstName ?? ""} ${data.user?.lastName ?? ""}",
                                              style: kMediumTextStyle.copyWith(
                                                  color: kBlack12,
                                                  fontSize: 15),
                                            ),
                                            Text(
                                              getTimeFormatted(data.chatData
                                                          ?.createdAt ??
                                                      "") ??
                                                  "",
                                              style: kRegularTextStyle.copyWith(
                                                  color: kGrayA7, fontSize: 12),
                                            ),
                                          ],
                                        ),
                                        kHeightGap(6.0),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              overflow: TextOverflow.ellipsis,
                                              data.chatData?.message ?? "",
                                              style: kRegularTextStyle.copyWith(
                                                  color: kGrayA7, fontSize: 16),
                                            ),
                                            data.unreadCount == '0'
                                                ? const SizedBox()
                                                : badges.Badge(
                                                    badgeContent: Text(
                                                      "${data.unreadCount ?? 0}",
                                                      style: kMediumTextStyle
                                                          .copyWith(
                                                              color:
                                                                  kPureWhite),
                                                    ),
                                                  ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      })
                  : buildNoDataFoundLayout(),
        ),
      );
    });
  }

  @override
  void initState() {
    print("easy loading showing ${EasyLoading.isShow}");
    Future.delayed(Duration.zero, () async {
      EasyLoading.show();
      await context.read<SocketService>().socketInit().then((value) async {
        log('message');
        await context.read<SocketService>().chatList();

        EasyLoading.dismiss();
      }).onError((error, stackTrace) {
        EasyLoading.dismiss();
      });
    });
    super.initState();
  }
}
