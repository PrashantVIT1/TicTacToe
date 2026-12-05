import 'dart:async';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}

// ================= SPLASH SCREEN =================

class SplashScreen extends StatefulWidget {
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? splashTimer;

  @override
  void initState() {
    super.initState();

    splashTimer = Timer(const Duration(seconds: 2), () {
      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => HomePage(),
        ),
      );
    });
  }

  @override
  void dispose() {
    splashTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[900],
      body: SafeArea(
        child: Stack(
          children: [
            // Title at the top
            Positioned(
              top: 35,
              left: 0,
              right: 0,
              child: Text(
                'TIC TAC TOE',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 25,
                  fontFamily: 'monospace',
                  fontWeight: FontWeight.bold,
                  letterSpacing: 4,
                ),
              ),
            ),

            // Existing icon in a circular frame
            Center(
              child: Container(
                width: 110,
                height: 110,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.grey[800],
                  border: Border.all(
                    color: Colors.grey[700]!,
                    width: 8,
                  ),
                ),
                padding: const EdgeInsets.all(3),
                child: ClipOval(
                  child: Image.asset(
                    'assets/icon/app_icon.png',
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ================= GAME SCREEN =================

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool ohTurn = true;
  bool gameOver = false;

  List<String> displayExOh = ['', '', '', '', '', '', '', '', ''];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[800],
      body: Center(
        child: SizedBox(
          width: 350,
          height: 350,
          child: GridView.builder(
            padding: EdgeInsets.zero,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 9,
            gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              childAspectRatio: 1,
            ),
            itemBuilder: (BuildContext context, int index) {
              return GestureDetector(
                onTap: () {
                  _tapped(index);
                },
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey[700]!),
                  ),
                  child: Center(
                    child: Text(
                      displayExOh[index],
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 40,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  // Handle cell tap
  void _tapped(int index) {
    if (gameOver) return;

    if (displayExOh[index] == '') {
      setState(() {
        if (ohTurn) {
          displayExOh[index] = 'O';
        } else {
          displayExOh[index] = 'X';
        }

        ohTurn = !ohTurn;

        _checkWinner();
      });
    }
  }

  // Check for winner
  void _checkWinner() {
    // Check rows
    for (int i = 0; i < 9; i += 3) {
      if (displayExOh[i] == displayExOh[i + 1] &&
          displayExOh[i] == displayExOh[i + 2] &&
          displayExOh[i] != '') {
        gameOver = true;
        _showWinDialog(displayExOh[i]);
        return;
      }
    }

    // Check columns
    for (int i = 0; i < 3; i++) {
      if (displayExOh[i] == displayExOh[i + 3] &&
          displayExOh[i] == displayExOh[i + 6] &&
          displayExOh[i] != '') {
        gameOver = true;
        _showWinDialog(displayExOh[i]);
        return;
      }
    }

    // Check first diagonal
    if (displayExOh[0] == displayExOh[4] &&
        displayExOh[0] == displayExOh[8] &&
        displayExOh[0] != '') {
      gameOver = true;
      _showWinDialog(displayExOh[0]);
      return;
    }

    // Check second diagonal
    if (displayExOh[2] == displayExOh[4] &&
        displayExOh[2] == displayExOh[6] &&
        displayExOh[2] != '') {
      gameOver = true;
      _showWinDialog(displayExOh[2]);
      return;
    }

    // Check draw
    if (!displayExOh.contains('')) {
      gameOver = true;
      _showDrawDialog();
    }
  }

  // Winner dialog
  void _showWinDialog(String winner) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('WINNER IS: $winner'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                _resetGame();
              },
              child: const Text('Play Again'),
            ),
          ],
        );
      },
    );
  }

  // Draw dialog
  void _showDrawDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('DRAW!'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                _resetGame();
              },
              child: const Text('Play Again'),
            ),
          ],
        );
      },
    );
  }

  // Reset game
  void _resetGame() {
    setState(() {
      displayExOh = ['', '', '', '', '', '', '', '', ''];
      ohTurn = true;
      gameOver = false;
    });
  }
}