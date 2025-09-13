
import 'package:flutter/material.dart';

void main() {
  runApp(const TicTacToeApp());
}

class TicTacToeApp extends StatelessWidget {
  const TicTacToeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'XO - Tic Tac Toe',
      theme: ThemeData(
        primarySwatch: Colors.red,
      ),
      home: const HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  
  List<String> board = List.generate(9, (_) => '');
  String currentPlayer = 'X';
  bool gameOver = false;
  String resultMessage = '';

  
  final List<List<int>> winPatterns = const [
    [0, 1, 2],
    [3, 4, 5],
    [6, 7, 8],
    [0, 3, 6],
    [1, 4, 7],
    [2, 5, 8],
    [0, 4, 8],
    [2, 4, 6],
  ];

  void resetBoard() {
    setState(() {
      board = List.generate(9, (_) => '');
      currentPlayer = 'X';
      gameOver = false;
      resultMessage = '';
    });
  }

  void makeMove(int index) {
    if (board[index] != '' || gameOver) return;

    setState(() {
      board[index] = currentPlayer;
      _checkGameState();
      if (!gameOver) {
        currentPlayer = (currentPlayer == 'X') ? 'O' : 'X';
      }
    });
  }

  void _checkGameState() {
    
    for (var pattern in winPatterns) {
      final a = pattern[0], b = pattern[1], c = pattern[2];
      if (board[a] != '' && board[a] == board[b] && board[b] == board[c]) {
        gameOver = true;
        resultMessage = 'oyuncu${board[a]} kazandi!';
        _showResultDialog(resultMessage);
        return;
      }
    }

    
    if (!board.contains('')) {
      gameOver = true;
      resultMessage ='beraberlik!';
      _showResultDialog(resultMessage);
    }
  }

  void _showResultDialog(String message) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: const Text('oyun bitti'),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              resetBoard();
            },
            child: const Text(' tekrar oynatma'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              
            },
            child: const Text('çikis'),
          ),
        ],
      ),
    );
  }

  Widget buildCell(int index) {
  return GestureDetector(
    onTap: () => makeMove(index),
    child: Container(
      margin: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: board[index] == '' ? Colors.white : Colors.grey[300],
        border: Border.all(color: Colors.red, width: 2),
      ),
      child: Center(
        child: Text(
          board[index],
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: board[index] == 'X' ? Colors.purple : Colors.red,
          ),
        ),
      ),
    ),
  );
}

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tic Tac Toe'),
        backgroundColor: Colors.pink,
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: resetBoard,
            icon: const Icon(Icons.refresh),
            tooltip: 'tekrar oyna ',
          ),
        ],
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          const SizedBox(height: 16),
          Text(
            ' oyuncu $currentPlayer',
            style: const TextStyle(fontSize: 20),
          ),
          const SizedBox(height: 16),
          
          AspectRatio(
  aspectRatio: 1,
  child: Center(
    child: Container(
      decoration: BoxDecoration(
        shape: BoxShape.rectangle,
        color: const Color.fromARGB(255, 152, 113, 126), 
        border: Border.all(color: const Color.fromARGB(255, 223, 17, 17), width: 3),
      ),
    
      
        child: GridView.builder(
    
          itemCount: 9,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3, // 3x3
          ),
          itemBuilder: (_, index) => buildCell(index),
        ),
      ),
    ),
  
),
          const SizedBox(height: 8),
          if (gameOver)
            Text(
              resultMessage,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24),
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: resetBoard,
                    icon: const Icon(Icons.replay),
                    label: const Text('tekrar oynatma'),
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