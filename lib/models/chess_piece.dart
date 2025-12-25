enum ChessPieceType { pawn, rook, knight, bishop, queen, king }

class ChessPiece {
  final ChessPieceType type;
  final bool isWhite;
  bool hasMoved;

   ChessPiece({
    required this.type,
    required this.isWhite,
    this.hasMoved = false,
  });

  String get imagePath {
    final prefix = isWhite ? 'w' : '';
    return 'assets/images/$prefix${type.name}.svg';
  }
}
