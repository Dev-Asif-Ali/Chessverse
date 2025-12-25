import '../../models/chess_piece.dart';
import '../helper/service/board_utilis.dart';
import 'move_validator.dart';


bool isKingInCheck(List<List<ChessPiece?>> board, bool isWhite) {
  int kr = -1, kc = -1;

  for (int r = 0; r < 8; r++) {
    for (int c = 0; c < 8; c++) {
      final p = board[r][c];
      if (p != null &&
          p.type == ChessPieceType.king &&
          p.isWhite == isWhite) {
        kr = r;
        kc = c;
      }
    }
  }

  for (int r = 0; r < 8; r++) {
    for (int c = 0; c < 8; c++) {
      final p = board[r][c];
      if (p == null || p.isWhite == isWhite) continue;

      if (MoveValidator.isValidMove(
        piece: p,
        fromRow: r,
        fromCol: c,
        toRow: kr,
        toCol: kc,
        board: board,
      )) return true;
    }
  }

  return false;
}

bool isCheckmate(List<List<ChessPiece?>> board, bool isWhite) {
  if (!isKingInCheck(board, isWhite)) return false;

  for (int r = 0; r < 8; r++) {
    for (int c = 0; c < 8; c++) {
      final p = board[r][c];
      if (p == null || p.isWhite != isWhite) continue;

      for (int tr = 0; tr < 8; tr++) {
        for (int tc = 0; tc < 8; tc++) {
          if (!MoveValidator.isValidMove(
            piece: p,
            fromRow: r,
            fromCol: c,
            toRow: tr,
            toCol: tc,
            board: board,
          )) continue;

          final copy = BoardUtils.deepCopyBoard(board);
          copy[tr][tc] = p;
          copy[r][c] = null;

          if (!isKingInCheck(copy, isWhite)) return false;
        }
      }
    }
  }
  return true;
}
