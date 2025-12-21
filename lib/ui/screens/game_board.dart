import 'package:flutter/material.dart';
import '../../models/chess_piece.dart';
import '../../utilis/helper/service/board_helper.dart';
import '../../utilis/helper/service/board_initializer.dart';
import '../components/square.dart';


class GameBoard extends StatefulWidget {
  const GameBoard({super.key});

  @override
  State<GameBoard> createState() => _GameBoardState();
}

class _GameBoardState extends State<GameBoard> {
  late List<List<ChessPiece?>> board;

  @override
  void initState() {
    super.initState();
    board = initializeBoard();
  }

  ChessPiece? selectedPiece;
  int? selectedRow;
  int? selectedCol;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chessverse'),
        centerTitle: true,
      ),
      body: GridView.builder(
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate:
        const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 8),
        itemCount: 64,
        itemBuilder: (context, index) {
          final row = index ~/ 8;
          final col = index % 8;

          return Square(
            isWhiteSquare: BoardHelper.isWhiteSquare(row, col),
            piece: board[row][col],
          );
        },
      ),
    );
  }
}
