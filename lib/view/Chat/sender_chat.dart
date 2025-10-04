import 'dart:developer';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:cherlish/Netowork%20Service/local_service/local_config.dart';
import 'package:cherlish/utils/app_colors.dart';
import 'package:cherlish/utils/size_gap.dart';
import 'package:cherlish/view/Chat/widget/reciver_row.dart';
import 'package:cherlish/view/Chat/widget/sender_row.dart';
import 'package:cherlish/widget/helper.dart';
import 'package:cherlish/widget/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:cherlish/l10n/app_localizations.dart';
import 'package:provider/provider.dart';

import '../../Netowork Service/apis.dart';
import '../../Socket_io/socket_service.dart';
import '../../main.dart';
import '../../utils/app_images.dart';
import '../../utils/text_style.dart';
import '../../widget/reportDilog.dart';
import '../../widget/upgradeSub.dart';
import '../Match/FollowersDetails.dart';
import '../Subscription/subscription_view.dart';

var url =
    'https://i.pinimg.com/736x/fd/6e/04/fd6e04548095d7f767917f344a904ff1.jpg';
var urlTwo =
    'https://sguru.org/wp-content/uploads/2017/03/cute-n-stylish-boys-fb-dp-2016.jpg';

class MyChatUI extends StatefulWidget {
  String? id;
  String? name;
  String? chatId;
  String? profilePic;
  String? whereCome;
  bool? isLike;
  MyChatUI(
      {super.key,
      this.chatId,
      this.isLike,
      this.id,
      this.name,
      this.profilePic,
      this.whereCome});

  @override
  MyChatUIState createState() => MyChatUIState();
}

class MyChatUIState extends State<MyChatUI> {
  final messageController = TextEditingController();
  final reportController = TextEditingController();
  var scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    print("profile pic ${widget.profilePic ?? " "}");

