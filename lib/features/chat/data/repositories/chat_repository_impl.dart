import 'package:chat_mate_ai/features/chat/data/data_sources/chat_data_source.dart';
import 'package:chat_mate_ai/features/chat/data/models/todo_model.dart';
import 'package:chat_mate_ai/features/chat/domain/entities/todo_entity.dart';
import 'package:chat_mate_ai/features/chat/domain/repositories/chat_repository.dart';

class ChatRepositoryImpl implements ChatRepository {
  final ChatDataSource dataSource;

  ChatRepositoryImpl(this.dataSource);

  @override
  Future<dynamic> addChat(ChatEntity todoEntity) {
    Chat todo = ChatEntity.convertToModel(todoEntity);

    return dataSource.addChat(todo);
  }

  @override
  Future<List<ChatEntity>> fetchChats() async {
    List<Chat> chatList = [];
    chatList = await dataSource.fetchChats();

    List<ChatEntity> todoEntity = ChatEntity.convertToEntity(chatList);
    return todoEntity;
  }

  @override
  Future deleteChat(String id, int index) async {
    await dataSource.deleteChat(id, index);
  }

  @override
  Future<void> updateChat(String id, int index, ChatEntity chatEntity) async {
    Chat todo = ChatEntity.convertToModel(chatEntity);
    await dataSource.updateChat(id, index, todo);
  }
}
