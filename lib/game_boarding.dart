import 'package:flutter/material.dart';
import 'package:tic_tac_toe/colors/app_colors.dart';

class GameBoarding extends StatefulWidget {
  final String playerSymbol;

  const GameBoarding({super.key, required this.playerSymbol});

  @override
  State<GameBoarding> createState() => _GameBoardingState();
}

class _GameBoardingState extends State<GameBoarding> {
  List<String?> board = List.filled(9, null);
  late bool isPlayerOneTurn;
  late String opponentSymbol;

  @override
  void initState() {
    super.initState();
    isPlayerOneTurn = true;
    opponentSymbol = widget.playerSymbol == 'X' ? 'O' : 'X';
  }

  void makeMove(int index) {
    if (board[index] == null) {
      setState(() {
        board[index] = isPlayerOneTurn ? widget.playerSymbol : opponentSymbol;
        isPlayerOneTurn = !isPlayerOneTurn;
      });
      checkWinner();
    }
  }

  void checkWinner() {
    List<List<int>> winningCombos = [
      [0, 1, 2],[3, 4, 5],[6, 7, 8],
      [0, 3, 6],[1, 4, 7],[2, 5, 8],
      [0, 4, 8],[2, 4, 6]
    ];

    for (var combo in winningCombos) {
      if (board[combo[0]] != null &&
          board[combo[0]] == board[combo[1]] &&
          board[combo[1]] == board[combo[2]]) {

        String winner = board[combo[0]]!;
        if (winner == widget.playerSymbol) {
          showWinner("You Won!");
        } else {
          showWinner("Opponent Won!");
        }
        return;
      }
    }

    if (!board.contains(null)) {
      showWinner("Draw");
    }
  }

  void showWinner(String message) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(message),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                board = List.filled(9, null);
                isPlayerOneTurn = true;
              });
            },
            child: const Text("Play Again"),
          ),
        ],
      ),
    );
  }

  Widget buildGameCell({required int index}) {
    return GestureDetector(
      onTap: () => makeMove(index),
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Colors.transparent, // مهم علشان الضغط يشتغل
        ),
        child: board[index] == null
            ? Container()
            : Image.asset(
                board[index] == 'X'
                    ? 'assets/images/X.png'
                    : 'assets/images/O.png',
                fit: BoxFit.contain,
              ),
      ),
    );
  }

  Widget buildHorizontalDivider() =>
      Container(height: 1, color: AppColors.blackColor);

  Widget buildVerticalDivider() =>
      Container(width: 1, color: AppColors.blackColor);

  Widget buildGameRow({required int startCellIndex}) {
    return Row(
      children: [
        Expanded(child: buildGameCell(index: startCellIndex)),
        buildVerticalDivider(),
        Expanded(child: buildGameCell(index: startCellIndex + 1)),
        buildVerticalDivider(),
        Expanded(child: buildGameCell(index: startCellIndex + 2)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.transparentColor,
        elevation: 0,
        title: Text(
          isPlayerOneTurn
              ? "${widget.playerSymbol}'s Turn"
              : "${opponentSymbol}'s Turn",
        ),
        centerTitle: true,
      ),
      backgroundColor: AppColors.cyanColor,
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.whiteColor,
                  borderRadius: BorderRadius.circular(44),
                ),
                child: Column(
                  children: [
                    Expanded(child: buildGameRow(startCellIndex: 0)),
                    buildHorizontalDivider(),
                    Expanded(child: buildGameRow(startCellIndex: 3)),
                    buildHorizontalDivider(),
                    Expanded(child: buildGameRow(startCellIndex: 6)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
