import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:salah_gnazah/pages/Progressstate.dart';
import 'package:salah_gnazah/services/firebasefirestore.dart';
import 'package:salah_gnazah/services/status.dart';

class AddJanazahPage extends StatefulWidget {
  const AddJanazahPage({super.key});

  @override
  State<AddJanazahPage> createState() => _AddJanazahPageState();
}

class _AddJanazahPageState extends State<AddJanazahPage> {
  Status status = Status();
  final _formKey = GlobalKey<FormState>();
  TextEditingController name = TextEditingController();
  TextEditingController phone = TextEditingController();
  TextEditingController masged = TextEditingController();
  TextEditingController thetimeofpaey = TextEditingController();
  String _gender = "";

  final List<String> prayers = ["الفجر", "الظهر", "العصر", "المغرب", "العشاء"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back),
        ),
        title: const Text("إضافة حالة وفاة"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: name,
                decoration: const InputDecoration(
                  labelText: "الاسم الثلاثي",
                  focusedBorder: UnderlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "الاسم مطلوب";
                  }
                  final words = value
                      .trim()
                      .split(' ')
                      .where((w) => w.isNotEmpty)
                      .toList();
                  if (words.length < 3) {
                    return "من فضلك أدخل الاسم ثلاثي على الأقل";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              /// النوع
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(
                  labelText: "النوع",
                  focusedBorder: UnderlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(value: "ذكر", child: Text("ذكر")),
                  DropdownMenuItem(value: "أنثى", child: Text("أنثى")),
                ],
                onChanged: (value) {
                  setState(() {
                    _gender = value!;
                  });
                },
                validator: (value) =>
                    value == null ? "من فضلك اختر النوع" : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: masged,
                decoration: InputDecoration(
                  label: Text("مسجد الخارجه "),
                  focusedBorder: UnderlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "المسجد مطلوب";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(
                  labelText: "موعد صلاة الجنازة",
                  focusedBorder: UnderlineInputBorder(),
                ),
                items: prayers
                    .map((p) => DropdownMenuItem(value: p, child: Text(p)))
                    .toList(),
                onChanged: (value) async {
                  setState(() {
                    thetimeofpaey.text = value!;
                  });
                },
                validator: (value) => value == null ? "اختر موعد الصلاة" : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: phone,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  labelText: "رقم الهاتف",
                  focusedBorder: UnderlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "رقم الهاتف مطلوب";
                  }
                  final regex = RegExp(r'^(010|011|012|015)[0-9]{8}$');
                  if (!regex.hasMatch(value)) {
                    return "أدخل رقم هاتف مصري صحيح";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    _formKey.currentState!.save();
                    var addganaza = await Firebasefirestoreservice().addJanaza(
                      howAddTheGanaza:
                          FirebaseAuth.instance.currentUser!.displayName ?? "",
                      name: name.text,
                      sex: _gender,
                      masgedm: masged.text,
                      thetimeofpaey: thetimeofpaey.text,
                      phonenumber: phone.text,
                    );
                    print(addganaza["status"]);
                    if (addganaza["status"] == "done") {
                      name.clear();
                      phone.clear();
                      masged.clear();
                      thetimeofpaey.clear();
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            "تم ارشال اشعار للشيوخ يمكنك متابعه الحاله من هنا ",
                          ),
                          backgroundColor: Colors.green,
                        ),
                      );
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => MasgedListPage(
                            Mid: addganaza['mid'] ?? "57Ms5rc1P7A8mhJ861rO",
                          ),
                        ),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("حدث خطاء ما "),
                          backgroundColor: Colors.red,
                        ),
                      );
                    }
                  }
                },
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 48),
                ),
                child: const Text("حفظ الحالة"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
