import 'package:flutter/material.dart';
import 'package:salah_gnazah/services/status.dart';

class History extends StatefulWidget {
  const History({super.key});

  @override
  State<History> createState() => _HistoryState();
}

class _HistoryState extends State<History> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("سجل الوفيات "), centerTitle: true),
      body: SafeArea(
        child: StreamBuilder(
          stream: Status().getGanazasLastMonth(),
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return Text("حدث خطاء اثناء تحميل البيانات");
            }
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator());
            }
            final ganazas = (snapshot.data?.docs ?? []) as List<dynamic>;
            if (ganazas.isEmpty) {
              return Center(child: Text("لا يوجد حالات وفاه حالياً"));
            }
            return ListView.builder(
              itemCount: ganazas.length,
              itemBuilder: (context, index) {
                var data = ganazas[index].data() as Map<String, dynamic>;
                return Card(
                  child: ListTile(
                    trailing: SizedBox(
                      width: 200,
                      height: 150,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  "اسم${(data["sex"] == "ذكر") ? " المرحوم " : " المرحومه "} : ${data["name"] ?? "غير موجود"}",
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 10),
                          Text("تاريخ الوفاه: ${data["date"] ?? "غير موجود"}"),
                        ],
                      ),
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
