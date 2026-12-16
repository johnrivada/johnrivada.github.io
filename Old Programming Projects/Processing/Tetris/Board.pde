class Board {
  Board() {
  }

  void draw() {
    //title
    textSize(40);
    text("Tetris", 250, 70);

    //board
    rect(25, 25, boardWidth, boardLength);

    for (int a = 0; a < 10; a++) {
      for (int b = 0; b < 20; b++) {
        
        color squareColor = color(255,0,0);
        
        if(game.getSquareData(a,b).value == -1) {
          //square is empty
          squareColor = color(0,255,0);
        } else if(game.getSquareData(a,b).value == 0) {
          //square is dead block
          squareColor = color(177, 177,177);
        } else if(game.getSquareData(a,b).value == 1){
          //square is current block
          //square is not empty
          squareColor = color(0,0,255);
        }
        
        fill(squareColor);
        rect((a*20)+25, (b*20)+25, 20, 20);
        fill(255);
      }
    }

    //score
    rect(250, 100, 125, 50);

    //preview
    rect(250, 200, 125, 225);
  }
}
