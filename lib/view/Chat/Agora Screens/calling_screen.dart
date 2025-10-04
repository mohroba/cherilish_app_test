// ignore_for_file: use_build_context_synchronously, must_be_immutable

import 'dart:developer';


import 'package:agora_rtc_engine/agora_rtc_engine.dart';
import 'package:cherlish/Netowork%20Service/local_service/local_config.dart';
import 'package:cherlish/main.dart';
import 'package:cherlish/view/Chat/Agora%20Screens/sendNotification.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:wakelock_plus/wakelock_plus.dart';



class CallingScreen extends StatefulWidget {
  final String? remoteUserToken;
final String callType;
  String? sessionId;
  final String remoteUserImage;
  final String callerImage;
  CallingScreen({
    super.key,
    this.remoteUserToken,
required this.callType,
    this.sessionId,
   required this.remoteUserImage,
   required this.callerImage,

  });

  @override
  State<CallingScreen> createState() => _CallingScreenState();
}

class _CallingScreenState extends State<CallingScreen>
    with TickerProviderStateMixin {
  RtcEngine? agoraEngine;
  bool _isJoined = false, _mute = false, _isUserJoined = false,_video = false;
  int? _remoteUid; // uid of the remote user
  int uid = 0;
  String agoraAppId = 'fab898131ad14d55b4252c59c37acf8e';
  String channelName = 'test';
  int levelClock = 0;
  Duration? clockTimer;
  String callTimer = '';
  bool isSessionCompleted = false;
  @override
  void initState() {
    super.initState();
log('AGORA TOKEN:- ${widget.sessionId}');
log('CALLER FCM TOKEN:- ${widget.remoteUserToken}');
    Future.microtask(() async {
      final isWakeLock = await WakelockPlus.enabled;
      if (!isWakeLock) {
        await WakelockPlus.enable();
      }
      // levelClock = widget.callingTime ?? 0;
      await setupVideoSDKEngine();
    });
    // final time = DateTime.parse(widget.endTime ?? "");

    // final diff = time.difference(DateTime.now()).inSeconds;
    // Future.delayed(Duration(seconds: diff), () async {
    //   setState(() {
    //     isSessionCompleted = true;
    //   });
    //   // await context.read<SessionProvider>().completeSessionApi(
    //   //     context: context, sessionId: widget.sessionId ?? "");
    //   leave();
    // });
  }

  Future<void> setupVideoSDKEngine() async {

    log("message0 ${widget.sessionId}");
    log("message0 ${widget.remoteUserToken}");
    // retrieve or request camera and microphone permissions
    await [Permission.microphone, Permission.camera].request();
    //create an instance of the Agora engine
    log("message1");
    agoraEngine = createAgoraRtcEngine();
    log("message2");
    await agoraEngine?.initialize( RtcEngineContext(appId:agoraAppId));
    log("message3");
    // Register the event handler

    agoraEngine?.registerEventHandler(
      RtcEngineEventHandler(
        onError: (err, msg) {
          log("message4  $msg $err");
        },
        onJoinChannelSuccess: (RtcConnection connection, int elapsed) {
          log("Local user uid:${connection.localUid} joined the channel");
          log("message5");
          if (mounted) {
            setState(() {
              _isJoined = true;
            });
          }
          log(_isJoined.toString());
        },
        onUserJoined: (RtcConnection connection, int remoteUid, int elapsed) {
          if (mounted) {
            setState(() {
              _isUserJoined = true;
              _remoteUid = remoteUid;
            });
          }
        },
        onUserOffline: (RtcConnection connection, int remoteUid,
            UserOfflineReasonType reason) {
          log("message7");

          setState(() {
            _isUserJoined = false;
            _remoteUid = null;
          });
          // agoraEngine?.leaveChannel();
          // Navigator.pop(context);
          // leave();
        },
        onLeaveChannel: (connection, stats) {
          log('CAHNNEL LEAVE');
        },

      ),
    );
    log("message8");
if(widget.callType == 'Video'){
  await agoraEngine?.enableVideo();
}

    join();
    log("message9");

    log("message10");
  }

  void join() async {
    // await fcmToken.sendNotification();
    if(widget.callType == 'Video'){
      await agoraEngine?.startPreview();
    }

    print('tokenA');
    // Set channel options including the client role and channel profile
    ChannelMediaOptions options = const ChannelMediaOptions(
      clientRoleType: ClientRoleType.clientRoleBroadcaster,
      channelProfile: ChannelProfileType.channelProfileCommunication,
    );
    print('tokenA');

    log("agoraChannelName");

    log("context.read<AuthProvider>().tokenModal?.data?.tokenA");

    await agoraEngine?.joinChannel(
      token: widget.sessionId!, // token:
      channelId:channelName,
      options: options,
      uid: uid,
    );
  }

  @override
  void dispose() {
    agoraEngine?.leaveChannel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          Expanded(
            child: Stack(
              alignment: Alignment.bottomRight,
              children: [
                Center(child: _remoteVideo()),
                Visibility(
                  // visible: _isJoined,
                  child: Container(
                    margin: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 10),
                    height: 150,
                    width: 100,
                    decoration: BoxDecoration(border: Border.all()),
                    child: Center(
                      child: _localPreview(),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 80,
            child: Row(
              children: <Widget>[
                Expanded(
                  child: InkWell(
                    onTap:
                    _isJoined ? () => {leave()} : () => {join()},
                    child: !_isJoined
                        ? const Icon(
                      Icons.call,
                      color: Colors.white,
                    )
                        : const Icon(
                      Icons.call_end,
                      color: Colors.red,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: InkWell(
                      onTap: _isJoined
                          ? () => {agoraEngine?.switchCamera()}
                          : null,
                      child: _buttons(Icons.flip_camera_ios)),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: InkWell(
                      onTap: () async {
                        if (_isJoined) {
                          setState(() {
                            _mute = !_mute;
                          });
                          if (_mute) {
                            await agoraEngine?.enableLocalAudio(false);
                          } else {
                            await agoraEngine?.enableLocalAudio(true);
                          }
                        }
                      },
                      child: _buttons(Icons.mic_off, _mute)),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: InkWell(
                      onTap: () async {
                        if (_isJoined) {
                          setState(() {
                            _video = !_video;
                          });
                          if (_video) {
                            await agoraEngine?.enableLocalVideo(false);
                          } else {
                            await agoraEngine?.enableLocalVideo(true);
                          }
                        }
                      },
                      child: _buttons(Icons.videocam_off, _video)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buttons(IconData icon, [bool flag = false]) {
    return Container(
      alignment: Alignment.center,
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
          color: flag ? Colors.white : Colors.transparent,
          shape: BoxShape.circle),
      child: Icon(
        icon,
        color: flag ? Colors.black : Colors.white,
      ),
    );
  }

  void leave() async {
    log('LEAVE PRESS');
    // await WakelockPlus.disable();

      await fcmToken.sendNotification(
          cancel: _remoteUid == null ? "dismiss" : "cancel",
          agoraToken: widget.sessionId,
          fcmToken: widget.remoteUserToken,
          selfToken: sp?.getString(LocalConfig.fcmToken),
          callType: widget.callType);

    setState(() {
      _isJoined = false;
      _remoteUid = null;
      _mute = false;
      _video = false;
    });
    agoraEngine?.leaveChannel();
    if(  _isUserJoined  == true){
      Navigator.of(context).pop();
    }


  }

  Widget _localPreview() {
    if(widget.callType == 'Video'){
      if (_isJoined) {
        return AgoraVideoView(
          controller: VideoViewController(
            rtcEngine: agoraEngine!,
            canvas: const VideoCanvas(
                uid: 0
            ),

          ),
        );
      } else {
        return
          const Text(
            'Ringing...',
            style: TextStyle(color: Colors.white),
            textAlign: TextAlign.center,
          );
      }
    }else{
      if (_isJoined) {
        return const SizedBox.shrink();
      } else {
        return
          const Text(
            'Ringing...',
            style: TextStyle(color: Colors.white),
            textAlign: TextAlign.center,
          );
      }
    }

  }

  Widget _remoteVideo() {
    if(widget.callType == 'Video'){
      if (_remoteUid != null) {
        return AgoraVideoView(
          controller: VideoViewController.remote(
            rtcEngine: agoraEngine!,
            canvas: VideoCanvas(uid: _remoteUid),
            connection:  RtcConnection(channelId: channelName),
          ),
        );
      } else {
        return const Icon(
          Icons.person_2_outlined,
          color: Colors.white,
          size: 200,
        );
      }
    }else{
      if (_remoteUid != null) {
        return Container(height: MediaQuery.of(context).size.width * 0.70,width:  MediaQuery.of(context).size.width * 0.70,
            decoration:const BoxDecoration(shape: BoxShape.circle),
            clipBehavior: Clip.antiAliasWithSaveLayer,
            child: Image.network(sp?.getString(LocalConfig.callerImage) ??"",fit: BoxFit.cover,));
      } else {
        return Container(height: MediaQuery.of(context).size.width * 0.70,width:  MediaQuery.of(context).size.width * 0.70,
            decoration:const BoxDecoration(shape: BoxShape.circle),
            clipBehavior: Clip.antiAliasWithSaveLayer,
            child: Image.network(widget.remoteUserImage,fit: BoxFit.cover,));
      }
    }
  }
}
