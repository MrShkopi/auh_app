import 'package:auh_app/auth/auth_gate.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';


void main() async {
  await Supabase.initialize(
    anonKey:
        "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InhxYWdybWhsc2JwZm9yamxrbXR3Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTcwNjU1NjEsImV4cCI6MjA3MjY0MTU2MX0.wDpQGe7S-aRotdGSngYCN7CJrNynigNVeyqtFrTeTNE",
    url: "https://xqagrmhlsbpforjlkmtw.supabase.co",
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.f
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: AuthGate());
  }
  
}
