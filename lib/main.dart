import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:latihan_responsi/providers/amiibo_provider.dart';
import 'package:latihan_responsi/screens/main_navigation.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => AmiiboProvider(),
      child: MaterialApp(
        title: 'Nintendo Amiibo App',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.red,
          useMaterial3: true,
          scaffoldBackgroundColor: Colors.white,
          appBarTheme: const AppBarTheme(elevation: 0, centerTitle: true),
        ),
        home: MainNavigation(),
      ),
    );
  }
}
