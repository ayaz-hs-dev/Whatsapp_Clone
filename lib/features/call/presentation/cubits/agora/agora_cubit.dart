// import 'dart:convert';
// import 'package:bloc/bloc.dart';
// import 'package:equatable/equatable.dart';
// import 'package:http/http.dart' as http;
// import 'package:agora_rtc_engine/agora_rtc_engine.dart';
// import 'package:wapp/features/app/const/agora_config_const.dart';

// part 'agora_state.dart';

// class AgoraCubit extends Cubit<AgoraState> {
//   static final AgoraCubit _instance = AgoraCubit._internal();
//   factory AgoraCubit() => _instance;
//   AgoraCubit._internal() : super(AgoraInitial());

//   int? _remoteUid;
//   bool _localUserJoined = false;
//   late RtcEngine _engine;

//   Future<void> initialize({
//     required String channelName,
//     required String tokenUrl,
//   }) async {
//     emit(AgoraInitial());

//     _engine = createAgoraRtcEngine();
//     await _engine.initialize(
//       const RtcEngineContext(
//         appId: AgoraConfig.appId,
//         channelProfile: ChannelProfileType.channelProfileCommunication,
//       ),
//     );

//     _engine.registerEventHandler(
//       RtcEngineEventHandler(
//         onJoinChannelSuccess: (connection, elapsed) {
//           print("Local user ${connection.localUid} joined");
//           _localUserJoined = true;
//           emit(AgoraJoined());
//         },
//         onUserJoined: (connection, remoteUid, elapsed) {
//           print("Remote user $remoteUid joined");
//           _remoteUid = remoteUid;
//           emit(AgoraJoined()); // Trigger UI refresh
//         },
//         onUserOffline: (connection, remoteUid, reason) {
//           _remoteUid = null;
//           emit(AgoraLeft());
//         },
//         onLeaveChannel: (connection, stats) {
//           _remoteUid = null;
//           emit(AgoraLeft());
//         },
//         onError: (err, msg) {
//           emit(AgoraError('Error $err: $msg'));
//         },
//       ),
//     );
//     await _engine.setClientRole(role: ClientRoleType.clientRoleBroadcaster);
//     await _engine.enableVideo();
//     await _engine.startPreview();

//     // Fetch token and join
//     final token = await fetchToken(tokenUrl);
//     await _engine.joinChannel(
//       token: token,
//       channelId: channelName,
//       options: const ChannelMediaOptions(
//         autoSubscribeVideo: true,
//         autoSubscribeAudio: true,
//         publishCameraTrack: true,
//         publishMicrophoneTrack: true,
//         clientRoleType: ClientRoleType.clientRoleBroadcaster,
//       ),
//       uid: 0,
//     );
//   }

//   Future<String> fetchToken(String url) async {
//     final res = await http.get(Uri.parse(url));
//     if (res.statusCode == 200) {
//       try {
//         final data = jsonDecode(res.body);
//         return data['token'];
//       } catch (_) {
//         return res.body;
//       }
//     } else {
//       throw Exception('Failed to fetch token');
//     }
//   }

//   Future<void> leaveChannel() async {
//     await _engine.leaveChannel();
//     await _engine.release();
//     emit(AgoraLeft());
//   }

//   RtcEngine? get engine => _engine;

//   get remoteUid => _remoteUid;
//   get locaUserJoined => _localUserJoined;
// }

// import 'package:agora_uikit/agora_uikit.dart';
// import 'package:bloc/bloc.dart';
// import 'package:equatable/equatable.dart';
// import 'package:wapp/features/app/const/agora_config_const.dart';

// part 'agora_state.dart';

// class AgoraCubit extends Cubit<AgoraState> {
//   static final AgoraCubit _instance = AgoraCubit._internal();
//   AgoraClient? _client;

//   factory AgoraCubit() => _instance;

//   AgoraCubit._internal() : super(AgoraInitial());