    return Scaffold(
      appBar: AppBar(
        backgroundColor: kRedDE,
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            InkWell(
                onTap: () {
                  if (widget.whereCome != null) {
                    Navigator.pop(context);
                    Navigator.pop(context);
                  } else {
                    Navigator.pop(context);
                  }
//65291ba926b99c7f4cdff32f
// 660e6e175fee6d3660277936

// riya 660e6e175fee6d3660277936
                  log("pop");
                },
                child: const Icon(Icons.arrow_back)),
            widthGap(10.0),
            GestureDetector(
              onTap: () {
                log(widget.id ?? "");
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        FollowersDetailsScreen(id: widget.id ?? ""),
                  ),
                );
              },
              child: CachedNetworkImage(
                fit: BoxFit.fill,
                imageUrl: widget.profilePic ?? "",
                imageBuilder: (context, image) => CircleAvatar(
                  backgroundColor: kTransparent,
                  backgroundImage: NetworkImage(
                    widget.profilePic ?? "",
                  ),
                  radius: 20,
                ),
                placeholder: (context, url) => const CircularProgressIndicator(
                  color: kRedDE,
                ),
                errorWidget: (context, url, error) => Container(
                  height: 40,
                  width: 40,
                  clipBehavior: Clip.antiAliasWithSaveLayer,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: kGrayA7),
                      image:
                          const DecorationImage(image: AssetImage(kNoProfile))),
                ),
              ),
            ),
            kWidthGap(10.0),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                TextWidget(
                  text: widget.name ?? "",
                  fontSize: 15.0,
                  fontWeight: FontWeight.w400,
                  color: kPureWhite,
                ),
              ],
            ),
          ],
        ),
        actions: [
          InkWell(
              onTap: ((sp?.getBool(LocalConfig.isPremium) ?? false) ||
                      (widget.isLike ?? false))
                  ? () {
                      context.read<SocketService>().generateToken(
                          userID: widget.id!,
                          callType: 'Audio',
                          remoteUserImage:
                              "${ApiConfig.imageUrl}${widget.profilePic ?? ""}");
                    }
                  : () {
                      showDialog(
                          context: navigator.currentContext!,
                          builder: (BuildContext context) {
                            return UpgradeDialog(
                              titleWidget:
                                  Image.asset(kLogout, width: 100, height: 100),
                              message: AppLocalizations.of(context)
                                      ?.your_free_plan_is_expired ??
                                  "Your free plan is expire please update plan",
                              messageStyle: kRegularTextStyle.copyWith(
                                  color: kBlack12, fontSize: 16),
                              onTap: () {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => SubscriptionView(
                                              comeTo: "Profile",
                                            )));
                              },
                            );
                          });
                    },
              child: const Icon(Icons.call)),
          widthGap(20),
          InkWell(
              onTap: ((sp?.getBool(LocalConfig.isPremium) ?? false) ||
                      (widget.isLike ?? false))
                  ? () {
                      context.read<SocketService>().generateToken(
                          userID: widget.id!,
                          callType: 'Video',
                          remoteUserImage:
                              "${ApiConfig.imageUrl}${widget.profilePic ?? ""}");
                    }
                  : () {
                      showDialog(
                          context: navigator.currentContext!,
                          builder: (BuildContext context) {
                            return UpgradeDialog(
                              titleWidget:
                                  Image.asset(kLogout, width: 100, height: 100),
                              message: AppLocalizations.of(context)
                                      ?.your_free_plan_is_expired ??
                                  "Your free plan is expire please update plan",
                              messageStyle: kRegularTextStyle.copyWith(
                                  color: kBlack12, fontSize: 16),
                              onTap: () {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => SubscriptionView(
                                              comeTo: "Profile",
                                            )));
                              },
                            );
                          });
                    },
              child: const Icon(Icons.video_call)),
          PopupMenuButton(
            position: PopupMenuPosition.under,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            icon: const Icon(Icons.more_vert),
            color: kPureWhite,
            itemBuilder: (BuildContext context) => [
              PopupMenuItem(
                onTap: () async {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          FollowersDetailsScreen(id: widget.id ?? ""),
                    ),
                  );
                },
                child: Text(
                  AppLocalizations.of(context)?.view_profile ?? 'View Profile',
                ),
              ),
              PopupMenuItem(
                onTap: () async {
                  showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return ReportDialog(
                          titleWidget: Column(
                            children: [
                              Text(
                                textAlign: TextAlign.center,
                                "${AppLocalizations.of(context)?.are_you_sure_to_report_this ?? "Are You Sure to Report This"} ${widget.name ?? ""} !",
                                style: kRegularTextStyle.copyWith(
                                    color: kBlack12, fontSize: 16),
                              ),
                              heightGap(15.0),
                              Container(
                                padding: const EdgeInsets.all(5.0),
                                decoration: BoxDecoration(
                                  color: kPureWhite,
                                  borderRadius: BorderRadius.circular(8.0),
                                  border: Border.all(
                                    color: kGrayD9,
                                    width: 1.0,
                                  ),
                                ),
                                child: TextField(
                                  maxLines: 5,
                                  controller: reportController,
                                  decoration: InputDecoration(
                                    hintText: AppLocalizations.of(context)
                                            ?.enter_message ??
                                        "Enter message....",
                                    focusColor: kGrayD9,
                                    hintStyle: kRegularTextStyle.copyWith(
                                      fontSize: 14.0,
                                      color: kGray68,
                                    ),
                                    contentPadding: const EdgeInsets.symmetric(
                                        vertical: 10.0, horizontal: 10),
                                    border: const OutlineInputBorder(
                                      borderSide: BorderSide.none,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          onTap: () {
                            context.read<SocketService>().chatReport(
                                widget.chatId ?? "", reportController.text);
                            Navigator.pop(context);
                            Navigator.pop(context);
                            log("message");
                          },
                          cancelOnTap: () {
                            reportController.clear();
                            Navigator.pop(context);
                          },
                        );
                      });
                },
                child: Text(
                  AppLocalizations.of(context)?.report ?? 'Report',
                ),
              ),
              PopupMenuItem(
                  onTap: () {
                    context
                        .read<SocketService>()
                        .chatBlockUser(widget.chatId ?? "");
                    Navigator.pop(context);
                    log("message");
                  },
                  child: Text(
                    AppLocalizations.of(context)?.block ?? 'Block',
                  )),
              PopupMenuItem(
                onTap: () {
                  context.read<SocketService>().clearChat(widget.chatId ?? "");
                },
                // value: SampleItems.itemThree.index,
                child: Text(
                  AppLocalizations.of(context)?.clear_chat ?? 'Clear Chat',
                ),
              ),
            ],
          ),
        ],
      ),
      backgroundColor: kBackground,
      body: SizedBox(
        child: Consumer<SocketService>(builder: (context, value, child) {
          return Column(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.only(top: 20),
                  width: MediaQuery.of(context).size.width,
                  decoration: const BoxDecoration(
                    color: kBackground,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30),
                    ),
                  ),
                  child: Column(
                    children: [
                      Flexible(
                          flex: 1,
                          fit: FlexFit.tight,
                          child: ListView.builder(
                            reverse: true,
                            physics: const BouncingScrollPhysics(),
                            itemCount: value.chatHistoryModel.length,
                            itemBuilder: (context, index) {
                              return value.chatHistoryModel[index].senderId
                                          ?.id ==
                                      sp?.getString(LocalConfig.userId)
                                  ? SenderRowView(
                                      modal: value.chatHistoryModel[index],
                                      index: index,
                                    )
                                  : ReceiverRowView(
                                      modal: value.chatHistoryModel[index],
                                      index: index,
                                    );
                            },
                          )),
                      Container(
                        height: 75,
                        color: kWhite,
                        child: Container(
                          margin: const EdgeInsets.all(10.0),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8.0),
                            border: Border.all(color: kGrayA7),
                            color: Colors.white,
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Expanded(
                                child: TextFormField(
                                  maxLines: 6,
                                  minLines: 1,
                                  keyboardType: TextInputType.multiline,
                                  controller: messageController,
                                  onFieldSubmitted: (value) {
                                    messageController.text = value;
                                  },
                                  decoration: InputDecoration(
                                    contentPadding:
                                        const EdgeInsets.only(left: 8),
                                    border: InputBorder.none,
                                    focusColor: Colors.white,
                                    hintText: AppLocalizations.of(context)
                                            ?.write_your_message ??
                                        'Write your message',
                                  ),
                                ),
                              ),
                              GestureDetector(
                                onTap:
                                    // ((sp?.getBool(LocalConfig.isPremium)??false) || (widget.isLike??false))?
                                    () {
                                  if (messageController.text.isNotEmpty) {
                                    setState(() {
                                      context.read<SocketService>().sendMessage(
                                          widget.id ?? "",
                                          messageController.text,
                                          "TEXT");
                                      messageController.clear();
                                    });
                                  } else {
                                    print('Please Enter A Message');
                                  }
                                },
                                // :(){
                                //   showDialog(
                                //       context: navigator.currentContext!,
                                //       builder: (BuildContext context) {
                                //         return UpgradeDialog(
                                //           titleWidget: Image.asset(kLogout,
                                //               width: 100, height: 100),
                                //           message: AppLocalizations.of(context)
                                //               ?.your_free_plan_is_expired ??
                                //               "Your free plan is expire please update plan",
                                //           messageStyle: kRegularTextStyle.copyWith(
                                //               color: kBlack12, fontSize: 16),
                                //           onTap: () {
                                //             Navigator.push(
                                //                 context,
                                //                 MaterialPageRoute(
                                //                     builder: (context) =>
                                //                         SubscriptionView(
                                //                           comeTo: "Profile",
                                //                         )));
                                //           },
                                //         );
                                //       });
                                // },
                                child: const Padding(
                                  padding: EdgeInsets.only(bottom: 8, right: 8),
                                  child: CircleAvatar(
                                    backgroundColor: kRedDE,
                                    child: Icon(
                                      Icons.send,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ],
          );
        }),
      ),
    );
  }

  @override
  void dispose() {
    reportController.dispose();
    super.dispose();
  }

  /// navigation data

  // id 65f7eb03cf81172d97f2cb08 ,
  // name Raam Raguvanshi ,
  // chat id 65f7ec2fcf81172d97f2cc44 ,
  // profilePic https://inventcolabs.s3.amazonaws.com/dating/users/image_1710746483499.jpg

  // notification data
  // consturcot data = >  id 65f7eb03cf81172d97f2cb08 ,
  //  name Raam Raguvanshi ,
  //  chat id 65f7eb03cf81172d97f2cb08 ,
  //  profilePic https://inventcolabs.s3.amazonaws.com/dating/users/image_1710746483499.jpg

  @override
  void initState() {
    print("url is ${"${ApiConfig.imageUrl}${widget.profilePic ?? ""}"}");
    print(
        "consturcot data = >  id ${widget.id} , name ${widget.name} , chat id ${widget.chatId} , profilePic ${widget.profilePic} ");

    //// first url
    ///
    ///
    ///
    ///
    ///
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      print("timeStamp is >>> ${timeStamp.inSeconds}");
      print("user is premium ${sp?.getBool(LocalConfig.isPremium) ?? false}");
      // print("sp?.getBool(LocalConfig.isPremium) ?? false is ")
      if (!(sp?.getBool(LocalConfig.isPremium) ?? false)) {
        showDialog(
            barrierDismissible: false,
            context: navigator.currentContext!,
            builder: (BuildContext context) {
              return UpgradeDialog(
                titleWidget: Image.asset(kLogout, width: 100, height: 100),
                message:
                    AppLocalizations.of(context)?.your_free_plan_is_expired ??
                        "Your free plan is expire please update plan",
                messageStyle:
                    kRegularTextStyle.copyWith(color: kBlack12, fontSize: 16),
                onTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => SubscriptionView(
                                comeTo: "Profile",
                              )));
                },
              );
            }).then((value) {
          Navigator.pop(context);
        });
      }
    });

    //  ((sp?.getBool(LocalConfig.isPremium) ?? false) ||
    //                   (widget.isLike ?? false))
    //               ?
    //               : () {

    Future.delayed(
      Duration.zero,
      () async {
        await context.read<SocketService>().socketInit().then((value) async {
          await context.read<SocketService>().getChatHistory(widget.id ?? "");
        });

        log("Widget User Id ---> ${widget.id}");
        log("Widget chat Id ---> ${widget.chatId}");
      },
    );
    super.initState();
  }
}
