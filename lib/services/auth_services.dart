import 'package:firebase_auth/firebase_auth.dart';
import 'package:salah_gnazah/services/firebasefirestore.dart';

class AuthServices {
  Future<dynamic> login({
    required String email,
    required String password,
  }) async {
    try {
      UserCredential userCredentia = await FirebaseAuth.instance
          .signInWithEmailAndPassword(email: email, password: password);
      return {"Status": "done", "userCredentia": userCredentia};
    } catch (e) {
      return {"Status": "error", "eremsg": 'المستخدم غير موجود'};
    }
  }

  userSignin({
    String masgedId = "",
    required bool isuser,
    required String username,
    required String email,
    required String password,
  }) async {
    try {
      if (isuser) {
        UserCredential userCredential = await FirebaseAuth.instance
            .createUserWithEmailAndPassword(email: email, password: password);
        await userCredential.user!.updateDisplayName(username);
        await Firebasefirestoreservice().adduser(
          isuser: isuser,
          email: email,
          id: userCredential.user!.uid,
          name: username,
        );
      } else {
        UserCredential userCredential = await FirebaseAuth.instance
            .createUserWithEmailAndPassword(email: email, password: password);
        await userCredential.user!.updateDisplayName(username);
        await Firebasefirestoreservice().adduser(
          isuser: isuser,
          email: email,
          id: userCredential.user!.uid,
          name: username,
        );
      }
      return "done";
    } catch (e) {
      return "حدث خطاء ما ";
    }
  }
}
