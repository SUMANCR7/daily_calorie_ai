

import 'package:cloud_firestore/cloud_firestore.dart';

class FoodDiaryDataSource {
  final FirebaseFirestore _firestore;

  FoodDiaryDataSource({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> _foodCollection(
      String uid,
      ) {
    return _firestore
        .collection('users')
        .doc(uid)
        .collection('food_entries');
  }

  Future<void> addFood({
    required String uid,
    required Map<String, dynamic> foodData,
})async{
    await _foodCollection(uid).add({
      ...foodData,
      'createAt' : FieldValue.serverTimestamp(),
    });
  }

}















