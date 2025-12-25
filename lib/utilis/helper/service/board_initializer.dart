
import '../../../models/chess_piece.dart';

List<List<ChessPiece?>> initializeBoard() {
  List<List<ChessPiece?>> board =
  List.generate(8, (_) => List.generate(8, (_) => null));

  // Pawns
  for (int i = 0; i < 8; i++) {
    board[1][i] =  ChessPiece(type: ChessPieceType.pawn, isWhite: false);
    board[6][i] = ChessPiece(type: ChessPieceType.pawn, isWhite: true);
  }

  // Rooks
  board[0][0] = ChessPiece(type: ChessPieceType.rook, isWhite: false);
  board[0][7] = ChessPiece(type: ChessPieceType.rook, isWhite: false);
  board[7][0] = ChessPiece(type: ChessPieceType.rook, isWhite: true);
  board[7][7] = ChessPiece(type: ChessPieceType.rook, isWhite: true);

  // Knights
  board[0][1] = ChessPiece(type: ChessPieceType.knight, isWhite: false);
  board[0][6] = ChessPiece(type: ChessPieceType.knight, isWhite: false);
  board[7][1] = ChessPiece(type: ChessPieceType.knight, isWhite: true);
  board[7][6] = ChessPiece(type: ChessPieceType.knight, isWhite: true);

  // Bishops
  board[0][2] = ChessPiece(type: ChessPieceType.bishop, isWhite: false);
  board[0][5] = ChessPiece(type: ChessPieceType.bishop, isWhite: false);
  board[7][2] = ChessPiece(type: ChessPieceType.bishop, isWhite: true);
  board[7][5] = ChessPiece(type: ChessPieceType.bishop, isWhite: true);

  // Queens
  board[0][3] = ChessPiece(type: ChessPieceType.queen, isWhite: false);
  board[7][3] = ChessPiece(type: ChessPieceType.queen, isWhite: true);

  // Kings
  board[0][4] = ChessPiece(type: ChessPieceType.king, isWhite: false);
  board[7][4] = ChessPiece(type: ChessPieceType.king, isWhite: true);

  return board;
}
