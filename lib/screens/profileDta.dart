import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';


class AppUser {
  final String uid;
  final String name;
  final String email;
  final String photoURL;

  AppUser({required this.uid, required this.name, required this.email, required this.photoURL});

  factory AppUser.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return AppUser(
      uid: data['uid'] ?? '',
      name: data['name'] ?? '',
      email: data['email'] ?? '',
      photoURL: data['photoURL'] ?? '',
    );
  }
}

Future<AppUser?> fetchUserData() async {
  final user = FirebaseAuth.instance.currentUser;
  if (user == null) return null;

  final doc = await FirebaseFirestore.instance.collection('users').doc(user.uid).get();
  if (!doc.exists) return null;

  return AppUser.fromFirestore(doc);
}