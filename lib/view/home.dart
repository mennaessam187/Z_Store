import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  final List<Map<String, dynamic>> students;
  final Function(int) deleteStudent;
  const HomeScreen({
    super.key,
    required this.deleteStudent,
    required this.students,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return widget.students.isEmpty
        ? Center(child: Text("no tasks yet Man"))
        : SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              columns: [
                DataColumn(label: Text("Name")),
                DataColumn(label: Text("Email")),
                DataColumn(label: Text("Gender")),
                DataColumn(label: Text("Active")),
                DataColumn(label: Text("Notifications")),
                DataColumn(label: Text("Birthday")),
                DataColumn(label: Text("Actions")),
              ],
              rows: widget.students.asMap().entries.map((entry) {
                final i = entry.key;
                final student = entry.value;

                return DataRow(
                  cells: [
                    DataCell(Text(student['name'])),
                    DataCell(Text(student['email'])),
                    DataCell(Text(student['gender'])),
                    DataCell(
                      Icon(
                        student['active'] ? Icons.check : Icons.close,
                        color: student['active'] ? Colors.black : Colors.red,
                      ),
                    ),
                    DataCell(
                      Icon(
                        student['notifications'] ? Icons.check : Icons.close,
                        color: student['notifications']
                            ? Colors.black
                            : Colors.red,
                      ),
                    ),
                    DataCell(Text(student['birthday'])),
                    DataCell(
                      IconButton(
                        icon: Icon(Icons.delete, color: Colors.red),
                        onPressed: () => setState(() {
                          widget.deleteStudent(i);
                        }),
                      ),
                    ),
                  ],
                );
              }).toList(),
            ),
          );
  }
}
