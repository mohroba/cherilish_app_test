library;

import 'dart:developer';

import 'package:cherlish/view/Home/QuestionScreen.dart';
import 'package:cherlish/view/Home/Tinder%20Widget/profile_card.dart';
import 'package:cherlish/view/Home/controller/data_controller.dart';
import 'package:cherlish/view/Subscription/subscription_view.dart';
import 'package:cherlish/widget/bottom_nav_provider.dart';
import 'package:cherlish/widget/noDataFound.dart';
import 'package:cherlish/widget/upgradeSub.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:cherlish/l10n/app_localizations.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';

import '../../../Response Model/CreateLikeModel.dart';
import '../../../Response Model/QuestionListModel.dart';
import '../../../Response Model/RandomQuestionModel.dart';
import '../../../Response Model/SwipeCountResetModel.dart';
import '../../../main.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_images.dart';
import '../../../utils/text_style.dart';
import '../../../widget/bottom_nav.dart';
import 'drag.dart';

enum Decision { undecided, nope, like, superLike }

class MatchEngine extends ChangeNotifier {
  final List<SwipeItem>? _swipeItems;

  final List<String>? _questions;
  int? _currentItemIndex;
  int? _nextItemIndex;

  bool? isLiked = false;

  final bool _isProfileType = false;

  int count = 0;
  int currentImage = 0;

  List<Map<String, dynamic>> questionAnswerList = [];

  //  Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ Create Like Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  CreateLikeModel? createLikeModel;

  QuestionListModel? questionListData;

  RandomQuestionModel? questionModel;

  // Todo :

  MatchEngine({
    List<SwipeItem>? swipeItems,
    List<String>? questions,
  })  : _swipeItems = swipeItems,
        _questions = questions {
    _currentItemIndex = 0;
    _nextItemIndex = 1;
  }

  SwipeItem? get currentItem =>
      (_currentItemIndex ?? 0) < (_swipeItems?.length ?? 0)
          ? _swipeItems![_currentItemIndex ?? 0]
          : null;

  set isLikedFalse(bool isLiked) {
    this.isLiked = isLiked;

    if (currentItem!.decision != Decision.undecided) {
      currentItem!.resetMatch();
      _currentItemIndex = _nextItemIndex;
      _nextItemIndex = _nextItemIndex! + 1;
    }
    notifyListeners();
  }

  SwipeItem? get nextItem => (_nextItemIndex ?? 0) < (_swipeItems?.length ?? 0)
      ? _swipeItems![_nextItemIndex ?? 0]
      : null;

  set setCountImage(int count) {
    log("count1s $count");
    currentImage = count;
    notifyListeners();
  }

