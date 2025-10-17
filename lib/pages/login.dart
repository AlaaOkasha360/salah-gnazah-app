import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:salah_gnazah/pages/sheakhHomePage.dart';
import 'package:salah_gnazah/pages/signin.dart';
import 'package:salah_gnazah/pages/userHomePage.dart';
import 'package:salah_gnazah/services/auth_services.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _SignInPageState();
}

class _SignInPageState extends State<Login> {
  GlobalKey<FormState> _loginkey = GlobalKey();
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
                    "تسجيل دخول ",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                  ),
                ),

                const SizedBox(height: 8),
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
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () async {
                    if (_loginkey.currentState!.validate()) {
                      dynamic state = await AuthServices().login(
                        email: _email.text,
                        password: _password.text,
                      );
                      if (state['Status'] == "done") {
                        final uid = state["userCredentia"].user.uid;
                        final doc = await FirebaseFirestore.instance
                            .collection("users")
                            .doc(uid)
                            .get();
                        if (doc.exists) {
                          bool isUser = doc['isuser'];
                          if (isUser) {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => Userhomepage(),
                              ),
                            );
                          } else {
                            final mId = doc['masgedId'];
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => SheakhPage(MId: mId),
                              ),
                            );
                          }
                        }
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(state["eremsg"]),
                            backgroundColor: Colors.red,
                          ),
                        );
                      }
                    }
                  },
                  child: const Text(
                    'تسجيل دخول ',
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
                      MaterialPageRoute(builder: (context) => SignInPage()),
                    );
                  },
                  child: Text(
                    "انشاء حساب جديد",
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
