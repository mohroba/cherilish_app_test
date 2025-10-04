import 'dart:developer';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:cherlish/Netowork%20Service/apis.dart';
import 'package:cherlish/Provider/csmProvider.dart';
import 'package:cherlish/utils/app_images.dart';
import 'package:cherlish/view/Match/FollowersDetails.dart';
import 'package:cherlish/widget/helper.dart';
import 'package:cherlish/widget/image_view.dart';
import 'package:flutter/material.dart';
import 'package:cherlish/l10n/app_localizations.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';

import '../../utils/app_colors.dart';
import '../../utils/text_style.dart';
import '../../widget/NodataFound.dart';
import '../../widget/showBottomSheet.dart';
import '../Match/Provider/likeProvider.dart';
import '../Match/match_details.dart';
import 'NotificationProvider/notification_provider.dart';

class NotificationView extends StatefulWidget {
  const NotificationView({super.key});

  @override
  State<NotificationView> createState() => _NotificationViewState();
}

class _NotificationViewState extends State<NotificationView> {
  ScrollController scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Consumer<NotificationProvider>(builder: (context, value, child) {
        return Scaffold(
          backgroundColor: kBackground,
          appBar: AppBar(
            backgroundColor: kRedDE,
            automaticallyImplyLeading: false,
            title: Row(
              children: [
                InkWell(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: const Icon(Icons.arrow_back)),
                widthGap(10.0),
                Text(
                  AppLocalizations.of(context)?.notifications ??
                      "Notifications",
                  style: kRegularTextStyle.copyWith(fontSize: 15),
                ),
              ],
            ),
            actions: [
              PopupMenuButton(
                position: PopupMenuPosition.under,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
                icon: const Icon(Icons.more_vert),
                color: kPureWhite,
                itemBuilder: (BuildContext context) => [
                  PopupMenuItem(
                      onTap: () async {
                        await context
                            .read<NotificationProvider>()
                            .notificationAllRead(context)
                            .then((value1) async {
                          for (var element in value.docs) {
                            if (element.isRead == false) {
                              element.isRead = true;
                              setState(() {});
                            }
                          }
                          context
                              .read<CSMProvider>()
                              .callNotificationCountApi();
                        });
                      },
                      child: Text(
                        AppLocalizations.of(context)?.mark_as_all_read ??
                            'Mark As All Read',
                      )),
                  PopupMenuItem(
                      onTap: () async {
                        await context
                            .read<NotificationProvider>()
                            .notificationAllDelete()
                            .then((value) async {
                          await context
                              .read<NotificationProvider>()
                              .notificationList(context);
                        });
                      },
                      // value: SampleItems.itemThree.index,
                      child: Text(
                        AppLocalizations.of(context)?.delete_all ??
                            'Delete All',
                      )),
                ],
              ),
            ],
          ),
          body: value.isLoading
              ? Center(
                  child: SizedBox(
                    child: Lottie.asset(kNoData),
                  ),
                )
              : value.docs.isNotEmpty
                  ? RefreshIndicator(
                      color: kRedE9,
                      backgroundColor: kBackground,
                      onRefresh: () async {
                        value.currentPage = 1;
                        await context
                            .read<NotificationProvider>()
                            .notificationList(context);
                      },
                      child: ListView.builder(
                          shrinkWrap: true,
                          controller: scrollController,
                          itemCount: value.docs.length ?? 0,
                          itemBuilder: (context, index) {
                            var dataList = value.docs[index];
                            return InkWell(
                              onTap: () async {
                                log('message  type is ss${dataList.notificationType}');
                                if (dataList.notificationType == "Admin") {
                                  await context
                                      .read<NotificationProvider>()
                                      .notificationOneRead(
                                          notificationId: dataList.id ?? "")
                                      .then((value) {
                                    dataList.isRead = true;
                                    context
                                        .read<CSMProvider>()
                                        .callNotificationCountApi();
                                    setState(() {});
                                  });

                                  if ((dataList.image ?? "").isNotEmpty) {
                                    Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => ImageViewerPage(
                                              imageUrl: dataList.image ?? ""),
                                        ));
                                  }
                                } else if (dataList.notificationType ==
                                    "Match") {
                                  context
                                      .read<LikeProvider>()
                                      .callLikeUserDetail(
                                          dataList.createdBy?.id ?? "", context)
                                      .then((value) async {
                                    Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) =>
                                                FollowersDetailsScreen(
                                                  id: dataList.createdBy?.id ??
                                                      "",
                                                )));
                                    await context
                                        .read<NotificationProvider>()
                                        .notificationOneRead(
                                            notificationId: dataList.id ?? "")
                                        .then((value) {
                                      dataList.isRead = true;
                                      context
                                          .read<CSMProvider>()
                                          .callNotificationCountApi();
                                      setState(() {});
                                    });
                                  });
                                  // context.read<HomeProvider>().userOwnProfileApi();
                                } else {
                                  print(
                                      "created by user id ${dataList.createdBy?.id ?? ""}");
                                  context
                                      .read<LikeProvider>()
                                      .callLikeUserDetail(
                                          dataList.createdBy?.id ?? "", context)
                                      .then((value) async {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            MatchDetailsScreen(
                                          detailsID:
                                              dataList.createdBy?.id ?? "",
                                          whereComeTo: 'nearBy',
                                        ),
                                      ),
                                    );
                                    await context
                                        .read<NotificationProvider>()
                                        .notificationOneRead(
                                            notificationId: dataList.id ?? "")
                                        .then((value) {
                                      dataList.isRead = true;
                                      setState(() {});
                                      context
                                          .read<CSMProvider>()
                                          .callNotificationCountApi();
                                    });
                                  });
                                }
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 2),
                                margin: const EdgeInsets.symmetric(vertical: 3),
                                decoration: BoxDecoration(
                                  color: dataList.isRead == true
                                      ? kTransparent
                                      : kRedEBD,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Column(
                                      children: [
                                        Row(
                                          children: [
                                            Stack(
                                              alignment: Alignment.bottomRight,
                                              children: [
                                                dataList.createdBy
                                                            ?.profilePic !=
                                                        null
                                                    ? CachedNetworkImage(
                                                        fit: BoxFit.fill,
                                                        imageUrl:
                                                            "${ApiConfig.imageUrl}${dataList.createdBy?.profilePic ?? ""}",
                                                        imageBuilder:
                                                            (context, image) =>
                                                                CircleAvatar(
                                                          backgroundImage:
                                                              NetworkImage(
                                                                  "${ApiConfig.imageUrl}${dataList.createdBy?.profilePic ?? ""}"),
                                                          radius: 30,
                                                        ),
                                                        errorWidget: (context,
                                                                url, error) =>
                                                            Container(
                                                          height: 60,
                                                          width: 60,
                                                          clipBehavior: Clip
                                                              .antiAliasWithSaveLayer,
                                                          alignment:
                                                              Alignment.center,
                                                          decoration:
                                                              BoxDecoration(
                                                            shape:
                                                                BoxShape.circle,
                                                            border: Border.all(
                                                                color: kGrayA7),
                                                            image:
                                                                const DecorationImage(
                                                              image: AssetImage(
                                                                  kNoProfile),
                                                            ),
                                                          ),
                                                        ),
                                                        placeholder: (context,
                                                                url) =>
                                                            const CircularProgressIndicator(
                                                          color: kRedDE,
                                                        ),
                                                      )
                                                    : Container(
                                                        height: 60,
                                                        width: 60,
                                                        decoration:
                                                            BoxDecoration(
                                                          border: Border.all(
                                                              color: kGrayA7),
                                                          shape:
                                                              BoxShape.circle,
                                                          image:
                                                              const DecorationImage(
                                                            image: AssetImage(
                                                                kNoProfile),
                                                          ),
                                                        ),
                                                      ),
                                                Icon(
                                                  Icons.circle,
                                                  size: 15,
                                                  color: dataList.isRead == true
                                                      ? kTransparent
                                                      : kGreen,
                                                ),
                                              ],
                                            ),
                                            widthGap(12.0),
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Row(
                                                    children: [
                                                      Text(
                                                        dataList.title ?? "N/A",
                                                        style: kRegularTextStyle
                                                            .copyWith(
                                                                fontSize: 15.0),
                                                      ),
                                                      const Spacer(),
                                                      Text(
                                                        getTimeFormatted(
                                                            dataList.createdAt ??
                                                                ""),
                                                        style: kRegularTextStyle
                                                            .copyWith(
                                                                fontSize: 12.0,
                                                                color: kGrayA7),
                                                      ),
                                                    ],
                                                  ),
                                                  heightGap(10.0),
                                                  Row(
                                                    children: [
                                                      Expanded(
                                                        child: Text(
                                                          dataList.message ??
                                                              "N/A",
                                                          style: kRegularTextStyle
                                                              .copyWith(
                                                                  fontSize:
                                                                      12.0,
                                                                  color:
                                                                      kGrayA7),
                                                        ),
                                                      ),
                                                      InkWell(
                                                        onTap: () {
                                                          showModalBottomSheet<
                                                              int>(
                                                            backgroundColor:
                                                                Colors
                                                                    .transparent,
                                                            context: context,
                                                            builder: (context) {
                                                              return NotificationSheet(
                                                                child: Column(
                                                                  children: [
                                                                    InkWell(
                                                                      onTap:
                                                                          () async {
                                                                        await context
                                                                            .read<NotificationProvider>()
                                                                            .notificationOneRead(notificationId: dataList.id ?? "")
                                                                            .then((value) {
                                                                          dataList.isRead =
                                                                              true;
                                                                          setState(
                                                                              () {});
                                                                        });
                                                                        Navigator.pop(
                                                                            context);
                                                                      },
                                                                      child:
                                                                          buildListItem(
                                                                        context,
                                                                        leading:
                                                                            const Icon(
                                                                          Icons
                                                                              .notifications_active_outlined,
                                                                          color:
                                                                              kGray68,
                                                                        ),
                                                                        title: Text(AppLocalizations.of(context)?.read_notification ??
                                                                            'Read Notification'),
                                                                        style: const TextStyle(
                                                                            color:
                                                                                kBlack,
                                                                            fontSize:
                                                                                18),
                                                                      ),
                                                                    ),
                                                                    InkWell(
                                                                      onTap:
                                                                          () async {
                                                                        await context
                                                                            .read<NotificationProvider>()
                                                                            .notificationOneDelete(notificationId: dataList.id ?? "")
                                                                            .then((value1) {
                                                                          setState(
                                                                              () {
                                                                            int index = value.docs.indexWhere((element) =>
                                                                                element.id ==
                                                                                dataList.id);
                                                                            if (index >=
                                                                                0) {
                                                                              value.docs.removeAt(index);
                                                                            }
                                                                          });
                                                                        });
                                                                        Navigator.pop(
                                                                            context);
                                                                      },
                                                                      child:
                                                                          buildListItem(
                                                                        context,
                                                                        leading:
                                                                            const Icon(
                                                                          Icons
                                                                              .delete,
                                                                          color:
                                                                              kGray68,
                                                                        ),
                                                                        title: Text(AppLocalizations.of(context)?.delete_notification ??
                                                                            'Delete Notification'),
                                                                        style: const TextStyle(
                                                                            color:
                                                                                kBlack,
                                                                            fontSize:
                                                                                18),
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                              );
                                                            },
                                                          );
                                                        },
                                                        child: const Icon(
                                                          Icons.more_vert,
                                                          color: kGray68,
                                                          size: 20,
                                                        ),
                                                      )
                                                    ],
                                                  ),
                                                  const SizedBox(height: 15),
                                                  if ((dataList.image ?? "")
                                                      .isNotEmpty)
                                                    SizedBox(
                                                      height: 100,
                                                      width:
                                                          MediaQuery.of(context)
                                                              .size
                                                              .width,
                                                      child: CachedNetworkImage(
                                                          fit: BoxFit.fill,
                                                          placeholder:
                                                              (context, url) {
                                                            return const Center(
                                                              child:
                                                                  CircularProgressIndicator
                                                                      .adaptive(),
                                                            );
                                                          },
                                                          errorWidget: (context,
                                                              url, error) {
                                                            return const Center(
                                                              child:
                                                                  CircularProgressIndicator
                                                                      .adaptive(),
                                                            );
                                                          },
                                                          imageUrl:
                                                              dataList.image ??
                                                                  ""),
                                                    )
                                                ],
                                              ),
                                            ),
                                            heightGap(20.0)
                                          ],
                                        ),
                                      ],
                                    ),
                                    if (index == value.docs.length - 1) ...[
                                      Visibility(
                                          visible: value.isLoading,
                                          child: Center(
                                              child: Lottie.asset(
                                                  "assets/images/pagination.json",
                                                  width: 50,
                                                  height: 50))),
                                    ]
                                  ],
                                ),
                              ),
                            );
                          }),
                    )
                  : buildNoDataFoundLayout(),
        );
      }),
    );
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  void getData() {
    context.read<NotificationProvider>().notificationList(context);
  }

  @override
  void initState() {
    Future.delayed(Duration.zero, () {
      context
          .read<NotificationProvider>()
          .notificationList(context)
          .then((value) {
        scrollListener();
      });
    });

    super.initState();
  }

  void scrollListener() {
    scrollController.addListener(() {
      if (scrollController.position.pixels ==
          scrollController.position.maxScrollExtent) {
        log("message------------>");
        if ((context.read<NotificationProvider>().currentPage) <
            (context
                    .read<NotificationProvider>()
                    .notificationListModel
                    ?.data
                    ?.totalPages ??
                1)) {
          context.read<NotificationProvider>().currentPage++;
          context.read<NotificationProvider>().notificationList(context);
        }
      }
    });
  }
}
