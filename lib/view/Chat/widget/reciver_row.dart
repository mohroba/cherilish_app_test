import 'package:cached_network_image/cached_network_image.dart';
import 'package:cherlish/Netowork%20Service/apis.dart';
import 'package:flutter/material.dart';

import '../../../Response Model/ChatHistoryModel.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_images.dart';
import '../../../widget/helper.dart';
import '../../Match/FollowersDetails.dart';

class ReceiverRowView extends StatelessWidget {
  ChatHistoryModel? modal;

  ReceiverRowView({super.key, this.modal, required this.index});

  final int index;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: (){
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                FollowersDetailsScreen(
                    id: modal?.senderId?.id?? ""),
          ),
        );
      },
      leading: Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: CachedNetworkImage(
          fit: BoxFit.fill,
          imageUrl: "${ApiConfig.imageUrl}${modal?.senderId?.profilePic ?? ""}",
          imageBuilder: (context, image) => CircleAvatar(
            backgroundImage: NetworkImage(
              "${ApiConfig.imageUrl}${modal?.senderId?.profilePic ?? ""}",
            ),
            radius: 20,
          ),
          errorWidget: (context, url, error) => Container(
            height: 40,
            width: 40,
            clipBehavior: Clip.antiAliasWithSaveLayer,
            alignment: Alignment.center,
            decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: kGrayA7),
                image: const DecorationImage(image: AssetImage(kNoProfile))),
          ),
          placeholder: (context, url) => const CircularProgressIndicator(
            color: kRedDE,
          ),
        ),
      ),
      title: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(
            "${modal?.senderId?.firstName ?? ""} ${modal?.senderId?.lastName ?? ""}"),
        heightGap(5.0),
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            shape: BoxShape.rectangle,
            color: kPureWhite,
            border: Border.all(color: kGrayD9),
            borderRadius: const BorderRadius.only(
                bottomRight: Radius.circular(12),
                bottomLeft: Radius.circular(12),
                topRight: Radius.circular(12)),
          ),
          child: Text(
            modal?.message ?? "",
            style: const TextStyle(
              color: kBlack,
            ),
          ),
        ),
      ]),
      trailing: Container(
        width: 50,
      ),
      subtitle: Padding(
        padding: const EdgeInsets.only(left: 8, top: 4),
        child: Text(getTimeFormatted(modal?.updatedAt ?? ""),
            style: const TextStyle(fontSize: 10)),
      ),
    );
  }
}
