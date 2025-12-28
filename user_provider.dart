import 'package:flutter/foundation.dart';
import 'auth_service.dart';
import 'models/user_model.dart';

class UserProvider with ChangeNotifier {
  final AuthService _authService = AuthService;
  
  UserModel? _currentUser;
  bool _isLoading = false;
  String? _errorMessage;

  // Getters
  UserModel? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get isAuthenticated => _currentUser != null;
  bool get isDriver => _currentUser?.role == UserRole.driver;
  bool get isCustomer => _currentUser?.role == UserRole.customer;

  // Initialize user provider
  Future<void> initialize() async {
    try {
      _isLoading = true;
      notifyListeners();

      final user = _authService.currentUser;
      if (user != null) {
        _currentUser = await _authService.getUserProfile(user.id);
      }
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Listen to auth state changes
  void listenToAuthChanges() {
    _authService.authStateChanges.listen((authState) async {
      if (authState.session != null) {
        final user = authState.session!.user;
        _currentUser = await _authService.getUserProfile(user.id);
      } else {
        _currentUser = null;
      }
      notifyListeners();
    });
  }

  // Update user profile
  Future<void> updateUserProfile({
    String? firstName,
    String? lastName,
    String? profileImageUrl,
    bool? isOnline,
    UserStatus? status,
  }) async {
    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      if (_currentUser == null) return;

      final updatedUser = await _authService.updateUserProfile(
        userId: _currentUser!.id,
        firstName: firstName,
        lastName: lastName,
        profileImageUrl: profileImageUrl,
        isOnline: isOnline,
        status: status,
      );

      _currentUser = updatedUser;
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Update online status
  Future<void> updateOnlineStatus(bool isOnline) async {
    try {
      if (_currentUser == null) return;

      await _authService.updateOnlineStatus(_currentUser!.id, isOnline);
      
      if (_currentUser != null) {
        _currentUser = _currentUser!.copyWith(isOnline: isOnline);
        notifyListeners();
      }
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
    }
  }

  // Sign out
  Future<void> signOut() async {
    try {
      _isLoading = true;
      notifyListeners();

      await _authService.signOut();
      _currentUser = null;
      _errorMessage = null;
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Clear error message
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
</content>