import 'package:flutter/material.dart';

class AppState extends ChangeNotifier {
  static final AppState _singleton = AppState._internal();
  AppState._internal();
  factory AppState() => _singleton;

  ThemeMode? themeChoisi;
  bool estconnecte = false;

  //notifier les widgets abonnes a notre instance
  void update(VoidCallback callback){
    callback();
    notifyListeners(); //rebuilde toute les pages de l'appli abonnees
  }
  
}