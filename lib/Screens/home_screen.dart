import 'dart:ui';
import 'package:flutter/material.dart';
import 'game_screen.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/bg3.jpg'), // Đường dẫn tới hình nền
                fit: BoxFit.cover, // Căn chỉnh hình nền
              ),
            ),
          ),
          BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5), // Hiệu ứng mờ
            child: Container(
              color: Colors.black.withOpacity(0.25), // Điều chỉnh độ mờ đục của nền
            ),
          ),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Sliding Puzzle',
                  style: TextStyle(
                    fontSize: 60,
                    color: Colors.white,
                    fontFamily: 'MyFont',
                  ), // Thay đổi font chữ
                ),
                SizedBox(height: 50), // Khoảng cách
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => GameScreen(level: 'EASY')),
                    );
                  },
                  child: Text(
                    'EASY',
                    style: TextStyle(
                      fontFamily: 'MyFont',
                      fontSize: 30,
                      color: Colors.white,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFFFF6A6A),
                    minimumSize: Size(150, 50), // Kích thước tối thiểu cho nút
                  ),
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => GameScreen(level: 'MEDIUM')),
                    );
                  },
                  child: Text(
                    'MEDIUM',
                    style: TextStyle(
                      fontFamily: 'MyFont',
                      fontSize: 30,
                      color: Colors.white,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFFFF6A6A),
                    minimumSize: Size(150, 50), // Kích thước tối thiểu cho nút
                  ),
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => GameScreen(level: 'HARD')),
                    );
                  },
                  child: Text(
                    'HARD',
                    style: TextStyle(
                      fontFamily: 'MyFont',
                      fontSize: 30,
                      color: Colors.white,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFFFF6A6A),
                    minimumSize: Size(150, 50), // Kích thước tối thiểu cho nút
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
