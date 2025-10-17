import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class Firebasefirestoreservice {
  adduser({
    String masgedId = "",
    required bool isuser,
    required String name,
    required String id,
    required String email,
  }) async {
    try {
      await FirebaseFirestore.instance.collection("users").doc(id).set({
        "masgedId": masgedId,
        "isuser": isuser,
        'username': name,
        'id': id,
        'email': email,
      });
    } catch (e) {
      print("Error");
    }
  }

  Future<void> updateIsNotified({
    required String marhoumId,
    required String masgedId,
  }) async {
    try {
      await FirebaseFirestore.instance
          .collection("marhoum")
          .doc(marhoumId)
          .collection("masgedStatus")
          .doc(masgedId)
          .update({"isNotified": true});
    } catch (e) {
      print("Error while updating isNotified: $e");
    }
  }

  final String serverKey = "YOUR_SERVER_KEY_HERE";

  Future<Map<String, String>> addJanaza({
    required String howAddTheGanaza,
    required String name,
    required String sex,
    required String masgedm,
    required dynamic thetimeofpaey,
    required String phonenumber,
  }) async {
    try {
      DocumentReference
      marhoumRef = await FirebaseFirestore.instance.collection("marhoum").add({
        "date":
            "${DateTime.now().year}-${DateTime.now().month}-${DateTime.now().day}",
        "name": name,
        "sex": sex,
        "masgedm": masgedm,
        "thetimeofpaey": thetimeofpaey,
        "phonenumber": phonenumber,
      });

      // 🔹 إعداد حالة المساجد
      QuerySnapshot masgedsnapshot = await FirebaseFirestore.instance
          .collection("masged")
          .get();
      for (var doc in masgedsnapshot.docs) {
        await marhoumRef.collection("masgedStatus").doc(doc.id).set({
          "masgedName": doc["name"],
          "isNotified": false,
          "emamName": doc["emamName"],
          "phoneNumber": doc["phoneNumber"],
        });
      }

      // 🔔 إرسال إشعار لكل الأجهزة (topic)
      await _sendNotificationToAllDevices(
        title: "🕌 صلاة جنازة جديدة",
        body:
            "تمت إضافة جنازة في مسجد $masgedm بعد صلاة $thetimeofpaey للمرحوم $name.",
      );

      return {"status": "done", "mid": marhoumRef.id};
    } catch (e) {
      print("Error adding Janaza: $e");
      return {"error": e.toString()};
    }
  }

  Future<void> _sendNotificationToAllDevices({
    required String title,
    required String body,
  }) async {
    const String postUrl = 'https://fcm.googleapis.com/fcm/send';

    final data = {
      "to": "/topics/all_users", // 🔥 كده الإشعار هيوصل لكل الأجهزة
      "notification": {"title": title, "body": body, "sound": "default"},
      "priority": "high",
    };

    await http.post(
      Uri.parse(postUrl),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'key=YOUR_SERVER_KEY_HERE', // 🔥 نفس المفتاح
      },
      body: jsonEncode(data),
    );
  }
}

// import 'package:cloud_firestore/cloud_firestore.dart';

// class Firebasefirestoreservice {
//   adduser({
//     String masgedId = "",
//     required bool isuser,
//     required String name,
//     required String id,
//     required String email,
//   }) async {
//     try {
//       await FirebaseFirestore.instance.collection("users").doc(id).set({
//         "masgedId": masgedId,
//         "isuser": isuser,
//         'username': name,
//         'id': id,
//         'email': email,
//       });
//     } catch (e) {
//       print("Error");
//     }
//   }

  // Future<Map<String, String>> addJanaza({
  //   required String howAddTheGanaza,
  //   required String name,
  //   required String sex,
  //   required String masgedm,
  //   required dynamic thetimeofpaey,
  //   required String phonenumber,
  // }) async {
  //   try {
  //     DocumentReference
  //     marhoumRef = await FirebaseFirestore.instance.collection("marhoum").add({
  //       "date":
  //           "${DateTime.now().year}-${DateTime.now().month}-${DateTime.now().day}",
  //       "name": name,
  //       "sex": sex,
  //       "masgedm": masgedm,
  //       "thetimeofpaey": thetimeofpaey,
  //       "phonenumber": phonenumber,
  //     });
  //     QuerySnapshot masgedsnapshot = await FirebaseFirestore.instance
  //         .collection("masged")
  //         .get();
  //     for (var doc in masgedsnapshot.docs) {
  //       await marhoumRef.collection("masgedStatus").doc(doc.id).set({
  //         "masgedName": doc["name"],
  //         "isNotified": false,
  //         "emamName": doc["emamName"],
  //         "phoneNumber": doc["phoneNumber"],
  //       });
  //     }
  //     return {"status": "done", "mid": marhoumRef.id};
  //   } catch (e) {
  //     return {"error": e.toString()};
  //   }
  // }

//   Future<void> updateIsNotified({
//     required String marhoumId,
//     required String masgedId,
//   }) async {
//     try {
//       await FirebaseFirestore.instance
//           .collection("marhoum")
//           .doc(marhoumId)
//           .collection("masgedStatus")
//           .doc(masgedId)
//           .update({"isNotified": true});
//     } catch (e) {
//       print("Error while updating isNotified: $e");
//     }
//   }
// }
