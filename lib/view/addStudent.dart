import 'package:flutter/material.dart';

class Addstudent extends StatefulWidget {
  final Function(Map<String, dynamic>) addstudent;

  const Addstudent({required this.addstudent, super.key});

  @override
  State<Addstudent> createState() => _AddStudentScreenState();
}

class _AddStudentScreenState extends State<Addstudent> {
  GlobalKey<FormState> _k1 = GlobalKey();

  String _name = "";
  String _email = "";
  String _gender = "female";
  bool _active = false;
  bool _notifications = false;
  DateTime? _birthday;

  void _pickDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2000),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      setState(() => _birthday = picked);
    }
  }

  void _submit() {
    if (_k1.currentState!.validate()) {
      if (_birthday == null) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("Please select date of birth")));
        return;
      }

      _k1.currentState!.save();
      widget.addstudent({
        'name': _name,
        'email': _email,
        'gender': _gender,
        'active': _active,
        'notifications': _notifications,
        'birthday': "${_birthday!.day}/${_birthday!.month}/${_birthday!.year}",
      });

      _k1.currentState!.reset();

      setState(() {
        _active = false;
        _notifications = false;
        _gender = "female";
        _birthday = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Form(
        key: _k1,
        child: ListView(
          children: [
            TextFormField(
              decoration: InputDecoration(
                hintText: "Name",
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
              onSaved: (newValue) => _name = newValue!,
            ),
            SizedBox(height: 15),
            TextFormField(
              decoration: InputDecoration(
                hintText: "Email",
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
              onSaved: (newValue) => _email = newValue!,
            ),
            SizedBox(height: 20),
            Divider(color: Colors.white),
            Text(
              "Gender",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900),
            ),
            Row(
              children: [
                Expanded(
                  child: RadioListTile(
                    activeColor: Colors.pink,
                    value: "male",
                    groupValue: _gender,
                    onChanged: (value) {
                      setState(() => _gender = value!);
                    },
                    title: Text("Male"),
                  ),
                ),
                Expanded(
                  child: RadioListTile(
                    activeColor: Colors.pink,
                    value: "female",
                    groupValue: _gender,
                    onChanged: (value) {
                      setState(() => _gender = value!);
                    },
                    title: Text("Female"),
                  ),
                ),
              ],
            ),
            Divider(color: Colors.white),
            CheckboxListTile(
              activeColor: Colors.pink,
              title: Text(
                "Active",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900),
              ),
              value: _active,
              onChanged: (value) => setState(() => _active = value!),
            ),
            SwitchListTile(
              activeColor: Colors.pink,
              title: Text(
                "Notifications",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900),
              ),
              value: _notifications,
              onChanged: (value) => setState(() => _notifications = value),
            ),
            Divider(color: Colors.white),
            Row(
              children: [
                Text(
                  _birthday == null
                      ? "No Date Selected"
                      : "Birthday: ${_birthday!.day}/${_birthday!.month}/${_birthday!.year}",
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                ),
                Spacer(),
                MaterialButton(
                  color: Colors.white,
                  shape: BeveledRectangleBorder(
                    side: BorderSide(color: Colors.white),
                    borderRadius: BorderRadiusGeometry.circular(5),
                  ),
                  onPressed: _pickDate,
                  child: Text("Pick Date"),
                ),
              ],
            ),
            SizedBox(height: 20),
            MaterialButton(
              color: Colors.white,
              shape: BeveledRectangleBorder(
                side: BorderSide(color: Colors.white),
                borderRadius: BorderRadiusGeometry.circular(5),
              ),
              onPressed: _submit,
              child: Text("Add student"),
            ),
          ],
        ),
      ),
    );
  }
}
