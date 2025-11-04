import 'package:flutter/material.dart';

class TextClickExample extends StatelessWidget {
  // You can assign keys if you need to identify specific Text widgets programmatically
  final GlobalKey textKey = GlobalKey();

  void _showMessage(BuildContext context, String message) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("Message"),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("OK"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Click Text Example")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GestureDetector(
              key: textKey,
              onTap: () => _showMessage(context, "You clicked Hello!"),
              child: Text(
                "Hello",
                style: TextStyle(fontSize: 22, color: Colors.blue),
              ),
            ),
            SizedBox(height: 20),
            GestureDetector(
              onTap: () => _showMessage(context, "You clicked Flutter!"),
              child: Text(
                "Flutter",
                style: TextStyle(fontSize: 22, color: Colors.green),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
