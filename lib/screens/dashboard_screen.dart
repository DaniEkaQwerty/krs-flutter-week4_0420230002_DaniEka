import 'package:flutter/material.dart';
// import 'profile_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Dashboard')),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            // Navigator.push(
            //   context,
            //   MaterialPageRoute(builder: (_) => ProfileScreen(),
            //   ),
            // );
            Navigator.pop(context);
          },
          child: Text("Back"),
        ),
      ),
    );
  }
}
