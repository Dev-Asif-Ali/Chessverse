import 'package:flutter/material.dart';
import '../../utilis/helper/service/board_helper.dart';
import '../../utilis/helper/service/board_initializer.dart';
import '../../utilis/logic/check_detection.dart';
import '../../utilis/logic/chess_game.dart';
import '../components/checkmate_dailog.dart';
import '../components/square.dart';

class GameBoard extends StatefulWidget {
  const GameBoard({super.key});

  @override
  State<GameBoard> createState() => _GameBoardState();
}

class _GameBoardState extends State<GameBoard> {
  late ChessGame game;

  @override
  void initState() {
    super.initState();
    game = ChessGame(initializeBoard());
  }

  @override
  Widget build(BuildContext context) {
    final inCheck = isKingInCheck(game.board, game.isWhiteTurn);
    final mate = isCheckmate(game.board, game.isWhiteTurn);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: mate
            ? Colors.black
            : inCheck
            ? Colors.red
            : Colors.blue,
        title: Text(
          'Chessverse',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: mate ? Colors.white : Colors.white,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(height: 12),

          Container(
            width: MediaQuery.of(context).size.width - 10,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.black),
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(10),
                topLeft: Radius.circular(10),
              ),
            ),
            child: Center(
              child: Text(
                game.isWhiteTurn ? "White's Turn" : "Black's Turn",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: game.isWhiteTurn ? Colors.black : Colors.grey[800],
                ),
              ),
            ),
          ),

          const SizedBox(height: 12),
          Expanded(
            child: GridView.builder(
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 8,
              ),
              itemCount: 64,
              itemBuilder: (context, index) {
                final row = index ~/ 8;
                final col = index % 8;
                return Square(
                  isWhiteSquare: BoardHelper.isWhiteSquare(row, col),
                  piece: game.board[row][col],
                  isSelected:
                      game.selectedRow == row && game.selectedCol == col,
                  onTap: () {
                    setState(() {
                      if (game.selectedPiece == null) {
                        game.selectSquare(row, col);
                      } else {
                        final moved = game.tryMove(row, col);

                        if (!moved) {
                          game.selectSquare(row, col);
                        }
                      }
                    });

                    // 🔥 AFTER the move & rebuild
                    if (isCheckmate(game.board, game.isWhiteTurn)) {
                      WidgetsBinding.instance.addPostFrameCallback((_) {
                        showCheckmateDialog(context, () {
                          setState(() {
                            game = ChessGame(initializeBoard());
                          });
                        }, game);
                      });
                    }
                  },
                  isValidMove: game.validMoves[row][col],
                );
              },
            ),
          ),
          Column(
            children: [

              Container(
                width: MediaQuery.of(context).size.width - 30,
                height: 40,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black54,
                  ),
                  onPressed: () {
                    setState(() {
                      game = ChessGame(initializeBoard());
                    });
                  },
                  child: Text(
                    "Reset Game",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 40),
        ],
      ),
    );
  }
}
