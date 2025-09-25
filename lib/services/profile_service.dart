import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class ProfileFormData {
  String fullName = '';
  String email = '';
  String favoriteCategory = 'Nature';
  String password = '';
  String confirmPassword = '';

  Map<String, dynamic> toJson() {
    return {
      'fullName': fullName,
      'email': email,
      'favoriteCategory': favoriteCategory,
      'password': password, // Note: In real app, never send plain passwords
      'confirmPassword': confirmPassword,
      'submittedAt': DateTime.now().toIso8601String(),
    };
  }
}

class ProfileService with ChangeNotifier {
  final ProfileFormData _formData = ProfileFormData();
  bool _isLoading = false;
  String _error = '';
  String _successMessage = '';
  Map<String, String> _validationErrors = {};

  // Getters
  ProfileFormData get formData => _formData;
  bool get isLoading => _isLoading;
  String get error => _error;
  String get successMessage => _successMessage;
  Map<String, String> get validationErrors => _validationErrors;

  // Form field updates
  void updateFullName(String value) {
    _formData.fullName = value;
    _clearValidationError('fullName');
    notifyListeners();
  }

  void updateEmail(String value) {
    _formData.email = value;
    _clearValidationError('email');
    notifyListeners();
  }

  void updateFavoriteCategory(String value) {
    _formData.favoriteCategory = value;
    notifyListeners();
  }

  void updatePassword(String value) {
    _formData.password = value;
    _clearValidationError('password');
    _clearValidationError('confirmPassword');
    notifyListeners();
  }

  void updateConfirmPassword(String value) {
    _formData.confirmPassword = value;
    _clearValidationError('confirmPassword');
    notifyListeners();
  }

  void _clearValidationError(String field) {
    if (_validationErrors.containsKey(field)) {
      _validationErrors.remove(field);
      notifyListeners();
    }
  }

  // Validation
  bool _validateForm() {
    _validationErrors.clear();

    // Full Name validation
    if (_formData.fullName.isEmpty) {
      _validationErrors['fullName'] = 'Full Name is required';
    } else if (_formData.fullName.length < 2) {
      _validationErrors['fullName'] = 'Full Name must be at least 2 characters';
    }

    // Email validation
    if (_formData.email.isEmpty) {
      _validationErrors['email'] = 'Email is required';
    } else if (!_isValidEmail(_formData.email)) {
      _validationErrors['email'] = 'Please enter a valid email address';
    }

    // Password validation
    if (_formData.password.isEmpty) {
      _validationErrors['password'] = 'Password is required';
    } else if (_formData.password.length < 6) {
      _validationErrors['password'] = 'Password must be at least 6 characters';
    }

    // Confirm Password validation
    if (_formData.confirmPassword.isEmpty) {
      _validationErrors['confirmPassword'] = 'Please confirm your password';
    } else if (_formData.password != _formData.confirmPassword) {
      _validationErrors['confirmPassword'] = 'Passwords do not match';
    }

    notifyListeners();
    return _validationErrors.isEmpty;
  }

  bool _isValidEmail(String email) {
    final emailRegex = RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
    return emailRegex.hasMatch(email);
  }

  // Form submission
  Future<void> submitForm() async {
    if (!_validateForm()) {
      return;
    }

    _isLoading = true;
    _error = '';
    _successMessage = '';
    notifyListeners();

    try {
      final response = await http.post(
        Uri.parse('https://jsonplaceholder.typicode.com/posts'),
        headers: {
          'Content-Type': 'application/json; charset=UTF-8',
        },
        body: json.encode(_formData.toJson()),
      );

      if (response.statusCode == 201) {
        final responseData = json.decode(response.body);
        final postId = responseData['id']?.toString() ?? 'Unknown';
        
        _successMessage = 'Profile submitted successfully! Post ID: $postId';
        _error = '';
        
        // Clear form after successful submission (optional)
        _resetForm();
      } else {
        _error = 'Failed to submit profile: ${response.statusCode}';
        _successMessage = '';
      }
    } catch (e) {
      _error = 'Error submitting profile: $e';
      _successMessage = '';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void _resetForm() {
    _formData.fullName = '';
    _formData.email = '';
    _formData.favoriteCategory = 'Nature';
    _formData.password = '';
    _formData.confirmPassword = '';
    _validationErrors.clear();
  }

  void clearMessages() {
    _error = '';
    _successMessage = '';
    notifyListeners();
  }
}