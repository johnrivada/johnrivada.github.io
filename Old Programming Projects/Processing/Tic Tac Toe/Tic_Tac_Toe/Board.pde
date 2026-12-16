class Board {
  ArrayList<Square> squareList = new ArrayList<Square>();
  String currentPlayer = "O";

  Board() {
    int counter = 1;
    for (int a = 0; a < 3; a++) { //y value
      for (int b = 0; b < 3; b++) { //x value
        squareList.add(new Square(b*75, a*75, counter));
        counter++;
      }
    }
  }

  void draw() {
    for (int a = 0; a < squareList.size(); a++) {
      squareList.get(a).draw();
    }
  }

  void update() {
    for (int a = 0; a < squareList.size(); a++) {
      Square currentSquare = squareList.get(a);
      if (currentSquare.mouseOver(currentSquare.rectX, currentSquare.rectY, currentSquare.rectSize, currentSquare.rectSize) ) {
        if (currentSquare.clicked == false) {
          currentSquare.rectOver = true;
        }
      } else {
        currentSquare.rectOver = false;
      }
    }
  }

  boolean mousePressed() {
    System.out.println("board mouse pressed");
    for (int a = 0; a < squareList.size(); a++) {
      Square square = squareList.get(a);  
      if (square.mouseOver  (square.rectX, square.rectY, square.rectSize, square.rectSize) ) {
        
        if (square.clicked == false) {
          square.mousePressed(currentPlayer);
          checkGame();
          System.out.println("done mouse pressed");
          return true;
        } else {
          System.out.println("done mouse pressed");
          return false;
        }
      }
    }
    System.out.println("done mouse pressed");
    return false;
  }

  void checkGame() {
    System.out.println("checking game");
    for (int a = 0; a < 3; a++) {
      //-------------------------------------
      if (squareList.get(a*3).text != "") {
        String player = squareList.get(a*3).text;
        if (player == squareList.get(((a*3)+1)).text) {
          if (player == squareList.get((a*3)+2).text) {
            for (int b = 0; b < squareList.size(); b++) {
              squareList.get(b).text = "";
              squareList.get(b).clicked = false;
            }
            System.out.println(currentPlayer + " wins!");
          }
        }
      }
      //-------------------------------------

      //-------------------------------------
      if (squareList.get(a).text != "") {
        String player = squareList.get(a).text;
        if (player == squareList.get(a+3).text) {
          if (player == squareList.get(a+6).text) {
            for (int b = 0; b < squareList.size(); b++) {
              squareList.get(b).text = "";
              squareList.get(b).clicked = false;
            }
            System.out.println(currentPlayer + " wins!");
          }
        }
      }
      //-------------------------------------
    }

    //-------------------------------------
    if (squareList.get(0).text != "") {
      String player = squareList.get(0).text;
      if (player == squareList.get(4).text) {
        if (player == squareList.get(8).text) {
          for (int b = 0; b < squareList.size(); b++) {
            squareList.get(b).text = "";
            squareList.get(b).clicked = false;
          }
          System.out.println(currentPlayer + " wins!");
        }
      }
    }
    //-------------------------------------

    //-------------------------------------
    if (squareList.get(2).text != "") {
      String player = squareList.get(2).text;
      if (player == squareList.get(4).text) {
        if (player == squareList.get(6).text) {
          for (int b = 0; b < squareList.size(); b++) {
            squareList.get(b).text = "";
            squareList.get(b).clicked = false;
          }
          System.out.println(currentPlayer + " wins!");
        }
      }
    }
    //-------------------------------------

    //-------------------------------------
    int numDone = 0;
    for (int a = 0; a < 9; a++) {
      if (squareList.get(a).text != "") {
        numDone++;
      }
    }
    if (numDone == 9) {
      for (int b = 0; b < squareList.size(); b++) {
        squareList.get(b).clicked = false;
        squareList.get(b).text = "";
      }
        System.out.println("Tie!");
    }
    //-------------------------------------
  }

  void changePlayer() {
    System.out.println("changing player");
    if (currentPlayer == "O") {
      currentPlayer = "X";
    } else {
      currentPlayer = "O";
    }
  }
}
