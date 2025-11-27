import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/auth_model.dart';

class AuthService {
  static const String _userKey = 'current_user';
  static const String _usersKey = 'registered_users';

  Future<User?> login(String email, String password) async {
    await Future.delayed(Duration(seconds: 1)); // Simulate network delay
    
    final prefs = await SharedPreferences.getInstance();
    final usersJson = prefs.getString(_usersKey);
    
    if (usersJson != null) {
      final List<dynamic> usersList = json.decode(usersJson);
      
      for (var userData in usersList) {
        if (userData['email'] == email && userData['password'] == password) {
          final user = User(
            id: userData['id'],
            email: userData['email'],
            name: userData['name'],
            createdAt: DateTime.parse(userData['createdAt']),
          );
          
          await _saveCurrentUser(user);
          return user;
        }
      }
    }
    
    return null;
  }

  Future<User?> signup(String name, String email, String password) async {
    await Future.delayed(Duration(seconds: 1)); // Simulate network delay
    
    final prefs = await SharedPreferences.getInstance();
    final usersJson = prefs.getString(_usersKey);
    List<dynamic> usersList = [];
    
    if (usersJson != null) {
      usersList = json.decode(usersJson);
      
      // Check if email already exists
      for (var userData in usersList) {
        if (userData['email'] == email) {
          throw Exception('Email already registered');
        }
      }
    }
    
    final user = User(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      email: email,
      name: name,
      createdAt: DateTime.now(),
    );
    
    // Add new user to the list
    usersList.add({
      'id': user.id,
      'email': user.email,
      'name': user.name,
      'password': password,
      'createdAt': user.createdAt.toIso8601String(),
    });
    
    await prefs.setString(_usersKey, json.encode(usersList));
    await _saveCurrentUser(user);
    
    return user;
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_userKey);
  }

  Future<User?> getCurrentUser() async {
    final prefs = await SharedPreferences.getInstance();
    final userJson = prefs.getString(_userKey);
    
    if (userJson != null) {
      final userData = json.decode(userJson);
      return User.fromJson(userData);
    }
    
    return null;
  }

  Future<void> _saveCurrentUser(User user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_userKey, json.encode(user.toJson()));
  }
}