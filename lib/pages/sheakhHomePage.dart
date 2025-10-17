import 'package:flutter/material.dart';
import 'package:salah_gnazah/pages/addMasged.dart';
import 'package:salah_gnazah/pages/history.dart';
import 'package:salah_gnazah/pages/addGAnaza.dart';
import 'package:salah_gnazah/pages/newganaza.dart';

class SheakhPage extends StatefulWidget {
  final String MId;
  const SheakhPage({super.key, required this.MId});

  @override
  State<SheakhPage> createState() => _SheakhPageState();
}

class _SheakhPageState extends State<SheakhPage> {
  int _currentpage = 0;
  late List<Widget> _Pages;

  @override
  void initState() {
    super.initState();
    _Pages = [
      ImamJanazaPage(masgedId: widget.MId),
      AddJanazahPage(),
      Addmasged(),
      History(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      bottomNavigationBar: BottomNavigationBar(
        enableFeedback: true,
        currentIndex: _currentpage,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.grey,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.notification_add_rounded),
            label: "الجنازات",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "الرئسيه"),
          BottomNavigationBarItem(icon: Icon(Icons.add), label: "اضافه مسجد"),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: "السجل"),
        ],
        onTap: (value) {
          setState(() {
            _currentpage = value;
          });
        },
      ),
      body: _Pages[_currentpage],
    );
  }
}
