
import '../../models/chess_piece.dart';

class MoveValidator {
  static bool isValidMove({
    required ChessPiece piece,
    required int fromRow,
    required int fromCol,
    required int toRow,
    required int toCol,
    required List<List<ChessPiece?>> board,
  }) {
    // ❌ Same square
    if (fromRow == toRow && fromCol == toCol) return false;

    // ❌ Own piece blocking target
    final target = board[toRow][toCol];
    if (target != null && target.isWhite == piece.isWhite) {
      return false;
    }

    switch (piece.type) {
      case ChessPieceType.pawn:
        return _pawn(piece, fromRow, fromCol, toRow, toCol, board);
      case ChessPieceType.rook:
        return _rook(fromRow, fromCol, toRow, toCol, board);
      case ChessPieceType.knight:
        return _knight(fromRow, fromCol, toRow, toCol);
      case ChessPieceType.bishop:
        return _bishop(fromRow, fromCol, toRow, toCol, board);
      case ChessPieceType.queen:
        return _rook(fromRow, fromCol, toRow, toCol, board) ||
            _bishop(fromRow, fromCol, toRow, toCol, board);
      case ChessPieceType.king:
        return (fromRow - toRow).abs() <= 1 &&
            (fromCol - toCol).abs() <= 1;
    }
  }

  // ---------------- PIECE LOGIC ----------------

  static bool _pawn(
      ChessPiece piece,
      int fromRow,
      int fromCol,
      int toRow,
      int toCol,
      List<List<ChessPiece?>> board,
      ) {
    final direction = piece.isWhite ? -1 : 1;
    final startRow = piece.isWhite ? 6 : 1;

    // 1️⃣ One square forward
    if (fromCol == toCol &&
        toRow == fromRow + direction &&
        board[toRow][toCol] == null) {
      return true;
    }

    // 2️⃣ Two squares forward (first move only)
    if (fromCol == toCol &&
        fromRow == startRow &&
        toRow == fromRow + 2 * direction &&
        board[fromRow + direction][toCol] == null &&
        board[toRow][toCol] == null) {
      return true;
    }

    // 3️⃣ Diagonal capture
    if ((toCol - fromCol).abs() == 1 &&
        toRow == fromRow + direction &&
        board[toRow][toCol] != null &&
        board[toRow][toCol]!.isWhite != piece.isWhite) {
      return true;
    }

    return false;
  }


  static bool _rook(
      int fr,
      int fc,
      int tr,
      int tc,
      List<List<ChessPiece?>> board,
      ) {
    if (fr != tr && fc != tc) return false;

    final rStep = tr.compareTo(fr);
    final cStep = tc.compareTo(fc);

    int r = fr + rStep;
    int c = fc + cStep;

    while (r != tr || c != tc) {
      if (board[r][c] != null) return false;
      r += rStep;
      c += cStep;
    }

    return true;
  }

  static bool _bishop(
      int fr,
      int fc,
      int tr,
      int tc,
      List<List<ChessPiece?>> board,
      ) {
    if ((fr - tr).abs() != (fc - tc).abs()) return false;

    final rStep = tr.compareTo(fr);
    final cStep = tc.compareTo(fc);

    int r = fr + rStep;
    int c = fc + cStep;

    while (r != tr && c != tc) {
      if (board[r][c] != null) return false;
      r += rStep;
      c += cStep;
    }

    return true;
  }

  static bool _knight(
      int fr,
      int fc,
      int tr,
      int tc,
      ) {
    final r = (fr - tr).abs();
    final c = (fc - tc).abs();
    return (r == 2 && c == 1) || (r == 1 && c == 2);
  }
}
