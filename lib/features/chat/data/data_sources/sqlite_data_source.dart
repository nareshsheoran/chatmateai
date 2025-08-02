import 'package:chat_mate_ai/core/db_helper/local_db_helper.dart';
import 'package:chat_mate_ai/features/chat/data/data_sources/chat_data_source.dart';
import 'package:chat_mate_ai/features/chat/data/models/todo_model.dart';

class SqliteChatDataSource extends ChatDataSource {
  @override
  Future<void> addChat(Chat chat) async {
    final db = await DBHelper.database;
    await db.insert(DBHelper.tableName, chat.toMap());
  }

  @override
  Future<List<Chat>> fetchChats() async {
    final db = await DBHelper.database;
    final List<Map<String, dynamic>> maps = await db.query(DBHelper.tableName);
    return maps.map((map) => Chat.fromMap(map)).toList();
  }

  @override
  Future<void> deleteChat(String id, int index) async {
    final db = await DBHelper.database;
    await db.delete(DBHelper.tableName, where: 'id = ?', whereArgs: [id]);
  }

  @override
  Future<void> updateChat(String id, int index, Chat chat) async {
    final db = await DBHelper.database;
    await db.update(
      DBHelper.tableName,
      chat.toMap(),
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
