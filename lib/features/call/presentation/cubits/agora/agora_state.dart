// part of 'agora_cubit.dart';

// abstract class AgoraState extends Equatable {
//   const AgoraState();
// }

// class AgoraInitial extends AgoraState {
//   @override
//   List<Object> get props => [];
// }
// part of 'agora_cubit.dart';

// abstract class AgoraState extends Equatable {
//   const AgoraState();

//   @override
//   List<Object?> get props => [];
// }

// // Initial state before anything happens
// class AgoraInitial extends AgoraState {}

// // When the user successfully joins a channel
// class AgoraJoined extends AgoraState {}

// // When the user leaves the channel
// class AgoraLeft extends AgoraState {}

// // When an error occurs
// class AgoraError extends AgoraState {
//   final String message;
//   const AgoraError(this.message);

//   @override
//   List<Object?> get props => [message];
// }
// agora_state.dart

abstract class AgoraState {}

class AgoraInitial extends AgoraState {}

class AgoraJoined extends AgoraState {}

class AgoraRemoteJoined extends AgoraState {
  final int uid;
  AgoraRemoteJoined(this.uid);
}

class AgoraRemoteLeft extends AgoraState {
  final int uid;
  AgoraRemoteLeft(this.uid);
}

class AgoraError extends AgoraState {
  final String message;
  AgoraError(this.message);
}
