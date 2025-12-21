class Helper {
  bool isWhite (int index){
    int x = index ~/ 8; // for row
    int y = index % 8; // for column
    bool isWhite = (x+y) %2 == 0;
    return isWhite;
  }
}



