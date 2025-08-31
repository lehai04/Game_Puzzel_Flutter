import 'package:flutter/material.dart';

class TimerDisplay extends StatelessWidget {
  final int gameTime;

  TimerDisplay({required this.gameTime});

  String _formatTime(int seconds) {
    int hours = seconds ~/ 3600;
    int minutes = (seconds % 3600) ~/ 60;
    int secs = seconds % 60;
    return '${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Text(
        'TIME: ${_formatTime(gameTime)}',
        style: TextStyle(
          fontFamily: 'MyFont',
          fontSize: 24, // Kích thước chữ lớn hơn
          color: Colors.white, // Màu chữ
        ),
      ),
    );
  }
}
