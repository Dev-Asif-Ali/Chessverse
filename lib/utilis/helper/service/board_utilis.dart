import '../../../models/chess_piece.dart';

class BoardUtils {
  static List<List<ChessPiece?>> deepCopyBoard(
      List<List<ChessPiece?>> board,
      ) {
    return List.generate(
      8,
          (r) => List.generate(
        8,
            (c) {
          final piece = board[r][c];
          if (piece == null) return null;

          return ChessPiece(
            type: piece.type,
            isWhite: piece.isWhite,
            hasMoved: piece.hasMoved,
          );
        },
      ),
    );
  }
}
