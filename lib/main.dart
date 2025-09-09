import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'pages/welcome_page.dart';


void main()async {
  await Supabase.initialize(
    url: "https://cipcliekrnsoqipkwjyz.supabase.co" ,
    anonKey:"eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImNpcGNsaWVrcm5zb3FpcGt3anl6Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTczOTQ5ODcsImV4cCI6MjA3Mjk3MDk4N30.kfFhV5l3dvmKGlvEMJf6mUFjL_fJHvTsVdLwhmMKuOA",
  ); 
  runApp(const MyApp());
}


class MyApp extends StatelessWidget { 
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "GenerHunter",
      debugShowCheckedModeBanner: false,
       theme: ThemeData.dark().copyWith(
  scaffoldBackgroundColor: Colors.black,
  colorScheme: ColorScheme.dark(
    primary: Colors.orange,
    secondary: Colors.orangeAccent,
  ),

      ),

      home:  const WelcomePage(), //NotePage(),
      );
  }
}



