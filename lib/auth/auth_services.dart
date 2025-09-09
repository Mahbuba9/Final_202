//import 'package:gener_round/main.dart';
import 'package:supabase_flutter/supabase_flutter.dart';


class AuthServices {
  final _supabase = Supabase.instance.client;

  Future<AuthResponse> signInWithEmailPassword(
      String email, String password) async {
    return await _supabase.auth.signInWithPassword(
      email: email,
      password: password,
    );
  }

  Future<AuthResponse> signUpWithEmailPassword(
      String email, String password) async {
    return await _supabase.auth.signUp(
      email: email,
      password: password,
    );
  }

  Future<void> signOut() async {
    await _supabase.auth.signOut();
  }

  String? getCurrentUserEmail() {
    return _supabase.auth.currentUser?.email;
  }

  String? getCurrentUserUid() {
    return _supabase.auth.currentUser?.id;
  }
}
