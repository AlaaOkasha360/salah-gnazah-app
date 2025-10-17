import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/services.dart'; // ⬅️ مهم لنسخ النص
import 'package:salah_gnazah/services/status.dart';

class MasgedListPage extends StatefulWidget {
  final String Mid;

  const MasgedListPage({super.key, required this.Mid});

  @override
  State<MasgedListPage> createState() => _MasgedListPageState();
}

class _MasgedListPageState extends State<MasgedListPage> {
  final Status status = Status();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("المساجد المتاحة"),
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back, color: Colors.black),
        ),
      ),

      body: StreamBuilder<QuerySnapshot>(
        stream: status.getMasgedStatus(marhomId: widget.Mid),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text("حصل خطأ في تحميل البيانات"));
          }
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final masgedList = snapshot.data!.docs;
          if (masgedList.isEmpty) {
            return const Center(child: Text("لا يوجد مساجد حالياً"));
          }

          return ListView.builder(
            itemCount: masgedList.length,
            itemBuilder: (context, index) {
              var data = masgedList[index].data() as Map<String, dynamic>;
              final phone = data["phoneNumber"] ?? "غير محدد";

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  leading: data["isNotified"] == true
                      ? const Icon(Icons.check_circle, color: Colors.green)
                      : const Icon(Icons.pending, color: Colors.grey),

                  title: Text(
                    data["masgedName"] ?? "بدون اسم",
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),

                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("إمام المسجد: ${data["emamName"] ?? "غير محدد"}"),
                      const SizedBox(height: 6),

                      // رقم الهاتف + زر النسخ
                      Row(
                        children: [
                          Expanded(child: Text("رقم الشيخ: $phone")),
                          IconButton(
                            icon: const Icon(Icons.copy, size: 18),
                            tooltip: "نسخ الرقم",
                            onPressed: () {
                              if (phone != "غير محدد") {
                                Clipboard.setData(ClipboardData(text: phone));
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text("تم نسخ رقم الشيخ بنجاح"),
                                    duration: Duration(seconds: 2),
                                  ),
                                );
                              }
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
