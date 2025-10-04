import 'package:cherlish/Provider/registerProvider.dart';
import 'package:cherlish/view/Home/homeScreen.dart';
import 'package:flutter/material.dart';
import 'package:cherlish/l10n/app_localizations.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';

import '../Netowork Service/local_service/local_config.dart';
import '../main.dart';
import '../utils/app_colors.dart';
import '../utils/app_images.dart';
import '../utils/text_style.dart';
import '../view/Auth/signup_view.dart';
import '../view/Chat/chat_view.dart';
import '../view/Match/match_view.dart';
import '../view/Profile/Profile_Edit_Provider/profile_edit_provider.dart';
import '../view/Profile/profile_view.dart';
import 'logoutPopUp.dart';

class BottomBarScreen extends StatefulWidget {
  static const routeName = "/bottomBarScreen";
  final String? skipUser;

  const BottomBarScreen({super.key, this.skipUser});

  @override
  State<BottomBarScreen> createState() => _BottomBarScreenState();
}

class _BottomBarScreenState extends State<BottomBarScreen> {
  int selectedIndex = 0;
  int currentIndex = 0;

  DateTime? currentBackPressTime;

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        bool exit = await showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              title: const Text('Are you sure you want to exit?'),
              actions: <Widget>[
                ElevatedButton(
                  onPressed: () => Navigator.of(context).pop(false),
                  style:
                      ElevatedButton.styleFrom(backgroundColor: Colors.white),
                  child: const Text(
                    'No',
                    style: TextStyle(color: Colors.black),
                  ),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                  onPressed: () => Navigator.of(context).pop(true),
                  child: const Text('Yes'),
                ),
              ],
            );
          },
        );
        // Return false if exit is cancelled
        return exit;
      },
      child: Scaffold(
        backgroundColor: kBackground,
        body: getScreensList(widget.skipUser)[selectedIndex],
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.only(left: 5.0, right: 5.0, bottom: 10.0),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
            margin: const EdgeInsets.only(right: 15.0, left: 15.0, bottom: 0.0),
            decoration: BoxDecoration(
                color: kGrayD9, borderRadius: BorderRadius.circular(60.0)),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(60),
              child: BottomNavigationBar(
                selectedFontSize: 12.0,
                backgroundColor: kPureWhite,
                elevation: 1.0,
                showSelectedLabels: false,
                showUnselectedLabels: false,
                unselectedFontSize: 12,
                items: <BottomNavigationBarItem>[
                  BottomNavigationBarItem(
                    // icon: SvgPic(image: ImagePath.home),
                    icon: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100),
                        color: selectedIndex == 0 ? kRedDE : kTransparent,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: selectedIndex == 0
                            ? Image.asset(
                                kHome,
                                color: kPureWhite,
                                scale: 4.0,
                              )
                            : Image.asset(
                                kHome,
                                scale: 4.0,
                              ),
                      ),
                    ),
                    label: 'Home',
                  ),
                  BottomNavigationBarItem(
                    // icon: SvgPic(image: ImagePath.chat),
                    icon: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100),
                        color: selectedIndex == 1 ? kRedDE : Colors.transparent,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: selectedIndex == 1
                            ? Image.asset(
                                kFav,
                                color: kPureWhite,
                                scale: 4.0,
                              )
                            : Image.asset(
                                kFav,
                                scale: 4.0,
                              ),
                      ),
                    ),
                    label: 'Chat',
                  ),
                  BottomNavigationBarItem(
                    // icon: SvgPic(image: ImagePath.bell),
                    icon: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100),
                        color: selectedIndex == 2 ? kRedDE : Colors.transparent,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: selectedIndex == 2
                            ? Image.asset(
                                kChat,
                                scale: 4.0,
                                color: kPureWhite,
                              )
                            : Image.asset(
                                kChat,
                                scale: 4.0,
                              ),
                      ),
                    ),
                    label: 'Notifications',
                  ),
                  BottomNavigationBarItem(
                    //icon: SvgPic(image: ImagePath.icons),
                    icon: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100),
                        color: selectedIndex == 3 ? kRedDE : Colors.transparent,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: selectedIndex == 3
                            ? Image.asset(
                                kProfile,
                                scale: 4.0,
                                color: kPureWhite,
                              )
                            : Image.asset(
                                kProfile,
                                scale: 4.0,
                              ),
                      ),
                    ),
                    label: 'Account',
                  ),
                ],
                currentIndex: selectedIndex,
                selectedItemColor: kRedDE,
                unselectedItemColor: kPureWhite,
                onTap: _onItemTapped,
                type: BottomNavigationBarType.fixed,
              ),
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> getScreensList(String? flag) => [
        HomeView(guestUser: flag),
        const MatchView(),
        const ChatView(),
        const ProfileView(),
      ];

  @override
  void initState() {
    Future.delayed(const Duration(seconds: 0), () {
      if (sp!.getBool(LocalConfig.isLogin) == true) {
        context.read<ProfileEditProvider>().userOwnProfileApi();
        context.read<RegisterProvider>().clearData();
        context.read<RegisterProvider>().clearRegisterData();
      }
    });
    super.initState();
  }

  Future<bool> onWillPop() {
    DateTime now = DateTime.now();
    if (currentBackPressTime == null ||
        now.difference(currentBackPressTime!) > const Duration(seconds: 2)) {
      currentBackPressTime = now;
      Fluttertoast.showToast(
        msg: AppLocalizations.of(context)?.please_click_back_again_to_exit ??
            'Please click back again to exit',
      );
      return Future.value(false);
    }
    return Future.value(true);
  }

  void _onItemTapped(int index) {
    setState(() {
      if (sp!.getBool(LocalConfig.isLogin) == true) {
        selectedIndex = index;
        currentIndex = index;
      } else {
        if (index == 1 || index == 2 || index == 3) {
          showDialog(
              context: context,
              builder: (BuildContext context) {
                return LogoutDialog(
                  titleWidget: Image.asset(kLogout, width: 100, height: 100),
                  message: AppLocalizations.of(context)
                          ?.please_create_an_account_to_access_this_feature ??
                      "Please Create account for access this feature !",
                  messageStyle:
                      kRegularTextStyle.copyWith(color: kBlack12, fontSize: 16),
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const SignUpView()));
                  },
                );
              });
          return;
        }
      }
    });
  }
}
