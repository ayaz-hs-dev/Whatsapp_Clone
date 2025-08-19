import 'package:wapp/features/call/domain/entities/call_entity.dart';

abstract class CallRepository {
  Future<void> makeCall(CallEntity call);
  Future<void> endCall(CallEntity call);
  Stream<List<CallEntity>> getUserCalling(String uid);
  Future<String> getCallChannelId(String uid);

  Future<void> updateCallHistoryStatus(CallEntity call);
  Future<void> saveCallHistory(CallEntity call);
  Stream<List<CallEntity>> getMyCallHistory(String uid);
}
