import 'package:flutter/foundation.dart';
import '../models/user.dart';
import '../services/api_service.dart';

class UserProvider extends ChangeNotifier {
  final ApiService _apiService;

  bool _isDataLoaded = false;
  bool get isDataLoaded => _isDataLoaded;

  UserProvider({ApiService? apiService})
      : _apiService = apiService ?? ApiService();

  List<User> _users = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<User> get users => _users;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get hasError => _errorMessage != null;

  bool get isEmpty =>
      _users.isEmpty && !_isLoading && !hasError;

  List<User> filterUsers(List<User> users, String keyword) {
    final query = keyword.trim().toLowerCase();

    if (query.isEmpty) {
      return users;
    }

    return users.where((user) {
      return user.name.toLowerCase().contains(query) ||
          user.email.toLowerCase().contains(query);
    }).toList();
  }

  Future<void> fetchUsers({bool forceRefresh = false}) async {
    // Jika data sudah pernah dimuat dan tidak dipaksa refresh, gunakan data cache
    if (_isDataLoaded && !forceRefresh) {
      return;
    }

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _users = await _apiService.getUsers();
      _errorMessage = null;
      _isDataLoaded = true; // Tandai bahwa data berhasil dimuat
    } catch (e) {
      _errorMessage = e.toString();
      _users = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> refresh() async {
    await fetchUsers(forceRefresh: true);
  }

  @override
  void dispose() {
    _apiService.dispose();
    super.dispose();
  }
}