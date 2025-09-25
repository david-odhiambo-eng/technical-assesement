import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tectnical_assessment/services/pixabay_service.dart';
import 'package:tectnical_assessment/views/home/home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => PixabayService()..fetchTrendingImages(),
      child: MaterialApp(
        title: 'Pixabay Trendy',
        theme: ThemeData(
          primarySwatch: Colors.blue,
          useMaterial3: true,
        ),
        home: const HomePage(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}