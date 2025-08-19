import 'package:wapp/features/chat/domain/entities/message_entity.dart';
import 'package:wapp/features/chat/domain/repository/chat_repository.dart';

class GetMessagesUseCase {
  final ChatRepository repository;

  GetMessagesUseCase({required this.repository});

  Stream<List<MessageEntity>> call(MessageEntity message) {
    return repository.getMessages(message);
  }
}
