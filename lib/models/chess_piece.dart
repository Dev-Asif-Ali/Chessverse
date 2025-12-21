enum ChessPieceType { pawn, rook, knight, bishop, queen, king }

class ChessPiece {
  final ChessPieceType type;
  final bool isWhite;

  const ChessPiece({
    required this.type,
    required this.isWhite,
  });

  String get imagePath {
    final color = isWhite ? 'white' : 'black';
    return 'assets/images/${type.name}.svg';
  }
}
