import 'package:chat_mate_ai/features/chat/domain/entities/todo_entity.dart';

abstract class ChatRepository {
  Future<List<ChatEntity>> fetchChats();

  Future addChat(ChatEntity chatEntity);
  Future deleteChat(String id, int index);
  Future updateChat(String id, int index, ChatEntity chatEntity);
}
