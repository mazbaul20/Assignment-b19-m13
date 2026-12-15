import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<UserCredential> registerWithEmail({
    required String userName,
    required String email,
    required String password,
  }) async {
    final trimmedName = userName.trim();
    final trimmedEmail = email.trim();

    final credential = await _auth.createUserWithEmailAndPassword(
      email: trimmedEmail,
      password: password,
    );

    await credential.user?.updateDisplayName(trimmedName);

    if (credential.user != null) {
      await _firestore.collection('users').doc(credential.user!.uid).set({
        'uid': credential.user!.uid,
        'userName': trimmedName,
        'email': trimmedEmail,
        'createdAt': FieldValue.serverTimestamp(),
      });
    }

    return credential;
  }
}