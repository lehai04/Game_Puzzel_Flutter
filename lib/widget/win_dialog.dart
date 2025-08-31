import 'package:flutter/material.dart';
import '../screens/home_screen.dart';

class WinDialog extends StatelessWidget {
  final VoidCallback onRestart;
  final VoidCallback onHome;
  final String gameTime; // Change this to String for formatted time
  final int moveCount;

  WinDialog({
    required this.onRestart,
    required this.onHome,
    required this.gameTime,
    required this.moveCount,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Center( // Center the title text
        child: Text(
          'Congratulation!',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.green,
          ),
        ),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.emoji_events,
            size: 48,
            color: Colors.amber,
          ),
          SizedBox(height: 10),
          Text(
            'Bạn đã sắp xếp đúng thứ tự!',
            style: TextStyle(
              fontSize: 18,
              color: Colors.black87,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 20),
          // Display formatted game time
          Text(
            'TIME: $gameTime',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          SizedBox(height: 10),
          Text(
            'STEP: $moveCount',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
        ],
      ),
      actions: [
        ElevatedButton(
          child: Text('Restart'),
          onPressed: onRestart,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
            padding: EdgeInsets.symmetric(horizontal: 40, vertical: 12),
          ),
        ),
        ElevatedButton(
          child: Text('Trang Chính'),
          onPressed: () {
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => HomeScreen()),);
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.green,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
            padding: EdgeInsets.symmetric(horizontal: 40, vertical: 12),
          ),
        ),
      ],
    );
  }
}
