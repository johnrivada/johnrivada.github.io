int boardLength = 400;
int boardWidth = 200;

Game game;
Board board;
Piece piece;


void setup() {
  size(400, 450);
  game = new Game();
  board = new Board();
  piece = new Piece();

  game.newBlock();
  for (int a = 0; a < 10; a++) {
    game.setSquareData(a, 19, 0);
  }
  game.gravity();
}


void draw() {
  background(0);
  game.gravity();
  board.draw();
}


void keyPressed() {
  if (keyCode == UP) {
  } else if (keyCode == DOWN) {
  } else if (keyCode == LEFT) {
  } else if (keyCode == RIGHT) {
  } else if (keyCode == ENTER) {
  } else if (keyCode == BACKSPACE) {
  }
}

void keyReleased() {
  if (keyCode == UP) {
    game.move("up");
  } else if (keyCode == DOWN) {
  } else if (keyCode == LEFT) {
    game.move("left");
  } else if (keyCode == RIGHT) {
    game.move("right");
  } else if (keyCode == ENTER) {
  } else if (keyCode == BACKSPACE) {
  }
}
