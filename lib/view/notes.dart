import 'package:flutter/material.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class MyNoteApp extends StatefulWidget {
  const MyNoteApp({super.key});

  @override
  State<MyNoteApp> createState() => _MyNoteAppState();
}

class _MyNoteAppState extends State<MyNoteApp>
    with SingleTickerProviderStateMixin {
  late TabController _tapController;
  List<Map<String, dynamic>> _notes = [];
  Database? db;
  TextEditingController _titleController = TextEditingController();
  TextEditingController _contentController = TextEditingController();
  @override
  void initState() {
    super.initState();
    _tapController = TabController(length: 2, vsync: this);
    _initdp();
  }

  Future<void> _initdp() async {
    final dpPath = await getDatabasesPath();
    final path = join(dpPath, "notes.db");
    db = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) {
        return db.execute(
          "CREATE TABLE notes(id INTEGER PRIMARY KEY AUTOINCREMENT,title TEXT,content TEXT)",
        );
      },
    );
    fetchNode();
  }

  Future<void> fetchNode() async {
    final data = await db!.query("notes");
    setState(() {
      _notes = data;
    });
  }

  Future<void> addNote() async {
    final Title = _titleController.text;
    final content = _contentController.text;
    if (Title.isEmpty || content.isEmpty) {
      return;
    }
    await db!.insert("notes", {"title": Title, "content": content});
    _titleController.clear();
    _contentController.clear();
    fetchNode();
    _tapController.animateTo(0);
  }

  Future<void> deleteNode(int id) async {
    await db!.delete("notes", where: "id= ?", whereArgs: [id]);
    fetchNode();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        backgroundColor: Colors.grey,
        bottom: TabBar(
          controller: _tapController,
          tabs: [
            Tab(icon: Icon(Icons.list), text: "Notes"),
            Tab(icon: Icon(Icons.add), text: "Add Note"),
          ],
        ),
      ),

      body: TabBarView(
        controller: _tapController,
        children: [
          _notes.isEmpty
              ? Center(child: Text("no notes yet!"))
              : Padding(
                  padding: const EdgeInsets.all(15),
                  child: ListView.builder(
                    itemBuilder: (context, index) {
                      final note = _notes[index];
                      return Card(
                        elevation: 4.0,
                        child: ListTile(
                          title: Text("${note["title"]}"),
                          subtitle: Text("${note["content"]}"),
                          trailing: IconButton(
                            onPressed: () {
                              deleteNode(note["id"]);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text("Note deleted Ssuccessfully"),
                                  backgroundColor: Colors.red,
                                ),
                              );
                            },
                            icon: Icon(Icons.delete, color: Colors.red),
                          ),
                        ),
                      );
                    },

                    itemCount: _notes.length,
                  ),
                ),
          Padding(
            padding: EdgeInsetsGeometry.all(25),
            child: Column(
              children: [
                TextFormField(
                  controller: _titleController,
                  decoration: InputDecoration(
                    hintText: "Title",
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(color: Colors.white),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(color: Colors.white),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(color: Colors.white),
                    ),
                  ),
                  validator: (value) {
                    if (value!.isEmpty) return 'This Field Required';
                    return null;
                  },
                ),
                SizedBox(height: 20),
                TextFormField(
                  controller: _contentController,
                  decoration: InputDecoration(
                    hintText: "Content",
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(color: Colors.white),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(color: Colors.white),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(color: Colors.white),
                    ),
                  ),
                  validator: (value) {
                    if (value!.isEmpty) return 'This Field Required';
                    return null;
                  },
                ),
                SizedBox(height: 20),
                MaterialButton(
                  color: Colors.white,
                  shape: BeveledRectangleBorder(
                    side: BorderSide(color: Colors.white),
                    borderRadius: BorderRadiusGeometry.circular(5),
                  ),
                  onPressed: () {
                    addNote();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("Note Added Ssuccessfully"),
                        backgroundColor: Colors.green,
                      ),
                    );
                  },
                  child: Text("Add Note"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
