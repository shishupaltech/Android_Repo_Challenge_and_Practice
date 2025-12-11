import 'package:firebase_auth/firebase_auth.dart';
import 'firestore_service.dart';

class AuthServices {
  static final _auth = FirebaseAuth.instance;

  static User? get currentUser => _auth.currentUser;

  static Future<UserCredential> registerUser({
    required String email,
    required String password,
    required String name,
    required String imageUrl,
  }) async {
    final userCredential = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    final uid = userCredential.user!.uid;

    await FirestoreService.saveUserProfile(uid, {
      'uid': uid,
      'email': email,
      'name': name,
      'image': imageUrl,
      'bio': '',
      'followers': [],
      'following': [],
      'createdAt': DateTime.now().toIso8601String(),
    });

    return userCredential;
  }

  static Future<UserCredential> singIn(String email, String password) async {
    return await _auth.signInWithEmailAndPassword(email: email, password: password);
  }

  static Future<void> singOut() async {
    return await _auth.signOut();
  }

  static Stream<User?> get authStateChanges => _auth.authStateChanges();
}
