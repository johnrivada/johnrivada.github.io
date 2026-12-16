class Solver {
  Board board;
  ArrayList<ArrayList<Integer>> bInfo;

  int numOneSpot;
  ArrayList<Integer> numOneSpotIndexes;

  int numHundred;
  ArrayList<Integer> numHundredIndexes;

  ArrayList<ArrayList<Integer>> movesTaken = new ArrayList<ArrayList<Integer>>();
  ArrayList<ArrayList<Integer>> randomMovesTaken = new ArrayList<ArrayList<Integer>>();
  ArrayList<Integer> indexRandomMovesTaken = new ArrayList<Integer>();

  Solver(Board b) {
    board = b;
    bInfo = new ArrayList<ArrayList<Integer>>();
    numOneSpot = 0;
    numHundred = 0;
    for (int bX = 0; bX < board.bSquare.size(); bX++) {
      for (int bY = 0; bY < board.bSquare.get(bX).size(); bY++) {
        for (int sX = 0; sX < board.bSquare.get(bX).get(bY).sSquare.size(); sX++) {
          for (int sY = 0; sY < board.bSquare.get(bX).get(bY).sSquare.get(sX).size(); sY++) {
            if (board.getSmallSquare(bX, bY, sX, sY).value != 0) {
              ArrayList<Integer> move = new ArrayList<Integer>();
              move.add(bX);
              move.add(bY);
              move.add(sX);
              move.add(sY);
              movesTaken.add(move);
            }
          }
        }
      }
    }
  }

  void getInfo() {
    bInfo = new ArrayList<ArrayList<Integer>>();

    for (int bX = 0; bX < board.bSquare.size(); bX++) {
      for (int bY = 0; bY < board.bSquare.get(bX).size(); bY++) {
        for (int sX = 0; sX < board.bSquare.get(bX).get(bY).sSquare.size(); sX++) {
          for (int sY = 0; sY < board.bSquare.get(bX).get(bY).sSquare.get(sX).size(); sY++) {
            board.getSmallSquare(bX, bY, sX, sY).updateInfo();
            ArrayList<Integer> sInfo = new ArrayList<Integer>();
            sInfo.add(bX);
            sInfo.add(bY);
            sInfo.add(sX);
            sInfo.add(sY);

            ArrayList<Integer> sSquareInfo = new ArrayList<Integer>();
            sSquareInfo = board.getSmallSquare(bX, bY, sX, sY).getInfo();
            if (sSquareInfo != null) {
              for (int property : sSquareInfo) {
                sInfo.add(property);
              }

              bInfo.add(sInfo);
            }
          }
        }
      }
    }
  }

  void solve() {
    boolean changed = true;
    solve2(); //try simple solve until no more

    while (movesTaken.size() != 81) {
      solve3(); // add a random number then simple solve until no more
      if (movesTaken.size() == 81) {
        break;
      }
      //println("Random move: " + randomMovesTaken);
      //println("Index of random move: " + indexRandomMovesTaken);
      //println("Moves Taken: " + movesTaken.size());
      int difference = movesTaken.size() - indexRandomMovesTaken.get(indexRandomMovesTaken.size()-1);
      //println("Difference: " + difference);


      for (int i = 1; i <= difference; i++) {
        ArrayList<Integer> randomMove = movesTaken.get(movesTaken.size()-i);
        int bX = randomMove.get(0);
        int bY = randomMove.get(1);
        int sX = randomMove.get(2);
        int sY = randomMove.get(3);

        SmallSquare current = board.getSmallSquare(bX, bY, sX, sY);
        int value = current.value;
        int oldValue = current.value;
        if (current.value != 0) {
          if (current.possibleNumbers[value-1] == 1) {
            {
              oldValue = current.value; //store old value if its not 0
            }
          }
        }
        
        if (oldValue != 0) {
          board.revertValue(bX, bY, sX, sY, oldValue); //if old value was not 0, change percentages back
        }
        //board.setValue(bX, bY, sX, sY, 0); //change all other percents to 0%
        current.changeValue(0);  //change actual value
      }

      for (int i = 1; i<= difference; i++) {
        movesTaken.remove(movesTaken.size()-i);
      }
      
      board.start();
    }
  }

  boolean solve3() {
    int currentMove = movesTaken.size();
    indexRandomMovesTaken = new ArrayList<Integer>();
    indexRandomMovesTaken.add(currentMove);

    println("Current Move: " + currentMove);
    ArrayList<Integer> randomMove = getRandomMove();
    randomMovesTaken = new ArrayList<ArrayList<Integer>>();
    randomMovesTaken.add(randomMove);
    println("Random Move: " + randomMove);

    int bX = randomMove.get(0);
    int bY = randomMove.get(1);
    int sX = randomMove.get(2);
    int sY = randomMove.get(3);
    int value = randomMove.get(4);

    SmallSquare current = board.getSmallSquare(bX, bY, sX, sY);

    if (current.possibleNumbers[value-1] == 1) {
      int oldValue = 0;
      if (current.value != 0) {
        oldValue = current.value; //store old value if its not 0
      }
      board.setValue(bX, bY, sX, sY, value); //change all other percents to 0%
      current.changeValue(value);  //change actual value

      ArrayList<Integer> move = new ArrayList<Integer>();
      move.add(bX);
      move.add(bY);
      move.add(sX);
      move.add(sY);

      movesTaken.add(move);

      if (oldValue != 0) {
        board.revertValue(bX, bY, sX, sY, oldValue); //if old value was not 0, change percentages back
      }
      //println("Set value to " + value);
      board.calcChance(); //calculate new percentages
    } else {
      //println("solve3 Error! Invalid input! That number is already somewhere else");
    }
    return solve2();
  }

  ArrayList<Integer> getRandomMove() {
    ArrayList<Integer> move = new ArrayList<Integer>();
    boolean choiceGood = false;
    while (!choiceGood) {
      int bX = (int)random(0, 3);
      int bY = (int)random(0, 3);
      int sX = (int)random(0, 3);
      int sY = (int)random(0, 3);
      int value = (int)random(1, 10);
      if (board.getSmallSquare(bX, bY, sX, sY).value == 0) {
        if (board.getSmallSquare(bX, bY, sX, sY).possibleNumbers[value-1] == 1) {
          choiceGood = true;
          move.add(bX);
          move.add(bY);
          move.add(sX);
          move.add(sY);
          move.add(value);
          board.getSmallSquare(bX, bY, sX, sY).isClicked();
        }
      }
    }
    return move;
  }

  boolean solve2() {
    boolean changedNumber = true;
    while (changedNumber) {
      changedNumber = simpleSolve();
    }
    return changedNumber;
  }


  boolean simpleSolve() {
    getInfo();
    numOneSpot = 0;
    numOneSpotIndexes = new ArrayList<Integer>();

    numHundred = 0;
    numHundredIndexes = new ArrayList<Integer>();

    for (int i = 0; i < bInfo.size(); i++) {
      if (bInfo.get(i).get(4) == 1) {
        numOneSpot++;
        numOneSpotIndexes.add(i);
      } else if (bInfo.get(i).get(6) == 100) {
        numHundred++;
        numHundredIndexes.add(i);
      }
    }


    if (numHundredIndexes.size() == 0) {
      if (numOneSpotIndexes.size() == 0) {
        return false;
      }
    }

    //println("Found " + numHundred + " spots with a 100% chance and " + numOneSpot + " spots with only one possible number. They are:");

    for (int i = 0; i < numOneSpotIndexes.size(); i++) {
      ArrayList<Integer> smallSquareInfo = bInfo.get(numOneSpotIndexes.get(i));
      int bX = smallSquareInfo.get(0);
      int bY = smallSquareInfo.get(1);
      int sX = smallSquareInfo.get(2);
      int sY = smallSquareInfo.get(3);

      int value = smallSquareInfo.get(5);

      //println("One Number: " + bX + " " + bY + " " + sX + " " + sY);

      SmallSquare current = board.getSmallSquare(bX, bY, sX, sY);

      for (int m = 0; m < numHundredIndexes.size(); m++) {
        if (bInfo.get(numHundredIndexes.get(m)) == bInfo.get(numOneSpotIndexes.get(i))) {
          numHundredIndexes.remove(numHundredIndexes.get(m));
        }
      }

      if (current.possibleNumbers[value] == 1) {
        int oldValue = 0;
        if (current.value != 0) {
          oldValue = current.value; //store old value if its not 0
        }
        board.setValue(bX, bY, sX, sY, value+1); //change all other percents to 0%
        current.changeValue(value+1);  //change actual value

        ArrayList<Integer> move = new ArrayList<Integer>();
        move.add(bX);
        move.add(bY);
        move.add(sX);
        move.add(sY);
        movesTaken.add(move);

        if (oldValue != 0) {
          board.revertValue(bX, bY, sX, sY, oldValue); //if old value was not 0, change percentages back
        }
        //println("Set value to " + value);
        board.calcChance(); //calculate new percentages
      } else {
        //println("simpleSolve Error! Invalid input! That number is already somewhere else");
      }
    }

    for (int i = 0; i < numHundredIndexes.size(); i++) {
      ArrayList<Integer> smallSquareInfo = bInfo.get(numHundredIndexes.get(i));

      int bX = smallSquareInfo.get(0);
      int bY = smallSquareInfo.get(1);
      int sX = smallSquareInfo.get(2);
      int sY = smallSquareInfo.get(3);

      int value = smallSquareInfo.get(5);

      SmallSquare current = board.getSmallSquare(bX, bY, sX, sY);
    }

    for (ArrayList<Integer> smallSquareInfo : bInfo) {
      if (smallSquareInfo.get(6) == 100) {
        //println("100%: " + smallSquareInfo.get(0) + " " + smallSquareInfo.get(1) + " " + smallSquareInfo.get(2) + " " + smallSquareInfo.get(3));
        int a = smallSquareInfo.get(0);
        int b = smallSquareInfo.get(1);
        int c = smallSquareInfo.get(2);
        int d = smallSquareInfo.get(3);
        currentClicked.notClicked();
        board.bSquare.get(smallSquareInfo.get(0)).get(smallSquareInfo.get(1)).sSquare.get(smallSquareInfo.get(2)).get(smallSquareInfo.get(3)).isClicked();
        int i = smallSquareInfo.get(5);
        i++;
        if (i != 0) {
          if (i <= 9) {
            if (currentClicked.possibleNumbers[--i] == 1) {
              if (board.bSquare.get(a).get(b).sSquare.get(c).get(d) == currentClicked) {
                int oldValue = 0;
                if (currentClicked.value != 0) {
                  oldValue = currentClicked.value; //store old value if its not 0
                }
                board.setValue(a, b, c, d, ++i); //change all other percents to 0%
                currentClicked.changeValue(i);  //change actual value
                ArrayList<Integer> move = new ArrayList<Integer>();
                move.add(a);
                move.add(b);
                move.add(c);
                move.add(d);
                movesTaken.add(move);
                if (oldValue != 0) {
                  board.revertValue(a, b, c, d, oldValue); //if old value was not 0, change percentages back
                }
                //println("Set value to " + i);
                board.calcChance(); //calculate new percentages
              }
            } else {
              //println("simpleSolve Error! Invalid input! That number is already somewhere else");
            }
          } else {
            println("Error! Invalid input!");
          }
        }
      }
    }
    return true;
  }
}