import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseSignUpService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<String?> signUp({
    required String email,
    required String password,
    required String fullName,
    required String idNumber,
    required String role,
    String? course, // Nullable for non-students
  }) async {
    try {
      // Create user in Firebase Authentication
      UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      String userId = userCredential.user!.uid;

      // Prepare the user data
      Map<String, dynamic> userData = {
        'uid': userId,
        'fullName': fullName,
        'email': email,
        'role': role,
        'idNumber': idNumber,
        'createdAt': FieldValue.serverTimestamp(),
      };

      // Only add 'course' if the role is 'Student'
      if (role == 'Student' && course != null && course.isNotEmpty) {
        userData['course'] = course;
      }

      // Save to Firestore
      await _firestore.collection('users').doc(userId).set(userData);

      return null; // Return null on success
    } on FirebaseAuthException catch (e) {
      return e.message; // Return the Firebase error message
    } catch (e) {
      return 'An unexpected error occurred'; // General error message
    }
  }
}
