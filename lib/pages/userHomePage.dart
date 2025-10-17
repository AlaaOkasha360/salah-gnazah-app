import 'package:flutter/material.dart';
import 'package:salah_gnazah/pages/addGAnaza.dart';
import 'package:salah_gnazah/pages/history.dart';

class Userhomepage extends StatefulWidget {
  const Userhomepage({super.key});

  @override
  State<Userhomepage> createState() => _UserhomepageState();
}

List<Widget> _Pages = [AddJanazahPage(), History()];

class _UserhomepageState extends State<Userhomepage> {
  int _currentpage = 1;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _Pages[_currentpage],
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.add),
            label: "اضافه حاله وفاه",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: "السجل"),
        ],
        onTap: (value) {
          setState(() {
            _currentpage = value;
          });
        },
      ),
    );
  }
}
