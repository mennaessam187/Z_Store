import 'package:flutter/material.dart';
import 'package:flutter_nti/view/addStudent.dart';
import 'package:flutter_nti/view/home.dart';
import 'package:flutter_nti/view/setting.dart';

class MyMainScreen extends StatefulWidget {
  const MyMainScreen({super.key});

  @override
  State<MyMainScreen> createState() => _MyMainScreenState();
}

class _MyMainScreenState extends State<MyMainScreen> {
  int _screenindex = 0;

  final List<Map<String, dynamic>> _students = [];
  void _addStudent(Map<String, dynamic> student) {
    setState(() {
      _students.add(student);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Student Added Ssuccessfully"),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _deleteStudent(int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Confirm Delete"),
        content: Text("Are You Sure To Delete This Student?"),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            child: Text("Cancel"),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                _students.removeAt(index);
              });
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text("student deleted successfully"),
                  backgroundColor: Colors.green,
                ),
              );
            },
            child: Text("Delete"),
          ),
        ],
      ),
    );
  }

  final List<Widget> _screens = [];
  @override
  void initState() {
    super.initState();
    _screens.addAll([
      HomeScreen(deleteStudent: _deleteStudent, students: _students),

      Addstudent(addstudent: _addStudent),

      SettingScreen(),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 225, 202, 209),
      appBar: AppBar(
        backgroundColor: Colors.purpleAccent,
        title: Text("Student Manager", style: TextStyle(color: Colors.white)),
      ),
      drawer: Drawer(
        backgroundColor: const Color.fromARGB(255, 225, 202, 209),
        child: ListView(
          children: [
            DrawerHeader(
              child: Center(
                child: Text(
                  "Menue",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),
              ),
            ),
            ListTile(
              leading: Icon(Icons.home),
              title: Text("home"),
              onTap: () {
                setState(() {
                  _screenindex = 0;
                });
              },
            ),
            Divider(color: Colors.white),
            ListTile(
              leading: Icon(Icons.add),
              title: Text("Add Student"),
              onTap: () {
                setState(() {
                  _screenindex = 1;
                });
              },
            ),
            Divider(color: Colors.white),
            ListTile(
              leading: Icon(Icons.settings),
              title: Text("Sittings"),
              onTap: () {
                setState(() {
                  _screenindex = 2;
                });
              },
            ),
          ],
        ),
      ),

      // body: [
      //   HomeScreen(deleteStudent: _deleteStudent, students: _students),
      //   Addstudent(addstudent: _addStudent),
      //   SettingScreen(),
      // ][_screenindex],
      body: _screens[_screenindex],
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.purpleAccent,

        currentIndex: _screenindex,
        onTap: (index) {
          setState(() {
            _screenindex = index;
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "home"),
          BottomNavigationBarItem(icon: Icon(Icons.add), label: "add"),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: "Settings",
          ),
        ],
      ),
    );
  }
}
