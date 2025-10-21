import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:untitled/screens/phone_auth_screen.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: 'https://tuuuqffbxyqivupqqrgi.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InR1dXVxZmZieHlxaXZ1cHFxcmdpIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjA4MjAxMTIsImV4cCI6MjA3NjM5NjExMn0.g9-ZY5WFhSrrTJwSs5pDH43TsZhwweaM1YynIUqDWeE',
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: PhoneAuthScreen(),
    );
  }
}