  Future<void> createLikeApi(bool like, String id, BuildContext context,
      {bool remoteLike = false}) async {
    Map<String, dynamic> jsonData = {"user": id, "liked": like};
    if (remoteLike) {
      context.read<BottomNavProvider>().showAnimation(show: true);
      await Future.delayed(
        const Duration(seconds: 1),
        () {
          context.read<BottomNavProvider>().showAnimation(show: false);
        },
      );
    }

    await apiProvider.callCreateLikeApi(jsonData).then((response) {
      print("response is response <<< ${response.success}");
      if (((response.success ?? false))) {
        createLikeModel = response;
        currentImage = 0;
        notifyListeners();
      } else {
        String message = "Already exists";
        String normalString =
            message.replaceAll(RegExp(r'\s+'), '').toLowerCase();

        String apiString = (response.message ?? "")
            .replaceAll(RegExp(r'\s+'), '')
            .toLowerCase();

        print("my string $normalString");
        print("api string $apiString");

        notifyListeners();
        (response.data?.liked ?? false)
            ? Fluttertoast.showToast(msg: response.message ?? "")
            : normalString != apiString
                ? showDialog(
                    context: navigator.currentContext!,
                    builder: (BuildContext context) {
                      return UpgradeDialog(
                        titleWidget:
                            Image.asset(kLogout, width: 100, height: 100),
                        message: response.message ?? "",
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
                    })
                : null;
        log('Something Went Wrong...');
      }
    });
  }

  void cycleMatch() {
    if (currentItem?.decision == Decision.like) {
      if (currentItem!.decision != Decision.undecided) {
        currentItem!.resetMatch();
        log('currentItem?.content?.remoteLike upper');
        log(currentItem?.content?.remoteLike.toString() ?? '');
        createLikeApi(true, currentItem?.content?.id, navigator.currentContext!,
            remoteLike: currentItem?.content?.remoteLike);
        log("Log count ------> $count");
        count++;
        _currentItemIndex = _nextItemIndex;
        _nextItemIndex = _nextItemIndex! + 1;
        log("like cont -------?$count");
        notifyListeners();
      }
    } else {
      if (currentItem!.decision != Decision.undecided) {
        currentItem!.resetMatch();
        log("_currentItemIndex--------->$_currentItemIndex");
        log("currentItem?.content?.id-------->${_swipeItems?[_currentItemIndex ?? 0].content.id}");
        log('currentItem?.content?.remoteLike down');
        log(currentItem?.content?.remoteLike.toString() ?? '');
        createLikeApi(
          false,
          currentItem?.content?.id,
          navigator.currentContext!,
        );
        count++;
        _currentItemIndex = _nextItemIndex;
        _nextItemIndex = _nextItemIndex! + 1;
        notifyListeners();
      }
    }
  }

  Future<void> questionListApi(context) async {
    Map<String, dynamic> jsonData = {};
    // showLoader(navigator.currentState!.context);
    try {
      await apiProvider.callQuestionRandomApi(jsonData).then((response) {
        Navigator.pop(navigator.currentState!.context);
        if (response.success == true) {
          questionListData = QuestionListModel(
              message: response.message,
              data: QData(
                  data: [QuestionData.fromJson(response.data?.toJson() ?? {})]),
              status: response.status,
              statusText: response.statusText,
              success: response.success);
          notifyListeners();
        } else {
          Fluttertoast.showToast(msg: response.message ?? "");
          log('Something Went Wrong...');
        }
      }).onError((error, stackTrace) {
        // Navigator.pop(navigator.currentState!.context);
      });
    } catch (e) {
      // Navigator.pop(navigator.currentState!.context);
    }
  }

  void rewindMatch() {
    if (_currentItemIndex != 0) {
      currentItem!.resetMatch();
      _nextItemIndex = _currentItemIndex;
      _currentItemIndex = _currentItemIndex! - 1;
      currentItem!.resetMatch();
      notifyListeners();
    }
  }

  void setAnswer(String question, String answer) {
    questionAnswerList.add({"question": question, "option": answer});

    log(questionAnswerList.toString());
    notifyListeners();
  }
}

class SwipeCards extends StatefulWidget {
  final IndexedWidgetBuilder itemBuilder;
  final Widget? likeTag;
  final Widget? nopeTag;
  final Widget? superLikeTag;
  final MatchEngine matchEngine;
  final Function onStackFinished;
  final Function(SwipeItem, int)? itemChanged;
  final bool fillSpace;
  final bool upSwipeAllowed;
  final bool leftSwipeAllowed;
  final bool rightSwipeAllowed;

  const SwipeCards({
    super.key,
    required this.matchEngine,
    required this.onStackFinished,
    required this.itemBuilder,
    this.likeTag,
    this.nopeTag,
    this.superLikeTag,
    this.fillSpace = true,
    this.upSwipeAllowed = false,
    this.leftSwipeAllowed = true,
    this.rightSwipeAllowed = true,
    this.itemChanged,
  });

  @override
  _SwipeCardsState createState() => _SwipeCardsState();
}

class SwipeItem extends ChangeNotifier {
  final dynamic content;
  final Function? likeAction;
  final Function? superlikeAction;
  final Function? nopeAction;
  final Future Function(SlideRegion? slideRegion)? onSlideUpdate;
  Decision decision = Decision.undecided;

  SwipeItem({
    this.content,
    this.likeAction,
    this.superlikeAction,
    this.nopeAction,
    this.onSlideUpdate,
  });

  void like() {
    if (decision == Decision.undecided) {
      decision = Decision.like;
      try {
        likeAction?.call();
      } catch (e) {}
      notifyListeners();
    }
  }

  void nope() {
    if (decision == Decision.undecided) {
      decision = Decision.nope;
      try {
        nopeAction?.call();
      } catch (e) {}
      notifyListeners();
    }
  }

  void resetMatch() {
    if (decision != Decision.undecided) {
      decision = Decision.undecided;
      notifyListeners();
    }
  }

