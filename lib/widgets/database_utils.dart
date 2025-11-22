import 'package:chatbox/models/user_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class DataBaseUtils {
  static CollectionReference<UserModel> getUserCollection() => FirebaseFirestore
      .instance
      .collection('users')
      .withConverter<UserModel>(
        fromFirestore: (snapshot, _) => UserModel.fromJson(snapshot.data()!),
        toFirestore: (userModel, _) => userModel.toJson(),
      );

  static Future<UserModel> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final credentials = await FirebaseAuth.instance
        .createUserWithEmailAndPassword(email: email, password: password);
    final user = UserModel(id: credentials.user!.uid, name: name, email: email);
    final usersCollection = getUserCollection();
    await usersCollection.doc(user.id).set(user);
    return user;
  }

  static Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    final credentials = await FirebaseAuth.instance.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    final firebaseUser = credentials.user;

    if (firebaseUser == null) {
      throw FirebaseAuthException(
        code: 'user-null',
        message: 'Cannot get user data',
      );
    }

    // Convert Firebase user to your UserModel
    return UserModel(id: firebaseUser.uid, email: firebaseUser.email ?? '');
  }

  // static Future<UserModel> login({
  //   required String email,
  //   required String password,
  // }) async {
  //   final credentials = await FirebaseAuth.instance.signInWithEmailAndPassword(
  //     email: email,
  //     password: password,
  //   );
  //   final usersCollection = getUserCollection();
  //   final docSnapShot = await usersCollection.doc(credentials.user!.uid).get();
  //   return docSnapShot.data()!;
  // }

  static Future<void> logout() {
    return FirebaseAuth.instance.signOut();
  }

  static Future<void> saveUserData(String id, Map<String, dynamic> data) async {
    await FirebaseFirestore.instance
        .collection('users')
        .doc(id)
        .set(data, SetOptions(merge: true));
  }
}
