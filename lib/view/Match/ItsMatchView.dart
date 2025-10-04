import 'package:cherlish/Netowork%20Service/apis.dart';
import 'package:cherlish/utils/app_colors.dart';
import 'package:cherlish/utils/text_style.dart';
import 'package:cherlish/widget/button.dart';
import 'package:cherlish/widget/helper.dart';
import 'package:cherlish/widget/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cherlish/l10n/app_localizations.dart';
import '../../Socket_io/socket_service.dart';
import '../Chat/sender_chat.dart';
import '../Profile/Profile_Edit_Provider/profile_edit_provider.dart';

class ItsMatchScreen extends StatefulWidget {
  String id;
  String profilePic;
  String name;

  ItsMatchScreen(
      {super.key,
      required this.id,
      required this.profilePic,
      required this.name});

  @override
  State<ItsMatchScreen> createState() => _ItsMatchScreenState();
}

class _ItsMatchScreenState extends State<ItsMatchScreen> {
  @override
  void initState() {
    Future.delayed(Duration.zero, () async {
      context.read<ProfileEditProvider>().userOwnProfileApi();
      await context.read<SocketService>().socketInit().then((value) async {
        await context.read<SocketService>().chatList();
      });
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Scaffold(
        backgroundColor: kRedEBD,
        appBar: AppBar(
          backgroundColor: kRedE9,
          automaticallyImplyLeading: false,
          title: Row(
            children: [
              InkWell(
                onTap: () {
                  Navigator.pop(context);
                },
                child: const Icon(
                  Icons.arrow_back,
                  color: kPureWhite,
                ),
              ),
              widthGap(15.0),
              TextWidget(
                text: AppLocalizations.of(context)?.it_s_a_match ??
                    "It’s a Match",
                color: kPureWhite,
              ),
            ],
          ),
        ),
        body: Consumer<ProfileEditProvider>(
            builder: (context, profileData, child) {
          return Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Expanded(
                  child: Align(
                      alignment: Alignment.topRight,
                      child: Icon(
                        Icons.favorite,
                        color: kRedE9,
                        shadows: <Shadow>[
                          Shadow(color: kRedE9, blurRadius: 15.0)
                        ],
                      )),
                ),
                heightGap(120),
                Center(
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Positioned(
                        top: -110,
                        left: 80,
                        child: Transform.rotate(
                          alignment: Alignment.topLeft,
                          angle: 0.174533,
                          child: Container(
                            width: 175,
                            height: 263,
                            decoration: BoxDecoration(
                                image: DecorationImage(
                                    fit: BoxFit.cover,
                                    image: NetworkImage(
                                        "${ApiConfig.imageUrl}${profileData.getOwnProfileModel?.data?.profilePic ?? ""}")),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withOpacity(0.5),
                                    blurRadius: 5,
                                    offset: const Offset(2, 5),
                                  ),
                                ],
                                borderRadius: BorderRadius.circular(24)),
                          ),
                        ),
                      ),
                      Positioned(
                        child: Transform.rotate(
                          angle: -0.174533,
                          origin: const Offset(10.0, 300.0),
                          alignment: Alignment.centerLeft,
                          child: Container(
                            width: 175,
                            height: 263,
                            decoration: BoxDecoration(
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withOpacity(0.5),
                                    blurRadius: 5,
                                    offset: const Offset(
                                        2, 2), // changes position of shadow
                                  ),
                                ],
                                borderRadius: BorderRadius.circular(24),
                                image: DecorationImage(
                                    fit: BoxFit.cover,
                                    image: NetworkImage(
                                        "${ApiConfig.imageUrl}${widget.profilePic}"))),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                heightGap(50),
                const Expanded(
                  child: Align(
                      alignment: Alignment.topLeft,
                      child: Icon(
                        Icons.favorite,
                        color: kRedE9,
                        shadows: <Shadow>[
                          Shadow(color: kRedE9, blurRadius: 10.0)
                        ],
                      )),
                ),
                Expanded(
                  child: Text(
                    "${AppLocalizations.of(context)?.it_s_a_match ?? "It’s a match"}, ${profileData.getOwnProfileModel?.data?.firstName} !",
                    style: kBoldTextStyle.copyWith(color: kRedE9, fontSize: 30),
                  ),
                ),
                Text(
                  AppLocalizations.of(context)
                          ?.start_a_conversation_now_with_each_other ??
                      "Start a conversation now with each other",
                  style:
                      kRegularTextStyle.copyWith(color: kBlack, fontSize: 14),
                ),
              ],
            ),
          );
        }),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Button(
              onTap: () {
                print("tap 2");
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => MyChatUI(
                      id: widget.id ?? "",
                      chatId: widget.id,
                      name: widget.name,
                      profilePic: widget.profilePic,
                      whereCome: "from its match",
                    ),
                  ),
                );
              },
              buttonText:
                  AppLocalizations.of(context)?.say_hello ?? "Say Hello"),
        ),
      ),
    );
  }
}
