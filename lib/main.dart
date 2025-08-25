import 'package:flutter/material.dart';
import 'package:tic/level_eight.dart';
import 'package:tic/level_seven.dart';
import 'package:tic/level_six.dart';
import 'level_five.dart';
import 'level_two.dart';
import 'level_four.dart';
import 'level_one.dart';
import 'level_three.dart';
import 'package:huawei_ads/huawei_ads.dart' as huawei_ads;


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Initialize Huawei Ads
  await huawei_ads.HwAds.init();
  runApp(const TicTacToeApp());
}

class TicTacToeApp extends StatelessWidget {
  const TicTacToeApp({super.key,});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: '',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const WelcomePage(),
    );
  }
}

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key,});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Tic Tac Toe',
                style: TextStyle(
                  fontSize: 64,
                  fontWeight: FontWeight.bold,
                  foreground: Paint()
                    ..shader = const LinearGradient(
                      colors: <Color>[Colors.blue, Colors.purple],
                    ).createShader(const Rect.fromLTWH(0.0, 0.0, 200.0, 70.0)),
                ),
              ),
              const SizedBox(height: 16),
              Image.asset(
                'images/tic.png', // Replace with your image asset path
                width: 400, // Adjust width as needed
                height: 400, // Adjust height as needed
              ),
              const SizedBox(height: 16),
              const Text(
                'Choose Level To Play',
                style: TextStyle(
                    fontSize: 18,
                    color: Colors.blueGrey
                ),
              ),
              SizedBox(height: screenHeight * 0.02),
              // Buttons
              SizedBox(
                width: 370,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const LevelOnePage()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple[100],
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  label: const Text('Level One 1', style: TextStyle(fontSize: 16,color: Colors.white70),),
                  icon: const Icon(Icons.arrow_forward),
                ),
              ),
              SizedBox(height: screenHeight * 0.02),
              SizedBox(
                width: 370,
                height: 40,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const LevelTwoPage()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple[200],
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  icon: const Icon(Icons.arrow_forward),
                  label: const Text(
                    'Level Two 2',
                    style: TextStyle(fontSize: 16,color: Colors.white),
                  ),
                ),
              ),
              SizedBox(height: screenHeight * 0.02),
              SizedBox(
                width: 370,
                height: 50,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const LevelThreePage()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple[300],
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  icon: const Icon(Icons.arrow_forward),
                  label: const Text(
                    'Level Three 3',
                    style: TextStyle(fontSize: 17,color: Colors.white),
                  ),
                ),
              ),
              SizedBox(height: screenHeight * 0.02),
              SizedBox(
                width: 370,
                height: 60,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const LevelFourPage()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple[400],
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                      side: const BorderSide(color: Colors.lightBlueAccent,
                          width: 2),
                    ),
                  ),
                  icon: const Icon(Icons.arrow_forward),
                  label: const Text(
                    'Level Four 4',
                    style: TextStyle(fontSize: 20,color: Colors.white),
                  ),
                ),
              ),
              SizedBox(height: screenHeight * 0.02),
              SizedBox(
                width: 370,
                height: 70,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const LevelFivePage()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple, // Green color
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                      side: const BorderSide(color: Colors.lightBlueAccent,
                          width: 2),
                    ),
                    elevation: 5,
                  ),
                  icon: const Icon(Icons.arrow_forward),
                  label: const Text(
                    'Level Five 5',
                    style: TextStyle(fontSize: 22,color: Colors.white),
                  ),
                ),
              ),
              SizedBox(height: screenHeight * 0.02),

              SizedBox(
                width: 370,
                height: 70,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const LevelSixPage()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple, // Green color
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                      side: const BorderSide(color: Colors.lightBlueAccent,
                          width: 2),
                    ),
                    elevation: 5,
                  ),
                  icon: const Icon(Icons.arrow_forward),
                  label: const Text(
                    'Level Five 6',
                    style: TextStyle(fontSize: 22,color: Colors.white),
                  ),
                ),
              ),
              SizedBox(height: screenHeight * 0.02),

              SizedBox(
                width: 370,
                height: 70,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const LevelSevenPage()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple, // Green color
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                      side: const BorderSide(color: Colors.lightBlueAccent,
                          width: 2),
                    ),
                    elevation: 5,
                  ),
                  icon: const Icon(Icons.arrow_forward),
                  label: const Text(
                    'Level Five 7',
                    style: TextStyle(fontSize: 22,color: Colors.white),
                  ),
                ),
              ),
              SizedBox(height: screenHeight * 0.02),

              SizedBox(
                width: 370,
                height: 70,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const LevelEightPage()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple, // Green color
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                      side: const BorderSide(color: Colors.lightBlueAccent,
                          width: 2),
                    ),
                    elevation: 5,
                  ),
                  icon: const Icon(Icons.arrow_forward),
                  label: const Text(
                    'Level Five 8',
                    style: TextStyle(fontSize: 22,color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

}
