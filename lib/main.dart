import 'package:chat_mate_ai/config/constant/app_details.dart';
import 'package:chat_mate_ai/core/platform/chat_data_source_factory.dart';
import 'package:chat_mate_ai/features/chat/data/data_sources/firebase_todo_data_source.dart';
import 'package:dio/dio.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'config/router/go_router.dart';
import 'core/utils/supabase_initializer.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await SupabaseInitializer.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final firebaseTodoDataSource = FirebaseChatDataSource();
    final todoDataSource = ChatDataSourceFactory.create();
    final Dio dio = Dio();

    return MultiBlocProvider(
      providers: [],
      child: MaterialApp.router(
        title: AppDetails.appName,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        routerConfig: router,
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
