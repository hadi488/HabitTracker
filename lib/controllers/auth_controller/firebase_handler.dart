import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

final FirebaseAuth _auth = FirebaseAuth.instance;
final User? _firebaseUser = FirebaseAuth.instance.currentUser;

Future<void> signOut() async {
  try {
    await _auth.signOut();
    Get.snackbar("Success", "Signed out successfully");
  } catch (e) {
    Get.snackbar("Error", "Something went wrong during sign out");
  }
}

Future<User?> getCurrentUser() async {
  try {
    final user = await _auth.currentUser;
    if (user != null) {
      print("Current user: ${user.email}");
    } else {
      print("No user is currently signed in.");
    }
    return user;
  } catch (e) {
    print("Error fetching current user: $e");
    return null;
  }
}

Future<void> deleteAccount() async {
  try {
    await _firebaseUser?.delete();
  } on FirebaseAuthException catch (e) {
    if (e.code == 'requires-recent-login') {
      print(
        'The user must re-authenticate before this operation can be executed.',
      );
    } else {
      print('An error occurred while trying to delete the account: $e');
    }
  }
}

Future<User?> signUpwithEmail(String email, String password) async {
  try {
    final credential = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    return credential.user;

    // navigate to main app screen
    // Get.offAllNamed(mainRoute);
  } on FirebaseAuthException catch (e) {
    if (e.code == 'email-already-in-use') {
      Get.snackbar("Error", "Email already in use");
    } else if (e.code == 'weak-password') {
      Get.snackbar("Error", "Password too weak");
    } else if (e.code == 'invalid-email') {
      Get.snackbar("Error", "Invalid email format");
    } else {
      Get.snackbar("Error", e.message ?? "Signup failed");
    }
    return null;
  } catch (e) {
    Get.snackbar("Error", "Something went wrong");
    return null;
  }
}

Future<User?> signInWithEmail(String email, String password) async {
  try {
    final credential = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    Get.snackbar("Success", "Signed in successfully");
    return credential.user;
  } on FirebaseAuthException catch (e) {
    if (e.code == 'user-not-found') {
      Get.snackbar("Error", "No user found for that email");
    } else if (e.code == 'wrong-password') {
      Get.snackbar("Error", "Wrong password provided for that user");
    } else if (e.code == 'invalid-email') {
      Get.snackbar("Error", "Invalid email format");
    } else {
      Get.snackbar("Error", e.message ?? "Sign in failed");
    }
    return null;
  } catch (e) {
    Get.snackbar("Error", "Something went wrong");
    return null;
  }
}

Future<void> resetPassword(String email) async {
  try {
    await _auth.sendPasswordResetEmail(email: email);
    Get.snackbar("Success", "Password reset email sent");
  } on FirebaseAuthException catch (e) {
    if (e.code == 'user-not-found') {
      Get.snackbar("Error", "No user found for that email");
    } else if (e.code == 'invalid-email') {
      Get.snackbar("Error", "Invalid email format");
    } else {
      Get.snackbar("Error", e.message ?? "Password reset failed");
    }
  } catch (e) {
    Get.snackbar("Error", "Something went wrong");
  }
}
