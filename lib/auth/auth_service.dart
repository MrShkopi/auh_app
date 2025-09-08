import 'package:supabase_flutter/supabase_flutter.dart';

class AuthService {
  final SupabaseClient _supabase = Supabase.instance.client;


  //sign in method
  Future<AuthResponse> signInWithEmailAndPassword(
    String email,
    String password,
  ) async {
    return await _supabase.auth.signInWithPassword(
      email: email,
      password: password,
    );
  }

  //sign up method
  Future<AuthResponse> signUpWithEmailAndPassword(
    String email,
    String password,
  ) async {
    return await _supabase.auth.signUp(password: password, email: email);
  }

  //sign out method
  Future<void> signOut() async {
    await _supabase.auth.signOut();
  }
  //get current user
  String? getCurrentUserEmail() {
    final  session = _supabase.auth.currentSession;
    final user = session?.user;
    return user?.email;
  } 
    
}
 