//   Future<void> initialize({String? tokenUrl, String? channelName}) async {
//     if (_client == null) {
//       _client = AgoraClient(
//         agoraConnectionData: AgoraConnectionData(
//           appId: AgoraConfig.agoraAppId,
//           channelName: channelName!,
//           tokenUrl: tokenUrl,
//         ),
//       );
//       await _client!.initialize();
//     }
//   }

//   Future<void> leaveChannel() async {
//     if (_client != null) {
//       await _client!.engine.leaveChannel();
//       await _client!.engine.release();
//       _client = null; // Reset the client
//     }
//   }

//   AgoraClient? get getAgoraClient => _client;
// }

// agora_cubit.dart
import 'dart:async';
import 'dart:convert';
import 'package:bloc/bloc.dart';
import 'package:http/http.dart' as http;
import 'package:permission_handler/permission_handler.dart';
import 'package:agora_rtc_engine/agora_rtc_engine.dart';
import 'package:wapp/features/app/const/agora_config_const.dart';
import 'agora_state.dart';

class AgoraCubit extends Cubit<AgoraState> {
  RtcEngine? _engine;
  int? _remoteUid;
  bool _localUserJoined = false;

  AgoraCubit() : super(AgoraInitial());

  Future<void> initAgora() async {
    try {
      await [Permission.microphone, Permission.camera].request();

      _engine = createAgoraRtcEngine();
      await _engine!.initialize(
        const RtcEngineContext(
          appId: AgoraConfig.appId,
          channelProfile: ChannelProfileType.channelProfileLiveBroadcasting,
        ),
      );

      _engine!.registerEventHandler(
        RtcEngineEventHandler(
          onJoinChannelSuccess: (RtcConnection connection, int elapsed) {
            _localUserJoined = true;
            emit(AgoraJoined());
          },
          onUserJoined: (RtcConnection connection, int remoteUid, int elapsed) {
            _remoteUid = remoteUid;
            emit(AgoraRemoteJoined(remoteUid));
          },
          onUserOffline:
              (
                RtcConnection connection,
                int remoteUid,
                UserOfflineReasonType reason,
              ) {
                _remoteUid = null;
                emit(AgoraRemoteLeft(remoteUid));
              },
          onError: (err, msg) {
            emit(AgoraError(msg));
          },
        ),
      );

      await _engine!.setClientRole(role: ClientRoleType.clientRoleBroadcaster);
      await _engine!.enableVideo();
      await _engine!.startPreview();
    } catch (e) {
      emit(AgoraError(e.toString()));
    }
  }

  Future<String> _fetchToken(String channelName, int uid) async {
    final response = await http.get(
      Uri.parse('http://192.168.1.20:3000/rtc/$channelName/publisher/$uid'),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return data['token'];
    } else {
      throw Exception('Failed to fetch token');
    }
  }

  // Future<void> joinChannel() async {
  //   emit(AgoraLoading());
  //   try {
  //     String token = await _fetchToken(AgoraConfig.channel, 0);
  //     await _engine.joinChannel(
  //       token: token,
  //       channelId: AgoraConfig.channel,
  //       uid: 0,
  //       options: const ChannelMediaOptions(),
  //     );
  //   } catch (e) {
  //     emit(AgoraError(message: e.toString()));
  //   }
  // }

  Future<void> joinChannel(String channelName) async {
    if (_engine == null) await initAgora();
    emit(AgoraInitial());
    try {
      String token = await _fetchToken(channelName, 0);
      await _engine!.joinChannel(
        token: token,
        channelId: channelName,
        uid: 0,
        options: const ChannelMediaOptions(
          autoSubscribeVideo: true,
          autoSubscribeAudio: true,
          publishCameraTrack: true,
          publishMicrophoneTrack: true,
          clientRoleType: ClientRoleType.clientRoleBroadcaster,
        ),
      );
      emit(AgoraJoined());
    } catch (e) {
      emit(AgoraError(e.toString()));
    }
  }

  Future<void> leaveChannel() async {
    await _engine?.leaveChannel();
    emit(AgoraInitial());
  }

  RtcEngine? get engine => _engine;
  bool get localUserJoined => _localUserJoined;
  int? get remoteUid => _remoteUid;
}
