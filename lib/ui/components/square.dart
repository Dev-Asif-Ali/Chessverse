import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../models/chess_piece.dart';

class Square extends StatelessWidget {
  final bool isWhiteSquare;
  final ChessPiece? piece;

  const Square({
    super.key,
    required this.isWhiteSquare,
    required this.piece,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: isWhiteSquare ? Colors.grey[300] : Colors.grey[600],
      child: piece == null
          ? null
          : Center(
        child: SvgPicture.asset(
          piece!.imagePath,
          colorFilter: ColorFilter.mode(
            piece!.isWhite ? Colors.white : Colors.black,
            BlendMode.srcIn,
          ),
        ),
      ),
    );
  }
}
