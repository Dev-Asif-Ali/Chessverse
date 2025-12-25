import 'package:chessverse/utilis/helper/theme/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../models/chess_piece.dart';

class Square extends StatelessWidget {
  final bool isWhiteSquare;
  final ChessPiece? piece;
  final bool isSelected;
  final bool isValidMove;
  final VoidCallback? onTap;

  const Square({
    super.key,
    required this.isWhiteSquare,
    required this.piece,
    required this.isSelected,
    required this.isValidMove,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: isSelected
              ? Colors.greenAccent
              : isWhiteSquare
              ? MyAppColors().foregroundColor
              : MyAppColors().backgroundColor,
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Chess piece
            if (piece != null)
              SvgPicture.asset(
                piece!.imagePath,
              ),

            // Valid move - empty square → black dot
            if (isValidMove && piece == null)
              Container(
                width: 18,
                height: 18,
                decoration: const BoxDecoration(
                  color: Colors.black54,
                  shape: BoxShape.circle,
                ),
              ),

            // Valid move - capture → red circle
            if (isValidMove && piece != null)
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.red,
                    width: 3,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}