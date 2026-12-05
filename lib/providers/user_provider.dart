import 'package:flutter/material.dart';

import '../models/user.dart';
import '../services/api_service.dart';

class UserProvider extends ChangeNotifier {
  final ApiService _apiService;

  UserProvider(this._apiService);

  List<User> _users = [];
  bool _isLoading = false;
  String? _error;
  bool _isDataLoaded = false;

  List<User> get users => _users;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> fetchUsers({bool forceRefresh = false}) async {
    // Jika data sudah tersedia, tidak perlu fetch ulang.
    if (_isDataLoaded && !forceRefresh) {
      return;
    }

    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _users = await _apiService.getUsers();
      _isDataLoaded = true;
    } catch (e) {
      _error = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }
}
