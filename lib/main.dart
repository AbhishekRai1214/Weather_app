import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather_app/Home.dart';
import 'package:weather_app/theme.dart';
import 'package:weather_app/theme_provider.dart';

void main(){
  runApp( 
    ChangeNotifierProvider(
      create: (context)=>ThemeProvider(),
      child: const Myapp(),
    ),
  );
}
class Myapp extends StatelessWidget {
  const Myapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Home(),
      theme: Provider.of<ThemeProvider> (context).themeData,
    );
  }
}

