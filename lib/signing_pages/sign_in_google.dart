import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class GoogleSignInController {

  static User? user = FirebaseAuth.instance.currentUser;

  static Future<User?> loginWithGoogle() async{
    final googleAccount = await GoogleSignIn().signIn();

    final gooogleAuth = await googleAccount?.authentication;

    final credential = GoogleAuthProvider.credential(
      accessToken: gooogleAuth?.accessToken,
      idToken: gooogleAuth?.idToken,
    );

    final userCredential = await FirebaseAuth.instance.signInWithCredential(credential,);

    return userCredential.user;
  }
}
