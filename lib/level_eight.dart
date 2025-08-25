import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:tic/banner.dart';
import 'package:tic/level_one.dart';
import 'package:tic/main.dart';
import 'interstitial.dart';

class LevelEightPage extends StatefulWidget {
  const LevelEightPage({super.key});


  @override
  _LevelEightPageState createState() => _LevelEightPageState();
}

class _LevelEightPageState extends State<LevelEightPage> with SingleTickerProviderStateMixin {
  late List<String> board;
  late List<Color> backgroundColors;
  late String currentPlayer;
  String? winner;
  int boardSize = 7;
  final AudioPlayer _audioPlayer = AudioPlayer();
  final Duration _animationDuration = const Duration(milliseconds: 300);
  bool _isDarkTheme = true; // Track the theme mode

  final ThemeData _darkTheme = ThemeData(
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF34495E), // Dark blue color
    ),
    brightness: Brightness.dark,
    primaryColor: const Color(0xFF34495E),
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF34495E),
      primary: const Color(0xFF34495E),
      secondary: Colors.purpleAccent,
      surface: const Color(0xFF34495E),
      brightness: Brightness.dark, // Ensure this matches brightness
    ),
    dialogBackgroundColor: const Color(0xFF450758),
    buttonTheme: const ButtonThemeData(
      buttonColor: Colors.pink,
      textTheme: ButtonTextTheme.primary,
    ),
  );

  ThemeData get _lightTheme {
    return ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: Colors.pink),
      useMaterial3: true,
      brightness: Brightness.light,
      primaryColor: Colors.pink,
      scaffoldBackgroundColor: Colors.white,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.white,
        iconTheme: IconThemeData(color: Colors.purple), // Change icon color here
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: Colors.pink,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          foregroundColor: Colors.white, backgroundColor: Colors.pink,
        ),
      ),
      textTheme: const TextTheme(
        bodyLarge: TextStyle(color: Colors.black),
        bodyMedium: TextStyle(color: Colors.black),
      ),
    );
  }

  late MyInterstitialAd _myInterstitialAd;


  @override
  void initState() {
    super.initState();
    _myInterstitialAd = MyInterstitialAd();
    _myInterstitialAd.showHuaweiAd();
    resetGame();
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  void resetGame() {
    setState(() {
      board = List<String>.filled(boardSize * boardSize, '');
      backgroundColors = List<Color>.filled(boardSize * boardSize, Colors.grey[200]!);
      currentPlayer = 'X';
      winner = null;
    });
  }

  void handleTap(int index) {
    if (board[index] != '' || winner != null) return;
    setState(() {
      board[index] = currentPlayer;
      backgroundColors[index] = currentPlayer == 'X' ? Colors.blue.withOpacity(0.5) : Colors.red.withOpacity(0.5);
      _playSound('draw.mp3');
      winner = calculateWinner();
      if (winner != null) {
        if (winner == 'X') {
          showWinnerDialog();
        } else if (winner == 'O') {
          showOWinsDialog();
        }
      } else if (isBoardFull()) {
        showDrawDialog();
      } else {
        currentPlayer = currentPlayer == 'X' ? 'O' : 'X';
        if (currentPlayer == 'O') {
          Future.delayed(_animationDuration, aiMoveLevelTwo);
        }
      }
    });
  }

  // Add this method to your _LevelOnePageState class
  Widget buildDialog({
    required String title,
    required String message,
    required String buttonText,
    required VoidCallback onPressed,
    required Color backgroundColor,
    String? secondButtonText,
    VoidCallback? secondButtonPressed,
  })

  {
    return AlertDialog(
      backgroundColor: backgroundColor,
      title: Text(
        title,
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: _isDarkTheme ? Colors.pink : Colors.pink[800],
        ),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset('images/win.png'), // Adjust this path as needed
          const SizedBox(height: 20),
          Text(
            message,
            style: TextStyle(
              fontSize: 16,
              color: _isDarkTheme ? Colors.white70 : Colors.black87,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
      actions: [
        SizedBox(
          width: 300,
          child: ElevatedButton(
            onPressed: onPressed,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.purpleAccent,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.0),
              ),
            ),
            child: Text(
              buttonText,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16.0,
              ),
            ),
          ),
        ),
        if (secondButtonText != null && secondButtonPressed != null)
          SizedBox(
            width: 300,
            child: ElevatedButton(
              onPressed: secondButtonPressed,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.pink,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
              ),
              child: Text(
                secondButtonText,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16.0,
                ),
              ),
            ),
          ),
      ],
    );
  }

  bool isBoardFull() {
    return board.every((element) => element.isNotEmpty);
  }

  void aiMoveLevelTwo() {
    int? move = findBestMove();
    if (move != null) {
      setState(() {
        board[move] = currentPlayer;
        backgroundColors[move] = currentPlayer == 'X' ? Colors.blue.withOpacity(0.5) : Colors.red.withOpacity(0.5);
        _playSound('game_over.mp3');
        winner = calculateWinner();
        if (winner != null) {
          if (winner == 'X') {
            showWinnerDialog();
          } else if (winner == 'O') {
            showOWinsDialog();
          }
        } else if (isBoardFull()) {
          showDrawDialog();
        }
        if (winner == null) {
          currentPlayer = currentPlayer == 'X' ? 'O' : 'X';
        }
      });
    }
  }

  int? findBestMove() {
    // Check for winning move
    for (int i = 0; i < board.length; i++) {
      if (board[i] == '') {
        board[i] = 'O';
        if (calculateWinner() == 'O') {
          board[i] = '';
          return i;
        }
        board[i] = '';
      }
    }

    // Block opponent's winning move
    for (int i = 0; i < board.length; i++) {
      if (board[i] == '') {
        board[i] = 'X';
        if (calculateWinner() == 'X') {
          board[i] = '';
          return i;
        }
        board[i] = '';
      }
    }

    // Prioritize center, then corners, then edges
    List<int> preferredMoves = getPreferredMoves();
    for (int move in preferredMoves) {
      if (board[move] == '') {
        return move;
      }
    }

    return null;
  }

  List<int> getPreferredMoves() {
    // Generate preferred moves based on board size
    List<int> preferredMoves = [];
    int center = boardSize * boardSize ~/ 2;
    if (boardSize % 2 != 0) {
      preferredMoves.add(center); // Center
    }
    for (int i = 0; i < boardSize; i++) {
      for (int j = 0; j < boardSize; j++) {
        if ((i == 0 || i == boardSize - 1) && (j == 0 || j == boardSize - 1)) {
          preferredMoves.add(i * boardSize + j); // Corners
        } else if (i == 0 || i == boardSize - 1 || j == 0 || j == boardSize - 1) {
          preferredMoves.add(i * boardSize + j); // Edges
        }
      }
    }
    return preferredMoves;
  }

  String? calculateWinner() {
    List<List<int>> lines = [];
    for (int i = 0; i < boardSize; i++) {
      lines.add(List.generate(boardSize, (index) => i * boardSize + index)); // Rows
      lines.add(List.generate(boardSize, (index) => index * boardSize + i)); // Columns
    }
    lines.add(List.generate(boardSize, (index) => index * boardSize + index)); // Diagonal
    lines.add(List.generate(boardSize, (index) => (index + 1) * boardSize - (index + 1))); // Anti-diagonal

    for (var line in lines) {
      if (line.every((index) => board[index] == board[line[0]] && board[line[0]] != '')) {
        return board[line[0]];
      }
    }
    return null;
  }

  Widget buildSquare(int index) {
    Gradient gradient;
    Color textColor;
    Color shadowColor;
    Color textShadowColor;

    if (board[index] == 'X') {
      gradient = LinearGradient(
        colors: [Colors.purple.shade100, Colors.purple.shade400],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );
      textColor = Colors.blue.shade900;
    } else if (board[index] == 'O') {
      gradient = LinearGradient(
        colors: [Colors.red.shade100, Colors.red.shade400],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );
      textColor = Colors.red.shade900;
    } else {
      gradient = LinearGradient(
        colors: [_isDarkTheme ? const Color(0xFF34495E) : Colors.white, _isDarkTheme ? const Color(0xFF34495E) : Colors.white],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );
      textColor = _isDarkTheme ? Colors.grey.shade900 : Colors.grey.shade600;
    }

    shadowColor = _isDarkTheme ? Colors.white.withOpacity(0.2) : Colors.black.withOpacity(0.2);
    textShadowColor = _isDarkTheme ? Colors.black.withOpacity(0.6) : Colors.white.withOpacity(0.6);

    return GestureDetector(
      onTap: () => handleTap(index),
      child: AnimatedContainer(
        duration: _animationDuration,
        width: 100,
        height: 100,
        decoration: BoxDecoration(
          gradient: gradient,
          boxShadow: [
            BoxShadow(
              color: shadowColor,
              spreadRadius: 2,
              blurRadius: 5,
              offset: const Offset(3, 3),
            ),
            BoxShadow(
              color: shadowColor,
              spreadRadius: 2,
              blurRadius: 5,
              offset: const Offset(-3, -3),
            ),
          ],
          border: Border.all(
            color: Colors.purpleAccent,
            width: 2.0,
          ),
          borderRadius: BorderRadius.circular(10.0),
        ),
        child: Center(
          child: Text(
            board[index],
            style: TextStyle(
              fontSize: 46,
              color: textColor,
              fontWeight: FontWeight.bold,
              shadows: [
                Shadow(
                  blurRadius: 10.0,
                  color: textShadowColor,
                  offset: const Offset(5.0, 5.0),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: _isDarkTheme ? _darkTheme : _lightTheme,

    home: Scaffold(
        appBar: AppBar(
          actions: [
            IconButton(
              icon: const Icon(Icons.home),
              onPressed: () {
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (context) => const WelcomePage()), // Replace with your main page
                      (route) => false,
                );
              },
            ),
            IconButton(
              icon: const Icon(Icons.refresh),
              onPressed: resetGame,
            ),
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                'Tic Tac Toe - Level 8',
                style: TextStyle(
                  fontSize: 64,
                  fontWeight: FontWeight.bold,
                  foreground: Paint()
                    ..shader = const LinearGradient(
                      colors: <Color>[Colors.blue, Colors.purple], // Your gradient colors
                    ).createShader(
                      const Rect.fromLTWH(0.0, 0.0, 300.0, 70.0), // Adjust rect size to cover the text
                    ),
                  shadows: [
                    Shadow(
                      color: _isDarkTheme ? Colors.white.withOpacity(0.3) : Colors.black.withOpacity(0.3),
                      offset: const Offset(-5, -5),
                      blurRadius: 10.0,
                    ),
                    Shadow(
                      color: Colors.black.withOpacity(0.3), // Additional shadow for depth
                      offset: const Offset(-5, -5), // Offset the additional shadow
                      blurRadius: 10.0, // Blur radius for additional shadow softness
                    ),
                  ],
                ),
              ),

              Text(
                winner == null ? 'Current Player: $currentPlayer' : 'Winner: $winner',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: _isDarkTheme ? Colors.white70 : Theme.of(context).colorScheme.secondary,
                ),
              ),

              SizedBox(height: screenHeight * 0.03),
              GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: boardSize,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                itemCount: board.length,
                shrinkWrap: true,
                itemBuilder: (context, index) => buildSquare(index),
              ),
              SizedBox(height: screenHeight * 0.03),

              const HuaweiBannerAdWidget(),
            ],
          ),

        ),

        floatingActionButton: FloatingActionButton(
          onPressed: () {
            setState(() {
              _isDarkTheme = !_isDarkTheme;
            });
          },
          backgroundColor: Theme.of(context).floatingActionButtonTheme.backgroundColor,

          child: Icon(
            _isDarkTheme ? Icons.wb_sunny : Icons.nightlight_round,
            color: Theme.of(context).floatingActionButtonTheme.foregroundColor,),
        ),
      ),
    );
  }


  void showWinnerDialog() {
    _playSound('vanessa.mp3');

    // Show interstitial ad when a player wins
    _myInterstitialAd.showHuaweiAd(); // Show the ad here


    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: _isDarkTheme ? _darkTheme.dialogBackgroundColor : _lightTheme.dialogBackgroundColor,
        title: Text(
          winner == 'X' ? 'Winner!' : 'O Wins!',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: _isDarkTheme ? Colors.pink : Colors.pink[800],
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset('images/win.png'),
            const SizedBox(height: 20),
            Text(
              winner == 'X' ? 'Whaooooh! Congratulations, you win!' : 'Try again!',
              style: TextStyle(
                fontSize: 16,
                color: _isDarkTheme ? Colors.white70 : Colors.black87,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: [
          if (winner == 'X') ...[
            SizedBox(
              width: 300,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  resetGame();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purpleAccent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                ),
                child: const Text(
                  'Play Again',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16.0,
                  ),
                ),
              ),
            ),
            SizedBox(
              width: 300,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const LevelOnePage()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.pink,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                ),
                child: const Text(
                  'Next Level',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16.0,
                  ),
                ),
              ),
            ),
          ] else ...[
            SizedBox(
              width: 300,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  resetGame();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purpleAccent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                ),
                child: const Text(
                  'Play Again',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16.0,
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  void showOWinsDialog() {
    _playSound('win.mp3');
    // Show interstitial ad when a player wins
    _myInterstitialAd.showHuaweiAd(); // Show the ad here

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: _isDarkTheme ? _darkTheme.dialogBackgroundColor : _lightTheme.dialogBackgroundColor,
        title: Text(
          'O Wins!',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: _isDarkTheme ? Colors.pink : Colors.pink[800],
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset('images/win.png'),
            const SizedBox(height: 20),
            const Text(
              'Try again!',
              style: TextStyle(
                fontSize: 16,
                color: Colors.white70,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: [
          SizedBox(
            width: 300,
            child: ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                resetGame();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purpleAccent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
              ),
              child: const Text(
                'Play Again',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16.0,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void showDrawDialog() {
    _playSound('game_over.mp3'); // Play a sound for a draw
    // Show interstitial ad when a player wins
    _myInterstitialAd.showHuaweiAd(); // Show the ad here

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: _isDarkTheme ? _darkTheme.dialogBackgroundColor : _lightTheme.dialogBackgroundColor,
        title: Text(
          'Draw!',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: _isDarkTheme ? Colors.pink : Colors.pink[800],
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset('images/draw.png'), // Use an image for draw
            const SizedBox(height: 20),
            const Text(
              'It\'s a draw! Try again!',
              style: TextStyle(
                fontSize: 16,
                color: Colors.white70,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: [
          SizedBox(
            width: 300,
            child: ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                resetGame();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purpleAccent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
              ),
              child: const Text(
                'Play Again',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16.0,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _playSound(String soundFile) async {
    try {
      await _audioPlayer.play(AssetSource(soundFile));
    } catch (e) {
      if (kDebugMode) {
        print("Error playing sound: $e");
      }
    }
  }

}
