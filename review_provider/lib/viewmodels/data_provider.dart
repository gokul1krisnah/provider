import 'package:flutter/material.dart';

class DataProvider extends ChangeNotifier {
  bool _isLoading = false;

  List<String> _data = [];

  bool get isLoading => _isLoading;

  List<String> get data => _data;

  void updateData(String newData) async {
    _isLoading = true;
    notifyListeners();

    await Future.delayed(Duration(seconds: 2));

    _data.add(newData);
    _isLoading = false;
    notifyListeners();
  }
}
