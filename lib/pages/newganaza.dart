import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:salah_gnazah/services/firebasefirestore.dart';

class ImamJanazaPage extends StatelessWidget {
  final String masgedId;

  ImamJanazaPage({required this.masgedId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("الجنائز في المسجد")),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance.collection("marhoum").snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return Center(child: Text("لا يوجد جنائز حالياً"));
          }

          return ListView(
            padding: EdgeInsets.all(12),
            children: snapshot.data!.docs.map((marhoumDoc) {
              return StreamBuilder<DocumentSnapshot>(
                stream: marhoumDoc.reference
                    .collection("masgedStatus")
                    .doc(masgedId)
                    .snapshots(),
                builder: (context, subsnapshot) {
                  if (!subsnapshot.hasData || !subsnapshot.data!.exists) {
                    return SizedBox.shrink(); // مفيش مسجد بالـ id ده
                  }

                  final data =
                      subsnapshot.data!.data() as Map<String, dynamic>?;

                  if (data == null || data["isNotified"] == true) {
                    return SizedBox.shrink(); // متعلم عليه إشعار قبل كده
                  }

                  return Container(
                    margin: EdgeInsets.only(bottom: 12),
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.2),
                          blurRadius: 8,
                          spreadRadius: 2,
                          offset: Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          "اسم المرحوم: ${marhoumDoc["name"]}",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text("الجنس: ${marhoumDoc["sex"]}"),
                        Text("المسجد: ${marhoumDoc["masgedm"]}"),
                        Text("الوقت: ${marhoumDoc["thetimeofpaey"]}"),
                        Text("هاتف: ${marhoumDoc["phonenumber"]}"),
                        SizedBox(height: 8),
                        Text("إمام المسجد: ${data["emamName"]}"),
                        Text("رقم الإمام: ${data["phoneNumber"]}"),
                        SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "متابعة الحالة",
                              style: TextStyle(fontSize: 16),
                            ),
                            Checkbox(
                              value: data["isNotified"] ?? false,
                              onChanged: (value) async {
                                await Firebasefirestoreservice()
                                    .updateIsNotified(
                                      marhoumId: marhoumDoc.id,
                                      masgedId: masgedId,
                                    );
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              );
            }).toList(),
          );
        },
      ),
    );
  }
}
