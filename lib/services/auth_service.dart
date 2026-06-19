import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthService {
  final _auth = FirebaseAuth.instance;
  final _db = FirebaseFirestore.instance;

  User? get currentUser => _auth.currentUser;
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  // ── Register email/password ──────────────────────────────────────────────
  Future<UserCredential> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final cred = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    await cred.user!.updateDisplayName(name);
    await _saveUserToFirestore(
      uid: cred.user!.uid,
      name: name,
      email: email,
      method: 'email',
    );
    return cred;
  }

  // ── Login email/password ─────────────────────────────────────────────────
  Future<UserCredential> login({
    required String email,
    required String password,
  }) async {
    return await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  // ── Google Sign-In ───────────────────────────────────────────────────────
  Future<UserCredential?> loginWithGoogle() async {
    UserCredential cred;

    if (kIsWeb) {
      // Di web, pakai signInWithPopup langsung dari Firebase
      final googleProvider = GoogleAuthProvider();
      cred = await _auth.signInWithPopup(googleProvider);
    } else {
      // Di mobile (Android/iOS), pakai package google_sign_in
      final googleUser = await GoogleSignIn().signIn();
      if (googleUser == null) return null;

      final googleAuth = await googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      cred = await _auth.signInWithCredential(credential);
    }

    // Simpan ke Firestore kalau user baru
    final userDoc = await _db.collection('users').doc(cred.user!.uid).get();
    if (!userDoc.exists) {
      await _saveUserToFirestore(
        uid: cred.user!.uid,
        name: cred.user!.displayName ?? 'User',
        email: cred.user!.email ?? '',
        method: 'google',
      );
    }

    return cred;
  }

  // ── Logout ───────────────────────────────────────────────────────────────
  Future<void> logout() async {
    await _auth.signOut();
  }

  // ── Helper ───────────────────────────────────────────────────────────────
  Future<void> _saveUserToFirestore({
    required String uid,
    required String name,
    required String email,
    required String method,
  }) async {
    await _db.collection('users').doc(uid).set({
      'name': name,
      'email': email,
      'loginMethod': method,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }
}