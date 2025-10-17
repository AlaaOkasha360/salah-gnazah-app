import 'package:flutter/material.dart';
import 'package:salah_gnazah/pages/login.dart';
import 'package:salah_gnazah/services/auth_services.dart';

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  GlobalKey<FormState> _loginkey = GlobalKey();
  TextEditingController _ussername = TextEditingController();
  TextEditingController _email = TextEditingController();
  TextEditingController _password = TextEditingController();
  bool _visabilty = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _loginkey,
          child: Container(
            width: double.infinity,
            height: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Align(
                  alignment: Alignment.topCenter,
                  child: Text(
                    "انشاء حساب جديد",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                  ),
                ),
                TextFormField(
                  controller: _ussername,
                  decoration: const InputDecoration(
                    focusedBorder: UnderlineInputBorder(),
                    labelText: ' الاسم ثلاثي',
                  ),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return " الاسم مطلوب ";
                    }
                    final words = value.trim().split(' ');
                    final filteredWords = words
                        .where((word) => word.isNotEmpty)
                        .toList();
                    if (filteredWords.length < 3) {
                      return "من فضلك أدخل الاسم ثلاثي على الأقل";
                    } else {
                      return null;
                    }
                  },
                ),
                SizedBox(height: 10),
                TextFormField(
                  controller: _email,
                  decoration: const InputDecoration(
                    focusedBorder: UnderlineInputBorder(),
                    labelText: 'الايميل ',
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
                const SizedBox(height: 8),
                TextFormField(
                  controller: _password,
                  validator: (value) {
                    if (value!.isEmpty) {
                      return " كلمه السر مطلوبه";
                    } else if (value.length < 6) {
                      return "كلمه السر قصيره ";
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
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () async {
                    if (_loginkey.currentState!.validate()) {
                      dynamic Stat = await AuthServices().userSignin(
                        isuser: true,
                        username: _ussername.text,
                        email: _email.text,
                        password: _password.text,
                      );
                      if (Stat == "done") {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("تم انشاء حساب يمكنك تسجيل الدخول "),
                            backgroundColor: Colors.green,
                          ),
                        );
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (context) => Login()),
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("حدث حطاء ما  "),
                            backgroundColor: Colors.red,
                          ),
                        );
                      }
                    }
                  },
                  child: const Text(
                    'انشاء حساب',
                    style: TextStyle(color: Colors.black),
                  ),
                ),
                SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(child: Divider()),
                    SizedBox(width: 10),
                    Text("او"),
                    SizedBox(width: 10),
                    Expanded(child: Divider()),
                  ],
                ),
                SizedBox(height: 10),
                GestureDetector(
                  onTap: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => Login()),
                    );
                  },
                  child: Text(
                    "تسجيل دخول ",
                    style: TextStyle(
                      color: Colors.blue,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
