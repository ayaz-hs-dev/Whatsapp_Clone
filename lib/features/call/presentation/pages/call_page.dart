import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:agora_rtc_engine/agora_rtc_engine.dart';
import 'package:wapp/features/call/domain/entities/call_entity.dart';
import 'package:wapp/features/call/presentation/cubits/agora/agora_cubit.dart';
import 'package:wapp/features/call/presentation/cubits/agora/agora_state.dart';
import 'package:wapp/features/call/presentation/cubits/call/call_cubit.dart';

class CallPage extends StatefulWidget {
  final CallEntity callEntity;
  const CallPage({Key? key, required this.callEntity}) : super(key: key);

  @override
  State<CallPage> createState() => _CallPageState();
}

class _CallPageState extends State<CallPage> {
  @override
  Widget build(BuildContext context) {
    final agoraCubit = context.read<AgoraCubit>();

    return Scaffold(
      body: BlocBuilder<AgoraCubit, AgoraState>(
        builder: (context, state) {
          if (state is AgoraInitial) {
            return Center(
              child: ElevatedButton(
                onPressed: () =>
                    agoraCubit.joinChannel(widget.callEntity.callId!),
                child: const Text("Join Channel"),
              ),
            );
          }

          if (state is AgoraJoined || state is AgoraRemoteJoined) {
            return Stack(
              children: [
                Center(child: _remoteVideo(agoraCubit)),
                Align(
                  alignment: Alignment.topLeft,
                  child: SizedBox(
                    width: 100,
                    height: 150,
                    child: Center(
                      child: agoraCubit.localUserJoined
                          ? AgoraVideoView(
                              controller: VideoViewController(
                                rtcEngine: agoraCubit.engine!,
                                canvas: const VideoCanvas(uid: 0),
                              ),
                            )
                          : const CircularProgressIndicator(),
                    ),
                  ),
                ),
                Positioned(
                  bottom: 20,
                  left: 20,
                  child: ElevatedButton(
                    onPressed: () async {
                      await context.read<AgoraCubit>().leaveChannel().then((_) {
                        Navigator.pop(context);
                      });

                      await context.read<CallCubit>().updateCallHistoryStatus(
                        CallEntity(
                          callId: widget.callEntity.callId,
                          callerId: widget.callEntity.callerId,
                          receiverId: widget.callEntity.receiverId,
                          isCallDialed: false,
                          isMissed: true,
                        ),
                      );

                      await context.read<CallCubit>().endCall(
                        CallEntity(
                          callerId: widget.callEntity.callerId,
                          receiverId: widget.callEntity.receiverId,
                        ),
                      );
                    },
                    child: const Text("End Call"),
                  ),
                ),
              ],
            );
          }

          if (state is AgoraRemoteLeft) {
            Navigator.pop(context);
            return Center(child: Text("Remote user left: ${state.uid}"));
          }

          if (state is AgoraError) {
            return Center(child: Text("Error: ${state.message}"));
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _remoteVideo(AgoraCubit cubit) {
    if (cubit.remoteUid != null) {
      return AgoraVideoView(
        controller: VideoViewController.remote(
          rtcEngine: cubit.engine!,
          canvas: VideoCanvas(uid: cubit.remoteUid),
          connection: RtcConnection(channelId: widget.callEntity.callId!),
        ),
      );
    } else {
      return const Text(
        'Please wait for remote user to join',
        textAlign: TextAlign.center,
      );
    }
  }
}


// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:agora_rtc_engine/agora_rtc_engine.dart';
// import 'package:wapp/features/app/const/app_const.dart';
// import 'package:wapp/features/call/domain/entities/call_entity.dart';
// import 'package:wapp/features/call/presentation/cubits/agora/agora_cubit.dart';

// class CallPage extends StatefulWidget {
//   final CallEntity callEntity;
//   const CallPage({Key? key, required this.callEntity}) : super(key: key);

//   @override
//   State<CallPage> createState() => _CallPageState();
// }

// class _CallPageState extends State<CallPage> {
//   late final AgoraCubit _cubit;

//   @override
//   void initState() {
//     super.initState();
//     _cubit = context.read<AgoraCubit>();
//     _initCall();
//   }

//   Future<void> _initCall() async {
//     // final token = await AgoraCubit().fetchToken(widget.callEntity.callId!);
//     await _cubit.initialize(
//       channelName: widget.callEntity.callId!,
//       tokenUrl: '',
//     );
//   }

//   @override
//   void dispose() {
//     _cubit.leaveChannel();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Stack(
//         children: [
//           Center(child: _remoteVideo()),
//           Align(
//             alignment: Alignment.topLeft,
//             child: SizedBox(
//               width: 100,
//               height: 150,
//               child: Center(
//                 child: _cubit.locaUserJoined
//                     ? AgoraVideoView(
//                         controller: VideoViewController(
//                           rtcEngine: _cubit.engine!,
//                           canvas: const VideoCanvas(uid: 0),
//                         ),
//                       )
//                     : const CircularProgressIndicator(),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // Display remote user's video
//   Widget _remoteVideo() {
//     toast("Remote User ID: ${_cubit.remoteUid}${_cubit.locaUserJoined}");
//     if (_cubit.remoteUid != null) {
//       return AgoraVideoView(
//         controller: VideoViewController.remote(
//           rtcEngine: _cubit.engine!,
//           canvas: VideoCanvas(uid: _cubit.remoteUid),
//           connection: RtcConnection(channelId: widget.callEntity.callId!),
//         ),
//       );
//     } else {
//       return const Text(
//         'Please wait for remote user to join',
//         textAlign: TextAlign.center,
//       );
//     }
//   }
// }

// import 'package:agora_uikit/agora_uikit.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:wapp/features/app/theme/style.dart';
// import 'package:wapp/features/call/domain/entities/call_entity.dart';
// import 'package:wapp/features/call/presentation/cubits/agora/agora_cubit.dart';
// import 'package:wapp/features/call/presentation/cubits/call/call_cubit.dart';

// class CallPage extends StatefulWidget {
//   final CallEntity callEntity;
//   const CallPage({Key? key, required this.callEntity}) : super(key: key);

//   @override
//   State<CallPage> createState() => _CallPageState();
// }

// class _CallPageState extends State<CallPage> {
//   @override
//   void initState() {
//     BlocProvider.of<AgoraCubit>(context).initialize(
//       channelName: widget.callEntity.callId!,
//       tokenUrl:
//           "http://192.168.244.3:3000/get_token?channelName=${widget.callEntity.callId}",
//     );

//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final agoraProvider = BlocProvider.of<AgoraCubit>(context);

//     return Scaffold(
//       body: agoraProvider.getAgoraClient == null
//           ? const Center(child: CircularProgressIndicator(color: tabColor))
//           : SafeArea(
//               child: Stack(
//                 children: [
//                   AgoraVideoViewer(client: agoraProvider.getAgoraClient!),
//                   AgoraVideoButtons(
//                     client: agoraProvider.getAgoraClient!,
//                     disconnectButtonChild: IconButton(
//                       color: Colors.red,
//                       onPressed: () async {
//                         await agoraProvider.leaveChannel().then((value) {
//                           BlocProvider.of<CallCubit>(context).endCall(
//                             CallEntity(
//                               callerId: widget.callEntity.callerId,
//                               receiverId: widget.callEntity.receiverId,
//                             ),
//                           );
//                         });
//                         Navigator.pop(context);
//                       },
//                       icon: const Icon(Icons.call_end),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//     );
//   }
// }