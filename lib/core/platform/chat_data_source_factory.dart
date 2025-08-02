import 'package:chat_mate_ai/features/chat/data/data_sources/chat_data_source.dart';
import 'package:chat_mate_ai/features/chat/data/data_sources/sqlite_data_source.dart';

class ChatDataSourceFactory {
  static ChatDataSource create() {
    // if (isPremium) {
    //   return FirebaseChatDataSource();
    // } else {
    //   return SqliteChatDataSource();
    // }
    return SqliteChatDataSource();
  }
}