  void slideUpdateAction(SlideRegion? slideRegion) async {
    try {
      await onSlideUpdate!(slideRegion);
    } catch (e) {}
    notifyListeners();
  }

  void superLike() {
    if (decision == Decision.undecided) {
      decision = Decision.superLike;
      try {
        superlikeAction?.call();
      } catch (e) {}
      notifyListeners();
    }
  }
}

class _SwipeCardsState extends State<SwipeCards> {
  Key? _frontCard;
  SwipeItem? _currentItem;
  double _nextCardScale = 0.9;
  SlideRegion? slideRegion;

  //  Todo: ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤ Create Like Api ◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤

  String selectedOption = '';

  // Todo:

  SwipeCountResetModel? swipeCountResetModel;


  

  @override
  Widget build(BuildContext context) {
    print("-------${widget.matchEngine.count}");
    print(widget.matchEngine._swipeItems?.length);
    print(widget.matchEngine._swipeItems);

    return widget.matchEngine._swipeItems?.isEmpty == true
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Center(
                child: Lottie.asset(
                  kNoData,
                ),
              ),
              Center(
                  child: Text(
                AppLocalizations.of(context)?.no_data_found ?? "No Data Found!",
                style: kBoldTextStyle.copyWith(fontSize: 18, color: kRedDE),
              )),
            ],
          )
        : Stack(
            fit: widget.fillSpace == true ? StackFit.expand : StackFit.loose,
            children: <Widget>[
              if (widget.matchEngine.nextItem != null)
                DraggableCard(
                  isDraggable: false,
                  card: _buildBackCard(),
                  upSwipeAllowed: widget.upSwipeAllowed,
                  leftSwipeAllowed: widget.leftSwipeAllowed,
                  rightSwipeAllowed: widget.rightSwipeAllowed,
                  isBackCard: true,
                ),
              widget.matchEngine.currentItem != null
                  ? widget.matchEngine.count == context.read<DataController>().usersListModel?.data?.limit
                      ?
                      
                      
                      QuestionView(
                          onTap: () async {
                            await context
                                .read<DataController>()
                                .submitAnswer(context);
                          },
                          text: AppLocalizations.of(context)?.skip ?? "Skip",
                          onTap1: () async {
                            await callSwipeCount();
                          },
                        )
                      : 
                      
                      
                      DraggableCard(
                          card: _buildFrontCard(),
                          likeTag: widget.likeTag,
                          nopeTag: widget.nopeTag,
                          superLikeTag: widget.superLikeTag,
                          slideTo: _desiredSlideOutDirection(),
                          onSlideUpdate: _onSlideUpdate,
                          onSlideRegionUpdate: _onSlideRegion,
                          onSlideOutComplete: _onSlideOutComplete,
                          upSwipeAllowed: false,
                          //widget.upSwipeAllowed,
                          leftSwipeAllowed: widget.leftSwipeAllowed,
                          rightSwipeAllowed: widget.rightSwipeAllowed,
                          isBackCard: false,
                        )
                  : widget.matchEngine.count == context.read<DataController>().usersListModel?.data?.limit
                      ? QuestionView(
                          onTap: () async {
                            // widget.matchEngine.count ==
                            //     sp?.getInt(LocalConfig.swipeCount);

                            // context.read<FilterProvider>().clearAppliedFilter();
                            await context
                                .read<DataController>()
                                .submitAnswer(context);

                          },
                          onTap1: () async {
                            // context.read<FilterProvider>().clearAppliedFilter();
                            await callSwipeCount();
                          },
                          text: AppLocalizations.of(context)?.skip ?? 'Skip',
                        )
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // Center(
                            //   child: Lottie.asset(
                            //     kNoData,
                            //   ),
                            // ),
                            buildNoDataFoundLayout(),

                            Center(
                                child: Text(
                              "",
                              style: kBoldTextStyle.copyWith(
                                  fontSize: 18, color: kRedDE),
                            )),
                          ],
                        )
            ],
          );
  }

  Future<void> callSwipeCount() async {
    EasyLoading.show();
    Map<String, dynamic> jsonData = {};
    await apiProvider.callSwipeCountReset(jsonData).then((response) {
      EasyLoading.dismiss();
      if (response.success == true) {
        swipeCountResetModel = response;
        context.read<MatchEngine>().questionAnswerList.clear();
       widget.matchEngine.count = 0;
        Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(
              builder: (context) =>
              const BottomBarScreen(),
            ),
                (route) => false);

        setState(() {});
      } else {
        Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(
              builder: (context) =>
              const BottomBarScreen(),
            ),
                (route) => false);
        log('Something Went Wrong...');
      }
    }).onError((error, stackTrace) {
      EasyLoading.dismiss();
    });
  }

  @override
  void didUpdateWidget(SwipeCards oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.matchEngine != oldWidget.matchEngine) {
      oldWidget.matchEngine.removeListener(_onMatchEngineChange);
      widget.matchEngine.addListener(_onMatchEngineChange);
    }
    if (_currentItem != null) {
      _currentItem!.removeListener(_onMatchChange);
    }
    _currentItem = widget.matchEngine.currentItem;
    if (_currentItem != null) {
      _currentItem!.addListener(_onMatchChange);
    }
  }

  @override
  void dispose() {
    if (_currentItem != null) {
      _currentItem!.removeListener(_onMatchChange);
    }
    widget.matchEngine.removeListener(_onMatchEngineChange);
    super.dispose();
  }

  @override
  void initState() {
    widget.matchEngine.addListener(_onMatchEngineChange);
    _currentItem = widget.matchEngine.currentItem;
    if (_currentItem != null) {
      _currentItem!.addListener(_onMatchChange);
    }
    int? currentItemIndex = widget.matchEngine._currentItemIndex;
    if (currentItemIndex != null) {
      _frontCard = Key(currentItemIndex.toString());
    }



    super.initState();
  }

  Widget _buildBackCard() {
    return Transform(
      transform: Matrix4.identity()..scale(_nextCardScale, _nextCardScale),
      alignment: Alignment.center,
      child: ProfileCard(
        child: widget.itemBuilder(context, widget.matchEngine._nextItemIndex!),
      ),
    );
  }

  Widget _buildFrontCard() {
    return ProfileCard(
      key: _frontCard,
      child: widget.itemBuilder(context, widget.matchEngine._currentItemIndex!),
    );
  }

  SlideDirection? _desiredSlideOutDirection() {
    switch (widget.matchEngine.currentItem!.decision) {
      case Decision.nope:
        return SlideDirection.left;
      case Decision.like:
        return SlideDirection.right;
      case Decision.superLike:
        return SlideDirection.up;
      default:
        return null;
    }
  }

  void _onMatchChange() {
    setState(() {
      //match has been changed
    });
  }

  void _onMatchEngineChange() {
    setState(() {
      if (_currentItem != null) {
        _currentItem!.removeListener(_onMatchChange);
      }
      _currentItem = widget.matchEngine.currentItem;
      if (_currentItem != null) {
        _currentItem!.addListener(_onMatchChange);
      }
      _frontCard = Key(widget.matchEngine._currentItemIndex.toString());
    });

    
  }

  void _onSlideOutComplete(SlideDirection? direction) {
    SwipeItem? currentMatch = widget.matchEngine.currentItem;
    switch (direction) {
      case SlideDirection.left:
        currentMatch?.nope();
        break;
      case SlideDirection.right:
        currentMatch?.like();
        break;
      case SlideDirection.up:
        currentMatch?.superLike();
        break;
      case null:
        break;
    }

    if (widget.matchEngine._nextItemIndex! <
        widget.matchEngine._swipeItems!.length) {
      widget.itemChanged?.call(
          widget.matchEngine.nextItem!, widget.matchEngine._nextItemIndex!);
    }

    widget.matchEngine.cycleMatch();

    if (widget.matchEngine.currentItem == null) {
      widget.onStackFinished();
    }
  }

  void _onSlideRegion(SlideRegion? region) {
    setState(() {
      slideRegion = region;
      SwipeItem? currentMatch = widget.matchEngine.currentItem;
      if (currentMatch != null && currentMatch.onSlideUpdate != null) {
        currentMatch.onSlideUpdate!(region);
      }
    });
  }

  void _onSlideUpdate(double distance) {
    setState(() {
      _nextCardScale = 0.9 + (0.1 * (distance / 100.0)).clamp(0.0, 0.1);
    });
  }
}
