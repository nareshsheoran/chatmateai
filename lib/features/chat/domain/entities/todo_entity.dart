import 'package:chat_mate_ai/features/chat/data/models/todo_model.dart';

class ChatEntity {
  final String? id;
  final String title;
  final String description;

  ChatEntity({required this.title, required this.description, this.id});

  static List<ChatEntity> convertToEntity(List<Chat> chatList) {
    List<ChatEntity> todoEntity = chatList.map((Chat chat) {
      return ChatEntity(
        title: chat.title,
        id: chat.id,
        description: chat.description,
      );
    }).toList();
    return todoEntity;
  }

  static Chat convertToModel(ChatEntity chatEntity) {
    return Chat(
      title: chatEntity.title,
      description: chatEntity.description,
      id: chatEntity.id ?? DateTime.now().millisecond.toString(),
    );
  }
}
