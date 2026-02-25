import 'package:flutter/material.dart';
import 'package:krs_app/screens/addCourse_screen.dart';
import 'package:krs_app/screens/course.dart';

class KrsScreen extends StatefulWidget {
  const KrsScreen({super.key});

  @override
  State<KrsScreen> createState() => _KrsScreenState();
}

class _KrsScreenState extends State<KrsScreen> {
  List<Course> selectedCourses = [];

  int _totalCredits() {
    int total = 0;
    for (int i = 0; i < selectedCourses.length; i++) {
      total += selectedCourses[i].credits;
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("KRS SEMESTER"),
        backgroundColor: const Color.fromARGB(255, 168, 213, 252),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Selected Courses", style: TextStyle(fontSize: 24)),
            SizedBox(height: 20),

            if (selectedCourses.isEmpty)
              Text("No courses selected")
            else
              Column(
                children: [
                  for (int i = 0; i < selectedCourses.length; i++)
                    Text(
                      selectedCourses[i].isMandatory
                          ? "• ${selectedCourses[i].name} (${selectedCourses[i].credits} SKS) - Mandatory"
                          : "• ${selectedCourses[i].name} (${selectedCourses[i].credits} SKS) - Optional",
                      style: TextStyle(fontSize: 16),
                    ),
                  SizedBox(height: 10),
                  Text(
                    "Total Credits: ${_totalCredits()}",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            SizedBox(height: 20),
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => AddCourseScreen(courses: selectedCourses),
                  ),
                ).then((_) {
                  setState(() {}); // refresh UI
                });
              },
              child: Text("Add Course"),
            ),
          ],
        ),
      ),
    );
  }
}
