import 'package:agora_rtc_engine/agora_rtc_engine.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

class VideoScreen extends StatefulWidget {
  @override
  State<VideoScreen> createState() => _VideoScreenState();
}

class _VideoScreenState extends State<VideoScreen> {
  late int _remoteUid = 0; // معرف المستخدم البعيد
  late RtcEngine _engine; // محرك Agora
  bool _isEngineInitialized = false; // حالة تهيئة المحرك

  @override
  void initState() {
    super.initState();
    initAgora(); // تهيئة Agora عند بدء تشغيل الواجهة
  }

  @override
  void dispose() {
    if (_isEngineInitialized) {
      _engine.leaveChannel(); // مغادرة القناة عند إيقاف التطبيق
      _engine.release(); // تحرير الموارد
    }
    super.dispose();
  }

  Future<void> initAgora() async {
    // طلب أذونات الميكروفون والكاميرا
    await [Permission.microphone, Permission.camera].request();

    // تهيئة المحرك
    _engine = createAgoraRtcEngine();
    await _engine.initialize(RtcEngineContext(appId: AgoraManager.appId));

    _engine.enableVideo(); // تفعيل الفيديو

    // تسجيل الأحداث
    _engine.registerEventHandler(
      RtcEngineEventHandler(
        onJoinChannelSuccess: (RtcConnection connection, int elapsed) {
          print('Local user ${connection.localUid} joined successfully');
        },
        onUserJoined: (RtcConnection connection, int uid, int elapsed) {
          print('Remote user $uid joined successfully');
          setState(() {
            _remoteUid = uid; // حفظ معرف المستخدم البعيد
            _isEngineInitialized = true;
          });
        },
        onUserOffline: (RtcConnection connection, int uid, UserOfflineReasonType reason) {
          print('Remote user $uid left call');
          setState(() {
            _remoteUid = 0; // إعادة تعيين المعرف البعيد
            _isEngineInitialized = false;
          });
          Navigator.of(context).pop(true); // العودة إلى الشاشة السابقة
        },
      ),
    );

    // الانضمام إلى القناة
    await _engine.joinChannel(
      token: AgoraManager.token,
      channelId: AgoraManager.channelName,
      uid: 0, // المعرف المحلي
      options: ChannelMediaOptions(),
    );
  }

  Widget _renderLocalPreview() {
    if (_isEngineInitialized) {
      return AgoraVideoView(
        controller: VideoViewController(
          rtcEngine: _engine,
          canvas: VideoCanvas(uid: 0), // الفيديو المحلي
        ),
      );
    } else {
      return const Center(child: Text('Initializing...'));
    }
  }

  Widget _renderRemoteVideo() {
    if (_remoteUid != 0) {
      return AgoraVideoView(
        controller: VideoViewController.remote(
          rtcEngine: _engine,
          canvas: VideoCanvas(uid: _remoteUid), // الفيديو البعيد
          connection: RtcConnection(channelId: AgoraManager.channelName),
        ),
      );
    } else {
      return const Text(
        'Calling …',
        textAlign: TextAlign.center,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Center(
            child: _renderRemoteVideo(), // عرض الفيديو البعيد
          ),
          SafeArea(
            child: Align(
              alignment: Alignment.bottomLeft,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(150.0),
                child: Container(
                  height: 150,
                  width: 150,
                  child: _renderLocalPreview(), // عرض الفيديو المحلي
                ),
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 25.0, right: 25),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.of(context).pop(true); // إنهاء المكالمة
                    },
                    icon: Icon(
                      Icons.call_end,
                      size: 44,
                      color: Colors.redAccent,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class AgoraManager {
  static String get appId {
    return "YOUR_APP_ID"; // أدخل هنا App ID الخاص بك
  }

  static String get token {
    return "YOUR_TOKEN"; // أدخل هنا التوكن الخاص بك
  }

  static String get channelName {
    return "channel1"; // اسم القناة
  }
}
