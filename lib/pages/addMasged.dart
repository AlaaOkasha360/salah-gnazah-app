import 'package:flutter/material.dart';
import 'package:salah_gnazah/services/auth_services.dart';
import 'package:salah_gnazah/services/status.dart';

class Addmasged extends StatefulWidget {
  const Addmasged({super.key});

  @override
  State<Addmasged> createState() => _AddJanazahPageState();
}

class _AddJanazahPageState extends State<Addmasged> {
  Status status = Status();
  final _formKey = GlobalKey<FormState>();
  TextEditingController emamname = TextEditingController();
  TextEditingController phone = TextEditingController();
  TextEditingController masged = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  bool _visabilty = false;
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
        title: const Text("إضافة مسجد"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: emamname,
                decoration: const InputDecoration(
                  labelText: "الاسم الامام الثلاثي",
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
              SizedBox(height: 16),
              TextFormField(
                controller: masged,
                decoration: InputDecoration(
                  label: Text(" اسم المسجد  "),
                  focusedBorder: UnderlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "المسجد مطلوب";
                  }
                  return null;
                },
              ),
              SizedBox(height: 16),
              TextFormField(
                controller: email,
                decoration: const InputDecoration(
                  labelText: "البريد الاكتروني للتسجيل ",
                  focusedBorder: UnderlineInputBorder(),
                ),

                validator: (value) {
                  if (value!.isEmpty) {
                    return " الايميل مطلوب ";
                  } else if (!value.endsWith("@gmail.com")) {
                    return "دخل الايميل صح ";
                  } else {
                    return null;
                  }
                },
              ),
              SizedBox(height: 16),
              TextFormField(
                controller: password,
                validator: (value) {
                  if (value!.isEmpty) {
                    return " كلمه السر مطلوبه";
                  } else if (value.length < 6) {
                    return "كلمه السر قصيره";
                  } else {
                    return null;
                  }
                },
                obscureText: _visabilty,
                decoration: InputDecoration(
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        _visabilty = !_visabilty;
                      });
                    },
                    icon: (_visabilty)
                        ? Icon(Icons.visibility_off, color: Colors.black)
                        : Icon(Icons.visibility, color: Colors.black),
                  ),
                  focusedBorder: UnderlineInputBorder(),
                  labelText: 'كلمه السر ',
                ),
              ),
              SizedBox(height: 16),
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
                    String Mid = await Status().addMasged(
                      name: masged.text,
                      emamName: emamname.text,
                      phoneNumber: phone.text,
                    );
                    await AuthServices().userSignin(
                      masgedId: Mid,
                      email: email.text,
                      username: emamname.text,
                      isuser: false,
                      password: password.text,
                    );
                  }
                },
                child: Text(
                  "اضافه مسجد ",
                  style: TextStyle(color: Colors.black),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
