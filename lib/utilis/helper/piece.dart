enum ChessPieceType { pawn, rook, knight, bishop, queen, king }

enum PieceColor { white, black }

class ChessPiece {
  final ChessPieceType type;
  final PieceColor color;

  const ChessPiece({
    required this.type,
    required this.color,
  });

  bool get isWhite => color == PieceColor.white;
}

class ChessAssets {
  static const _basePath = 'assets/images';

  static String pieceAsset(
      ChessPieceType type,
      PieceColor color,
      ) {
    final piece = switch (type) {
      ChessPieceType.pawn => 'pawn',
      ChessPieceType.rook => 'rook',
      ChessPieceType.knight => 'knight',
      ChessPieceType.bishop => 'bishop',
      ChessPieceType.queen => 'queen',
      ChessPieceType.king => 'king',
    };

    final clr = color == PieceColor.white ? 'white' : 'black';

    return '$_basePath/${piece}_$clr.svg';
  }
}

