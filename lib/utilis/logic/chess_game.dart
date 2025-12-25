import '../../models/chess_piece.dart';
import '../helper/service/board_initializer.dart';
import '../helper/service/board_utilis.dart';
import 'move_validator.dart';

import '../../models/chess_piece.dart';
import 'move_validator.dart';
import 'check_detection.dart';

class ChessGame {
  List<List<ChessPiece?>> board;
  bool isWhiteTurn = true;

  ChessPiece? selectedPiece;
  int? selectedRow, selectedCol;

  List<List<bool>> validMoves =
  List.generate(8, (_) => List.generate(8, (_) => false));

  ChessGame(this.board);

  void selectSquare(int row, int col) {
    final piece = board[row][col];
    if (piece == null || piece.isWhite != isWhiteTurn) return;

    selectedPiece = piece;
    selectedRow = row;
    selectedCol = col;

    _calculateLegalMoves();
  }

  bool tryMove(int row, int col) {
    if (!validMoves[row][col]) return false;

    board[row][col] = selectedPiece;
    board[selectedRow!][selectedCol!] = null;

    isWhiteTurn = !isWhiteTurn;
    clearSelection();
    return true;
  }

  void _calculateLegalMoves() {
    validMoves =
        List.generate(8, (_) => List.generate(8, (_) => false));

    for (int r = 0; r < 8; r++) {
      for (int c = 0; c < 8; c++) {
        if (!MoveValidator.isValidMove(
          piece: selectedPiece!,
          fromRow: selectedRow!,
          fromCol: selectedCol!,
          toRow: r,
          toCol: c,
          board: board,
        )) continue;

        // 🚨 SIMULATE MOVE
        final copy = BoardUtils.deepCopyBoard(board);
        copy[r][c] = selectedPiece;
        copy[selectedRow!][selectedCol!] = null;

        // 🚫 ILLEGAL if king still in check
        if (!isKingInCheck(copy, isWhiteTurn)) {
          validMoves[r][c] = true;
        }
      }
    }
  }

  void clearSelection() {
    selectedPiece = null;
    selectedRow = null;
    selectedCol = null;
    validMoves =
        List.generate(8, (_) => List.generate(8, (_) => false));
  }

  bool get inCheck => isKingInCheck(board, isWhiteTurn);
  bool get isMate => isCheckmate(board, isWhiteTurn);
}

