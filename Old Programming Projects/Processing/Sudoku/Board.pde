class Board {
  ArrayList<ArrayList<BigSquare>> bSquare;
  int[][] iBoard;
  int bSquareLength;
  String fileName;

  Board() {
    start();
  }
  void start() 
  {
    bSquare = new ArrayList<ArrayList<BigSquare>>();
    iBoard = new int[9][9];
    bSquareLength = 100;
    fileName = "board.csv";

    for (int a = 0; a < 3; a++) {
      bSquare.add(new ArrayList<BigSquare>());
      for (int b = 0; b < 3; b++) {
        bSquare.get(a).add(new BigSquare(a*bSquareLength, b*bSquareLength));
      }
    }

    Table boardFile = loadTable(fileName);
    for (int i = 0; i < boardFile.getRowCount(); i++) {
      for (int j = 0; j < boardFile.getColumnCount(); j++) {
        iBoard[i][j] = boardFile.getRow(i).getInt(j);
      }
    }

    initBoard();
  }
  void initBoard() {
    for (int a = 0; a < bSquare.size(); a++) { //bX
      for (int b = 0; b < bSquare.get(a).size(); b++) { //bY
        for (int c = 0; c < bSquare.get(a).get(b).sSquare.size(); c++) { //sX
          for (int d = 0; d < bSquare.get(a).get(b).sSquare.get(c).size(); d++) { //sY  
            if (iBoard[(3 * a) + c][(3 * b) + d] != 0) {
              SmallSquare currentSquare = getSmallSquare(b, a, d, c);
              currentSquare.setValue(iBoard[(3 * a) + c][(3 * b) + d]);
              setValue(b, a, d, c, iBoard[(3 * a) + c][(3 * b) + d]);
            }
          }
        }
      }
    }
  }

  SmallSquare getSmallSquare(int bX, int bY, int sX, int sY) {
    return bSquare.get(bX).get(bY).sSquare.get(sX).get(sY);
  }

  ArrayList<ArrayList<Integer>> getSquare(int bX, int bY, int sX, int sY) {
    ArrayList<ArrayList<Integer>> square = new ArrayList<ArrayList<Integer>>();

    for (int a = 0; a < bSquare.get(bX).get(bY).sSquare.size(); a++) {
      for (int b = 0; b < bSquare.get(bX).get(bY).sSquare.get(a).size(); b++) {
        ArrayList<Integer> current = new ArrayList<Integer>();
        current.add(bX);
        current.add(bY);
        current.add(a);
        current.add(b);

        square.add(current);
      }
    }

    return square;
  }



  ArrayList<ArrayList<Integer>> getVertical(int bX, int bY, int sX, int sY) {
    ArrayList<ArrayList<Integer>> vertical = new ArrayList<ArrayList<Integer>>();

    for (int a = 0; a < bSquare.get(bX).size(); a++) {
      for (int b = 0; b < bSquare.get(bX).get(a).sSquare.size(); b++) {
        if (a != bY) {
          ArrayList<Integer> current = new ArrayList<Integer>();
          current.add(bX);
          current.add(a);
          current.add(sX);
          current.add(b);

          vertical.add(current);
        }
      }
    }
    return vertical;
  }

  ArrayList<ArrayList<Integer>> getHorizontal(int bX, int bY, int sX, int sY) {
    ArrayList<ArrayList<Integer>> horizontal = new ArrayList<ArrayList<Integer>>();

    for (int a = 0; a < bSquare.size(); a++) {
      for (int b = 0; b < bSquare.get(a).get(bY).sSquare.size(); b++) {
        if (a != bX) {
          ArrayList<Integer> current = new ArrayList<Integer>();
          current.add(a);
          current.add(bY);
          current.add(b);
          current.add(sY);

          horizontal.add(current);
        }
      }
    }
    return horizontal;
  }

  ArrayList<ArrayList<ArrayList<Integer>>> getSquareVerticalHorizontal(int bX, int bY, int sX, int sY) {
    ArrayList<ArrayList<ArrayList<Integer>>> squareVerticalHorizontal = new ArrayList<ArrayList<ArrayList<Integer>>>();

    ArrayList<ArrayList<Integer>> square = getSquare(bX, bY, sX, sY);
    squareVerticalHorizontal.add(square);

    ArrayList<ArrayList<Integer>> vertical = getVertical(bX, bY, sX, sY);
    squareVerticalHorizontal.add(vertical);

    ArrayList<ArrayList<Integer>> horizontal = getHorizontal(bX, bY, sX, sY);
    squareVerticalHorizontal.add(horizontal);

    return squareVerticalHorizontal;
  }
  void setValue(int bX, int bY, int sX, int sY, int v) {
    ArrayList<ArrayList<ArrayList<Integer>>> squareVerticalHorizontal = new ArrayList<ArrayList<ArrayList<Integer>>>();
    squareVerticalHorizontal = getSquareVerticalHorizontal(bX, bY, sX, sY);

    for (int a = 0; a < squareVerticalHorizontal.size(); a++) {
      for (int b = 0; b < squareVerticalHorizontal.get(a).size(); b++) {
        int current_bX = squareVerticalHorizontal.get(a).get(b).get(0);
        int current_bY = squareVerticalHorizontal.get(a).get(b).get(1);
        int current_sX = squareVerticalHorizontal.get(a).get(b).get(2);
        int current_sY = squareVerticalHorizontal.get(a).get(b).get(3);

        SmallSquare current = getSmallSquare(current_bX, current_bY, current_sX, current_sY);
        current.possibleNumbers[v-1] = 0;
      }
    }
  }

  void revertValue(int bX, int bY, int sX, int sY, int v) {
    ArrayList<ArrayList<ArrayList<Integer>>> squareVerticalHorizontal = new ArrayList<ArrayList<ArrayList<Integer>>>();
    squareVerticalHorizontal = getSquareVerticalHorizontal(bX, bY, sX, sY);

    for (int a = 0; a < squareVerticalHorizontal.size(); a++) {
      for (int b = 0; b < squareVerticalHorizontal.get(a).size(); b++) {
        int current_bX = squareVerticalHorizontal.get(a).get(b).get(0);
        int current_bY = squareVerticalHorizontal.get(a).get(b).get(1);
        int current_sX = squareVerticalHorizontal.get(a).get(b).get(2);
        int current_sY = squareVerticalHorizontal.get(a).get(b).get(3);

        boolean isPossible = checkIfPossible(current_bX, current_bY, current_sX, current_sY, v);
        if (isPossible) {
          if (bSquare.get(current_bX).get(current_bY).sSquare.get(current_sX).get(current_sY).value != 0) {
            isPossible = false;
          } else {
            bSquare.get(current_bX).get(current_bY).sSquare.get(current_sX).get(current_sY).possibleNumbers[v-1] = 1;
          }
        }
      }
    }
  }

  boolean checkIfPossible(int bX, int bY, int sX, int sY, int v) {
    if (v == 0) {
      return true;
    }
    ArrayList<ArrayList<ArrayList<Integer>>> squareVerticalHorizontal = new ArrayList<ArrayList<ArrayList<Integer>>>();
    squareVerticalHorizontal = getSquareVerticalHorizontal(bX, bY, sX, sY);

    for (int a = 0; a < squareVerticalHorizontal.size(); a++) {
      for (int b = 0; b < squareVerticalHorizontal.get(a).size(); b++) {
        int current_bX = squareVerticalHorizontal.get(a).get(b).get(0);
        int current_bY = squareVerticalHorizontal.get(a).get(b).get(1);
        int current_sX = squareVerticalHorizontal.get(a).get(b).get(2);
        int current_sY = squareVerticalHorizontal.get(a).get(b).get(3);

        SmallSquare current = getSmallSquare(current_bX, current_bY, current_sX, current_sY);
        if (current.value == v) {
          return false;
        }
      }
    }
    return true;
  }

  void calcChance() {
    for (int bX = 0; bX < bSquare.size(); bX++) {
      for (int bY = 0; bY < bSquare.get(bX).size(); bY++) {
        for (int sX = 0; sX < bSquare.get(bX).get(bY).sSquare.size(); sX++) {
          for (int sY = 0; sY < bSquare.get(bX).get(bY).sSquare.get(sX).size(); sY++) {
            SmallSquare currentEvaluated = bSquare.get(bX).get(bY).sSquare.get(sX).get(sY);

            for (int i = 0; i < 9; i++) {
              if (currentEvaluated.possibleNumbers[i] == 1) {
                float chance = 0;

                ArrayList<ArrayList<Integer>> square = getSquare(bX, bY, sX, sY);
                for (int j = 0; j < square.size(); j++) {
                  int current_bX = square.get(j).get(0);
                  int current_bY = square.get(j).get(1);
                  int current_sX = square.get(j).get(2);
                  int current_sY = square.get(j).get(3);

                  SmallSquare current = getSmallSquare(current_bX, current_bY, current_sX, current_sY);

                  if (current.possibleNumbers[i] == 1) {
                    if (current.value == 0) {
                      chance++;
                    }
                  }
                }

                if (chance > 1) {
                  ArrayList<ArrayList<Integer>> vertical = getVertical(bX, bY, sX, sY);
                  ArrayList<ArrayList<Integer>> horizontal = getHorizontal(bX, bY, sX, sY);

                  ArrayList<ArrayList<ArrayList<Integer>>> verticalHorizontal = new ArrayList<ArrayList<ArrayList<Integer>>>();
                  verticalHorizontal.add(vertical);
                  verticalHorizontal.add(horizontal);

                  for (int j = 0; j < verticalHorizontal.size(); j++) {
                    for (int k = 0; k < verticalHorizontal.get(j).size(); k++) {
                      int current_bX = verticalHorizontal.get(j).get(k).get(0);
                      int current_bY = verticalHorizontal.get(j).get(k).get(1);
                      int current_sX = verticalHorizontal.get(j).get(k).get(2);
                      int current_sY = verticalHorizontal.get(j).get(k).get(3);

                      SmallSquare current = getSmallSquare(current_bX, current_bY, current_sX, current_sY);

                      if (current.possibleNumbers[i] == 1) {
                        if (current.value == 0) {
                          chance++;
                        }
                      }
                    }
                  }
                }
                currentEvaluated.valueChance[i] = chance;
              }
            }
          }
        }
      }
    }
  }
}