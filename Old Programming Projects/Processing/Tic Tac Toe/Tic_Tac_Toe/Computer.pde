class Computer {
  Board board;
  ArrayList<String> boardList;
  ArrayList<Float> output;
  Brain brain;
  int bestChoice = 0;

  Computer(Board b) {
    board = b;
    boardList = new ArrayList<String>();
    brain = new Brain();
  }

  void draw() {
    brain.draw();
  }

  void percieve() {
    boardList = new ArrayList<String>();
    for (int a = 0; a < board.squareList.size(); a++) {
      boardList.add(board.squareList.get(a).text);
    }
    brain.input(boardList);
    for (int a = 0; a < brain.outputLayer.size(); a++) {
      if (brain.outputLayer.get(a).value > brain.outputLayer.get(bestChoice).value) {
        bestChoice = a;
      } else if (brain.outputLayer.get(a).value == bestChoice) {
        int random = (int)random(2);
        if (random < 1) {
          bestChoice = a;
        } 
        //System.out.print("Tied for choice");
      }
    }
  }


  void mousePressed() {
    boolean emptyChoice = false;
    int random = bestChoice;
    while (!emptyChoice) {
      Square square = board.squareList.get(random);
      if (square.clicked == false) {
        emptyChoice = true;
        square.text = board.currentPlayer;
        square.clicked = true;
        board.checkGame();
      } else {
        random = (int)random(9);
      }
    }
  }
}
