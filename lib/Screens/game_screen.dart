import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import '../widget/win_dialog.dart';
import '../widget/timer_display.dart';

class GameScreen extends StatefulWidget {
  final String level;

  GameScreen({required this.level});

  @override
  _GameScreenState createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  late List<int?> grid; // Mảng để lưu trữ các ô trên bảng
  late int gridSize; // Kích thước của lưới (3x3, 4x4, 5x5)
  bool isGameStarted = false; // Trạng thái trò chơi có bắt đầu chưa
  int moveCount = 0; // Số lần di chuyển đã thực hiện
  int gameTime = 0; // Thời gian chơi đã trôi qua
  Timer? timer; // Bộ hẹn giờ

  @override
  void initState() {
    super.initState();
    _initializeGrid(); // Khởi tạo bảng khi màn hình được tạo
  }

  // Hàm khởi tạo bảng trò chơi
  void _initializeGrid() {
    switch (widget.level) {
      case 'EASY':
        gridSize = 3;
        break;
      case 'MEDIUM':
        gridSize = 4;
        break;
      case 'HARD':
        gridSize = 5;
        break;
      default:
        gridSize = 3;
    }
    grid = List.generate(gridSize * gridSize - 1, (index) => index + 1);
    grid.add(null);
  }

  // Hàm bắt đầu trò chơi
  void _startGame() {
    setState(() {
      isGameStarted = true;
      moveCount = 0;
      gameTime = 0;
      grid.shuffle();
      timer?.cancel();
      timer = Timer.periodic(Duration(seconds: 1), (timer) {
        setState(() {
          gameTime++; // Tăng thời gian chơi mỗi giây
        });
      });
    });
  }

  // Hàm di chuyển một ô khi người chơi chọn
  void _moveTile(int index) {
    int emptyIndex = grid.indexOf(null);
    if (_canMove(index, emptyIndex)) {
      setState(() {
        grid[emptyIndex] = grid[index];
        grid[index] = null;
        moveCount++;
      });
      if (_checkWin()) {
        _showWinDialog(); // Hiển thị hộp thoại chiến thắng
      }
    }
  }

  // Kiểm tra nếu một ô có thể di chuyển vào ô trống
  bool _canMove(int index, int emptyIndex) {
    int rowIndex = index ~/ gridSize;
    int colIndex = index % gridSize;
    int emptyRowIndex = emptyIndex ~/ gridSize;
    int emptyColIndex = emptyIndex % gridSize;
    return (rowIndex == emptyRowIndex && (colIndex - emptyColIndex).abs() == 1) ||
        (colIndex == emptyColIndex && (rowIndex - emptyRowIndex).abs() == 1);
  }

  // Kiểm tra nếu người chơi đã chiến thắng
  bool _checkWin() {
    for (int i = 0; i < grid.length - 1; i++) {
      if (grid[i] != i + 1) {
        return false;
      }
    }
    return true;
  }

  // Hiển thị hộp thoại chiến thắng khi người chơi hoàn thành
  void _showWinDialog() {
    String formattedTime = _formatTime(gameTime); // Format time here
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return WinDialog(
          onRestart: () {
            Navigator.of(context).pop();
            _restartGame();
          },
          onHome: () {
            setState(() {
              gameTime = 0; // Reset thời gian
              moveCount = 0; // Reset số bước di chuyển
            });
            timer?.cancel(); // Hủy bộ đếm thời gian
            Navigator.pop(context); // Quay về trang chính
          },
          gameTime: formattedTime, // Pass formatted time as String
          moveCount: moveCount, // Pass moveCount
        );
      },
    );
  }

  // Hàm khởi động lại trò chơi
  void _restartGame() {
    setState(() {
      moveCount = 0;
      gameTime = 0;
      grid.shuffle();
    });
  }

  // Format the time into a string in the format 00:00:00
  String _formatTime(int seconds) {
    int hours = seconds ~/ 3600;
    int minutes = (seconds % 3600) ~/ 60;
    int remainingSeconds = seconds % 60;

    return '${_twoDigits(hours)}:${_twoDigits(minutes)}:${_twoDigits(remainingSeconds)}';
  }

  // Convert single digit numbers to double digits (e.g., 5 -> 05)
  String _twoDigits(int number) {
    return number.toString().padLeft(2, '0');
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('LEVEL: ${widget.level}',  style: TextStyle( color: Colors.white, fontFamily: 'MyFont')),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.redAccent, Colors.orangeAccent],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/bg4.jpg'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
            child: Container(
              color: Colors.black.withOpacity(0.5),
            ),
          ),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TimerDisplay(gameTime: gameTime),
                SizedBox(height: 10),
                Text('NUMBER OF MOVES: $moveCount', style: TextStyle(fontSize: 18, color: Colors.white, fontFamily: 'MyFont')),
                SizedBox(height: 20),
                Container(
                  width: 300,
                  height: 300,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.blueAccent, width: 4),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: gridSize,
                      childAspectRatio: 1.0,
                      mainAxisSpacing: 2.0,
                      crossAxisSpacing: 2.0,
                    ),
                    itemCount: isGameStarted ? grid.length : grid.length - 1,
                    itemBuilder: (context, index) {
                      if (!isGameStarted && index == grid.length - 1) {
                        return SizedBox();
                      }
                      return GestureDetector(
                        onTap: isGameStarted ? () => _moveTile(index) : null,
                        child: AnimatedContainer(
                          duration: Duration(milliseconds: 300),
                          decoration: BoxDecoration(
                            color: grid[index] == null
                                ? Colors.transparent
                                : Colors.red,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Center(
                            child: grid[index] != null
                                ? Text(
                              grid[index].toString(),
                              style: TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            )
                                : SizedBox(),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: _startGame,
                  child: Text(isGameStarted ? 'Restart' : 'Start', style: TextStyle(fontFamily: 'MyFont', color: Colors.pinkAccent),),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}