class Game {

  ArrayList<ArrayList<Piece>> column;
  int gravityCounter;

  int currentPiece = 1;

  Game() {
    column = new ArrayList<ArrayList<Piece>>();
    gravityCounter = 0;

    for (int b = 0; b < 10; b++) {
      ArrayList<Piece> row = new ArrayList<Piece>();
      for (int a = 0; a < 20; a++) {
        row.add(new Piece());
      }
      column.add(row);
    }
  }

  void draw() {
  }

  Piece getSquareData(int c, int r) {
    return column.get(c).get(r);
  }

  void setSquareData(int c, int r, int v) {
    column.get(c).get(r).value = v;
  }

  ArrayList<Integer> getCurrentSquare() {
    ArrayList<Integer> coord = new ArrayList<Integer>();
    for (int a = 0; a < 10; a++) {
      for (int b =0; b <20; b++) {
        if (getSquareData(a, b).value == 1) {
          coord.add(a);
          coord.add(b);
        }
      }
    }
    return coord;
  }

  int getBottomPiece(int col) {
    for (int a = 19; a >= 0; a--) {
      if (column.get(col).get(a).value == -1) {
        return a;
      }
    }
    return -1;
  }

  void gravity() {
    if (gravityCounter == 60) {
      for (int a = 9; a >= 0; a--) {
        for (int b = 19; b >= 0; b--) {
          if (getSquareData(a, b).value == 1) {
            if (checkPieceBelow(a, b)) {
              setSquareData(a, b+1, getSquareData(a, b).value);
              setSquareData(a, b, -1);
            }
          }
        }
      }
      gravityCounter = 0;
    }
    gravityCounter++;
  }

  boolean checkPieceBelow(int col, int row) {
    if (row == 19) {
      //bottom of board
      getSquareData(col, row).value = 0;
      newBlock();
      return false;
    } else if (getSquareData(col, row+1).value != -1) {
      //block below is filled
      getSquareData(col, row).value = 0;
      newBlock();
      return false;
    }
    return true;
  }

  boolean checkPieceLeftRight(String dir, int col, int row) {
    if (dir == "left") {
      if (col == 0) {
        return false;
      }
    } else if (dir == "right") {
      if ( col == 9) {
        return false;
      }
    }
    return true;
  }

  void newBlock() {
    column.get((int)random(0, 10)).get(0).value = 1;
    checkCompletedRow();
  }

  void move(String dir) {
    ArrayList<Integer> coord = getCurrentSquare();
    if (dir == "left") {
      if (checkPieceLeftRight("left", coord.get(0), coord.get(1))) {
        setSquareData(coord.get(0), coord.get(1), -1);
        setSquareData(coord.get(0)-1, coord.get(1), 1);
      }
    } else if (dir == "right") {
      if (checkPieceLeftRight("right", coord.get(0), coord.get(1))) {
        setSquareData(coord.get(0), coord.get(1), -1);
        setSquareData(coord.get(0)+1, coord.get(1), 1);
      }
    } else if (dir == "up") {
      int row = getBottomPiece(coord.get(0));
      setSquareData(coord.get(0), row, 0);
      setSquareData(coord.get(0), coord.get(1), -1);
      newBlock();
    }
  }

  void checkCompletedRow() {
    ArrayList<Boolean> completedRows = new ArrayList<Boolean>();

    for (int a = 19; a >= 0; a--) {
      boolean noEmptySpaces = true;
      for (int b = 9; b >= 0; b--) {
        if (getSquareData(b, a).value == -1) {
          noEmptySpaces = false;
        }
      }
      completedRows.add(noEmptySpaces);
    }
    println(completedRows);
    for (int a = completedRows.size()-1; a >= 0; a--) {
      println(a+": " + completedRows.get(a));
      if (completedRows.get(a) == true) {
        //clear completed row
        for (int b = 0; b < 10; b++) {
          setSquareData(b, 19-a, -1);
        }
        
        //shift all rows down
        //here
      }
    }
  }
}
