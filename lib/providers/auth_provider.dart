import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';

class AuthProvider with ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  User? _user;

  String? _authError;

  User? get user => _user;

  String? get authError => _authError;

  Stream<User?> get userStream => _auth.authStateChanges();

  Map<String, dynamic>? _profile;
  bool _loadingProfile = false;

  AuthProvider() {
    _auth.authStateChanges().listen((user) {
      _user = user;

      if (user == null) {
        _profile = null;
        _authError = null;
      } else {
        _profile = null; // ✅ VERY IMPORTANT
      }

      notifyListeners();
    });
  }


  void _setError(String? message) {
    _authError = message;
    notifyListeners();
  }

  void clearError() {
    _authError = null;
    notifyListeners();
  }

  Future<void> signInWithEmailAndPassword(String email, String password) async {
    try {
      _setError(null);

      await _auth.signInWithEmailAndPassword(email: email, password: password);
    } on FirebaseAuthException catch (e) {
      switch (e.code) {
        case 'user-not-found':
          _setError('No user found for this email.');
          break;
        case 'wrong-password':
          _setError('Incorrect password.');
          break;
        case 'invalid-email':
          _setError('Invalid email address.');
          break;
        case 'invalid-credential':
          _setError('Invalid credentials.');
          break;
        default:
          _setError('Login failed. Please try again.');
      }
    }
  }

  Future<void> createUserWithProfile({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
  }) async {
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      final uid = credential.user?.uid;
      if (uid == null) throw Exception('User UID is null');

      await FirebaseDatabase.instance.ref().child('users').child(uid).set({
        'firstName': firstName,
        'lastName': lastName,
        'email': email,
        'createdAt': ServerValue.timestamp,
      });
    } catch (e, stack) {
      debugPrint('❌ createUserWithProfile ERROR: $e');
      debugPrintStack(stackTrace: stack);
      rethrow; // optional if you want the caller to handle
    }
  }

  Map<String, dynamic>? get profile => _profile;

  Future<void> loadUserProfile(String uid) async {
    if (_profile != null || _loadingProfile) return;

    _loadingProfile = true;

    final snapshot = await FirebaseDatabase.instance.ref('users/$uid').get();

    if (snapshot.exists) {
      _profile = Map<String, dynamic>.from(snapshot.value as Map);
    }

    _loadingProfile = false;
    notifyListeners();
  }

  Future<DataSnapshot> getUserProfile(String uid) async {
    return await FirebaseDatabase.instance.ref('users/$uid').get();
  }

  Future<void> createUserWithEmailAndPassword(
    String email,
    String password,
  ) async {
    try {
      _setError(null);

      final credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      final uid = credential.user?.uid;
      if (uid == null) throw Exception('User UID is null');
    } on FirebaseAuthException catch (e) {
      switch (e.code) {
        case 'email-already-in-use':
          _setError('Email already in use.');
          break;
        case 'weak-password':
          _setError('Password is too weak.');
          break;
        case 'invalid-email':
          _setError('Invalid email address.');
          break;
        default:
          _setError('Registration failed.');
      }
    }
  }

  Future<void> signOut() async {
    await _auth.signOut();
  }
}
