import 'package:chat_mate_ai/features/chat/data/models/todo_model.dart';

abstract class ChatDataSource {
  Future<List<Chat>> fetchChats();

  Future addChat(Chat chat);
  Future deleteChat(String id, int index);
  Future updateChat(String id, int index, Chat chat);
}
