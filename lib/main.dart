import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'state/favorite_color_state.dart';
import 'pages/color_picker_page.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => FavoriteColorState(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Favorite Color App',
      theme: ThemeData(useMaterial3: true),
      home: const ColorPickerPage(),
    );
  }
}
