import 'package:flutter/material.dart';
import 'package:krs_app/screens/krs_detail_screen.dart';

class KrsScreen extends StatefulWidget {
  const KrsScreen({super.key});

  @override
  _KrsScreenState createState() => _KrsScreenState();
}

class _KrsScreenState extends State<KrsScreen> {
  int selectedCredits = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("KRS")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              "Selected Credits: $selectedCredits",
              style: TextStyle(fontSize: 20),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  child: Text("Add 3 Credits"),
                  onPressed: () {
                    setState(() {
                      selectedCredits += 3;
                    });
                  },
                ),
                SizedBox(width: 20),
                ElevatedButton(
                  child: Text("Remove 3 Credits"),
                  onPressed: () {
                    if (selectedCredits > 0) {
                      setState(() {
                        selectedCredits -= 3;
                      });
                    }
                  },
                ),
              ],
            ),
            SizedBox(height: 20),
            ElevatedButton(
              child: Text("View Summary"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => KrsDetailScreen(selectedCredits),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
