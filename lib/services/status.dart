import 'package:cloud_firestore/cloud_firestore.dart';

class Status {
  Stream<QuerySnapshot<Object?>> getMasgedStatus({required String marhomId}) {
    return FirebaseFirestore.instance
        .collection('marhoum')
        .doc(marhomId)
        .collection('masgedStatus')
        .snapshots();
  }

  addMasged({
    required String name,
    required String emamName,
    required String phoneNumber,
    bool isNotified = false,
  }) async {
    DocumentReference docRef = await FirebaseFirestore.instance
        .collection("masged")
        .add({
          "name": name,
          "emamName": emamName,
          "phoneNumber": phoneNumber,
          "isNotified": isNotified,
        });
    return docRef.id;
  }

  Stream getGanazasLastMonth() {
    return FirebaseFirestore.instance.collection("marhoum").snapshots();
  }
}
