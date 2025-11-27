import 'package:flutter/material.dart';
import '../models/auth_model.dart';
import '../services/auth_service.dart';

class AuthController extends ChangeNotifier {
  final AuthService _authService = AuthService();
  AuthState _state = AuthState();

  AuthState get state => _state;
  bool get isAuthenticated => _state.isAuthenticated;
  bool get isLoading => _state.isLoading;
  User? get currentUser => _state.user;
  String? get error => _state.error;

  void _updateState(AuthState newState) {
    _state = newState;
    notifyListeners();
  }

  Future<bool> login(String email, String password) async {
    _updateState(_state.copyWith(isLoading: true, error: null));
    
    try {
      final user = await _authService.login(email, password);
      if (user != null) {
        _updateState(_state.copyWith(
          isLoading: false,
          isAuthenticated: true,
          user: user,
        ));
        return true;
      } else {
        _updateState(_state.copyWith(
          isLoading: false,
          error: 'Invalid email or password',
        ));
        return false;
      }
    } catch (e) {
      _updateState(_state.copyWith(
        isLoading: false,
        error: e.toString(),
      ));
      return false;
    }
  }

  Future<bool> signup(String name, String email, String password) async {
    _updateState(_state.copyWith(isLoading: true, error: null));
    
    try {
      final user = await _authService.signup(name, email, password);
      if (user != null) {
        _updateState(_state.copyWith(
          isLoading: false,
          isAuthenticated: true,
          user: user,
        ));
        return true;
      } else {
        _updateState(_state.copyWith(
          isLoading: false,
          error: 'Failed to create account',
        ));
        return false;
      }
    } catch (e) {
      _updateState(_state.copyWith(
        isLoading: false,
        error: e.toString(),
      ));
      return false;
    }
  }

  Future<void> logout() async {
    _updateState(_state.copyWith(isLoading: true));
    
    try {
      await _authService.logout();
      _updateState(AuthState());
    } catch (e) {
      _updateState(_state.copyWith(
        isLoading: false,
        error: e.toString(),
      ));
    }
  }

  Future<void> checkAuthStatus() async {
    _updateState(_state.copyWith(isLoading: true));
    
    try {
      final user = await _authService.getCurrentUser();
      if (user != null) {
        _updateState(_state.copyWith(
          isLoading: false,
          isAuthenticated: true,
          user: user,
        ));
      } else {
        _updateState(_state.copyWith(isLoading: false));
      }
    } catch (e) {
      _updateState(_state.copyWith(
        isLoading: false,
        error: e.toString(),
      ));
    }
  }

  void clearError() {
    _updateState(_state.copyWith(error: null));
  }
}