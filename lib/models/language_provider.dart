import 'package:flutter/material.dart';

class LanguageProvider with ChangeNotifier {
  bool _isEnglish = true; // Mặc định là Tiếng Anh

  bool get isEnglish => _isEnglish;

  void toggleLanguage() {
    _isEnglish = !_isEnglish;
    notifyListeners(); // Thông báo cho toàn app để cập nhật UI
  }

  // Hàm tiện ích để lấy text theo ngôn ngữ hiện tại
  String getText(String vi, String en) => _isEnglish ? en : vi;
}