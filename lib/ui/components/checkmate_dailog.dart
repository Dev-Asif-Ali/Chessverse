import 'package:flutter/material.dart';
import '../../utilis/logic/chess_game.dart';

void showCheckmateDialog(
    BuildContext context,
    VoidCallback onTap,
    ChessGame game,
    ) {
  final winner = game.isWhiteTurn ? 'Black' : 'White';
  final winnerColor = winner == 'White' ? Colors.blue : Colors.black;

  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) {
      return AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        titlePadding: const EdgeInsets.only(top: 20),
        title: Column(
          children: [
            Icon(
              Icons.emoji_events,
              size: 48,
              color: winnerColor,
            ),
            const SizedBox(height: 8),
            const Text(
              'Checkmate ♟️',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 22,
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '$winner Wins!',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: winnerColor,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Well played. That was a decisive finish!',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14),
            ),
          ],
        ),
        actionsPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text('Close'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: winnerColor,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            onPressed: () {
              Navigator.pop(context);
              onTap();
            },
            child: const Text('Play Again'),
          ),
        ],
      );
    },
  );
}
