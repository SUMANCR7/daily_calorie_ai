import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreUserDataSource {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> saveUserProfile({
    required String uid,
    required String fullName,
    required String email,
  }) async {
    await _firestore.collection('users').doc(uid).set({
      'uid': uid,
      'fullName': fullName,
      'email': email,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  // Create profile for an existing user
  Future<void> createProfileForExistingUser({
    required String uid,
    required String fullName,
    required String email,
  }) async {
    await _firestore.collection('users').doc(uid).set({
      'uid': uid,
      'fullName': fullName,
      'email': email,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Future<Map<String, dynamic>?> getUserProfile({required String uid}) async {
    final document = await _firestore.collection('users').doc(uid).get();

    if (!document.exists) {
      return null;
    }

    return document.data();
  }

  // Update user profile
Future<void> updateUserProfile({
    required String uid,
   required String fullName,
})async{
    await _firestore.collection('users')
        .doc(uid)
        .update({
      'fullName' : fullName,
    });
}

// Update profile photo
Future<void> updateProfilePhoto({
    required String uid,
  required String photoUral,
})async{
    await _firestore
        .collection('users')
        .doc(uid)
        .update({
      'photoUrl' : photoUral,
    });
}

// Remove profile photo
Future<void> removeProfilePhoto({
    required String uid,
})async{
    await _firestore
        .collection('users')
        .doc(uid)
        .update({
      'photoUrl' : FieldValue.delete(),
    });
}


  // Save personalized calorie goal
  Future<void> saveCalorieGoal({
    required String uid,
    required int age,
    required String gender,
    required double heightCm,
    required double weightKg,
    required String activityLevel,
    required String goal,
    required int dailyCalorieTarget,
  }) async {
    await _firestore
        .collection('users')
        .doc(uid)
        .set({
      'age': age,
      'gender': gender,
      'heightCm': heightCm,
      'weightKg': weightKg,
      'activityLevel': activityLevel,
      'goal': goal,
      'dailyCalorieTarget': dailyCalorieTarget,
      'calorieGoalUpdatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }


}



















