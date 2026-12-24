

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

  Future<List<Map<String, dynamic>>> getFoodEntries({
    required String uid,
  }) async {
    final snapshot = await _foodCollection(uid)
        .orderBy('loggedAt', descending: true)
        .get();

    return snapshot.docs.map((doc) {
      return {
        'id': doc.id,
        ...doc.data(),
      };
    }).toList();
  }

  // Delete food
Future<void> deleteFood({
    required String uid,
  required String foodId,
})async{
    await _foodCollection(uid).doc(foodId).delete();
}

// Update Food
Future<void> updateFood({
    required String uid,
  required String foodId,
  required Map<String, dynamic> foodData,
})async{
    await _foodCollection(uid).doc(foodId).update(foodData);
}

}















