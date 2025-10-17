import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:salah_gnazah/services/status.dart';

class ProgressStatePage extends StatelessWidget {
  final String mid;
  const ProgressStatePage({super.key, required this.mid});

  @override
  Widget build(BuildContext context) {
    final Status status = Status();
    return Scaffold(
      appBar: AppBar(
        title: Text("المساجد المتاحة"),
        leading: IconButton(
          onPressed: () {},
          icon: (Icon(Icons.arrow_back, color: Colors.black)),
        ),
      ),

      body: StreamBuilder<QuerySnapshot>(
        stream: status.getMasgedStatus(marhomId: mid),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text("حصل خطأ في تحميل البيانات"));
          }
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          final masgedList = snapshot.data!.docs;
          if (masgedList.isEmpty) {
            return Center(child: Text("لا يوجد مساجد حالياً"));
          }
          return ListView.builder(
            itemCount: masgedList.length,
            itemBuilder: (context, index) {
              var data = masgedList[index].data() as Map<String, dynamic>;
              return Card(
                child: ListTile(
                  title: Text(data["masgedName"] ?? "بدون اسم"),
                  trailing: Column(
                    children: [
                      Text("امام المسجد : ${data["emamName"] ?? "غير محدد"}"),
                      SizedBox(height: 10),
                      Text("رقم الشيخ :${data["phoneNumber"] ?? "غير محدد"}"),
                    ],
                  ),
                  leading: data["isNotified"] == true
                      ? Icon(Icons.check_circle, color: Colors.green)
                      : Icon(Icons.pending, color: Colors.grey),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
