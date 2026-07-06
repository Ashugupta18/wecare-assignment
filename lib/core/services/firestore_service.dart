import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  CollectionReference get appointments => firestore.collection('appointments');

  CollectionReference get users => firestore.collection('users');

  CollectionReference get locations => firestore.collection("locations");
}
