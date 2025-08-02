import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseInitializer {
  static Future<void> init() async {
    await Supabase.initialize(
      url: "AppDetails.supaBaseUrl",
      anonKey: "AppDetails.supaBaseAnonKey",
      authOptions: const FlutterAuthClientOptions(
        authFlowType: AuthFlowType.pkce,
      ),
    );
  }
}
