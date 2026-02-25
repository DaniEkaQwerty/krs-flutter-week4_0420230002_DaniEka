import 'package:flutter/material.dart';
import 'package:krs_app/screens/course.dart';

class AddCourseScreen extends StatefulWidget {
  final List<Course> courses;

  const AddCourseScreen({super.key, required this.courses});

  @override
  State<AddCourseScreen> createState() => _AddCourseScreenState();
}

class _AddCourseScreenState extends State<AddCourseScreen> {
  final _nameController = TextEditingController();
  final _creditsController = TextEditingController();

  String _selectedSemester = "Semester 1";
  bool _isMandatory = false;
  String _errorMessage = "";

  void _submit() {
    if (_nameController.text.isEmpty || _creditsController.text.isEmpty) {
      setState(() {
        _errorMessage = "Invalid input detected";
      });
      return;
    }

    int? credits = int.tryParse(_creditsController.text);

    if (credits == null) {
      setState(() {
        _errorMessage = "Invalid input detected";
      });
      return;
    }

    final course = Course(
      name: _nameController.text,
      credits: int.parse(_creditsController.text),
      semester: _selectedSemester,
      isMandatory: _isMandatory,
    );

    widget.courses.add(course); // langsung tambahkan

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("ADD COURSE"), centerTitle: true),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Course Name"),
            TextField(
              controller: _nameController,
              decoration: InputDecoration(border: OutlineInputBorder()),
            ),

            SizedBox(height: 20),

            Text("Credits"),
            TextField(
              controller: _creditsController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(border: OutlineInputBorder()),
            ),

            SizedBox(height: 20),

            Text("Semester"),
            DropdownButtonFormField<String>(
              value: _selectedSemester,
              decoration: InputDecoration(border: OutlineInputBorder()),
              items: const [
                DropdownMenuItem(
                  value: "Semester 1",
                  child: Text("Semester 1"),
                ),
                DropdownMenuItem(
                  value: "Semester 2",
                  child: Text("Semester 2"),
                ),
                DropdownMenuItem(
                  value: "Semester 3",
                  child: Text("Semester 3"),
                ),
                DropdownMenuItem(
                  value: "Semester 4",
                  child: Text("Semester 4"),
                ),
              ],
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    _selectedSemester = value;
                  });
                }
              },
            ),

            SizedBox(height: 20),

            Row(
              children: [
                Checkbox(
                  value: _isMandatory,
                  onChanged: (value) {
                    setState(() {
                      _isMandatory = value!;
                    });
                  },
                ),
                Text("Mandatory Course"),
              ],
            ),

            if (_errorMessage.isNotEmpty)
              Row(
                children: [
                  Icon(Icons.close, color: Colors.red),
                  SizedBox(width: 8),
                  Text(_errorMessage, style: TextStyle(color: Colors.red)),
                ],
              ),

            SizedBox(height: 20),

            Center(
              child: ElevatedButton(onPressed: _submit, child: Text("Submit")),
            ),
          ],
        ),
      ),
    );
  }
}
