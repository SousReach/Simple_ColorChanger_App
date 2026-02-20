import 'package:flutter/material.dart';

class FavoriteColorState extends ChangeNotifier {
  Color _favorite = const Color.fromARGB(255, 0, 0, 0);
  String _name = 'Blue';

  Color get favorite => _favorite;
  String get name => _name;

  void setFavorite(Color color, String name) {
    _favorite = color;
    _name = name;
    notifyListeners();
  }
}
