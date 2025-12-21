class BoardHelper {
  static bool isWhiteSquare(int row, int col) {
    return (row + col) % 2 == 0;
  }
}
