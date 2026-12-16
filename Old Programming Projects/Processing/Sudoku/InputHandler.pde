class InputHandler {
  int[] keyPresses = new int[26];

  InputHandler() {
    for (int i = 0; i < keyPresses.length; i++) {
      keyPresses[i] = 0;
    }
  }

  void keyPressed() {
    int keyIndex = -1;

    if (key >= 'A' && key <= 'Z') {
      keyIndex = key - 'A';
    } else if (key >= 'a' && key <= 'z') {
      keyIndex = key - 'a';
    }

    if (keyIndex == -1) {
      //not a letter
    } else { 
      //its a letter
      if (keyPresses[keyIndex] == 0) {
        keyPresses[keyIndex] = 1;

        pressButton(keyIndex);
      }
    }
  }

  void keyReleased() {
    int keyIndex = -1;

    if (key >= 'A' && key <= 'Z') {
      keyIndex = key - 'A';
    } else if (key >= 'a' && key <= 'z') {
      keyIndex = key - 'a';
    }

    if (keyIndex == -1) {
      //not a letter
    } else { 
      //its a letter
      if (keyPresses[keyIndex] == 1) {
        keyPresses[keyIndex] = 0;
      }
    }
  }

  void pressButton(int i) {
    i++;
    if (i != 0) {
      if (i <= 9) {
        if (currentClicked.possibleNumbers[--i] == 1) {
          for (int a = 0; a < board.bSquare.size(); a++) {
            for (int b = 0; b < board.bSquare.get(a).size(); b++) {
              for (int c = 0; c < board.bSquare.get(a).get(b).sSquare.size(); c++) {
                for (int d = 0; d < board.bSquare.get(a).get(b).sSquare.get(c).size(); d++) {
                  if (board.bSquare.get(a).get(b).sSquare.get(c).get(d) == currentClicked) {
                    int oldValue = 0;
                    if (currentClicked.value != 0) {
                      oldValue = currentClicked.value; //store old value if its not 0
                    }
                    board.setValue(a, b, c, d, ++i); //change all other percents to 0%
                    currentClicked.changeValue(i);  //change actual value
                    if (oldValue != 0) {
                      board.revertValue(a, b, c, d, oldValue); //if old value was not 0, change percentages back
                    }
                    println("Set value to " + i);
                    board.calcChance(); //calculate new percentages
                  }
                }
              }
            }
          }
        } else {
          println("Error! Invalid input! That number is already somewhere else");
        }
      } else {
        println("Error! Invalid input!");
      }
    }
  }

  void mouseClicked() {
    int rowClicked = 0;
    int colClicked = 0;

    if (mouseX <= 100) {
      rowClicked = 0;
    } else if (mouseX <= 200) {
      rowClicked = 1;
    } else {
      rowClicked = 2;
    }

    if (mouseY <= 100) {
      colClicked = 0;
    } else if (mouseY <= 200) {
      colClicked = 1;
    } else {
      colClicked = 2;
    }
    if (mouseButton == LEFT) {
      board.calcChance();
      currentClicked.notClicked();
      board.bSquare.get(rowClicked).get(colClicked).isClicked(mouseX - (rowClicked * 100), mouseY - (colClicked * 100) );
    } else {
      println(solver.getRandomMove());
    }
  }
}