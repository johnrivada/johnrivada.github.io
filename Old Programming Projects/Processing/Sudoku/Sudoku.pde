SmallSquare currentClicked;

InputHandler input;
Board board;
Solver solver;

void setup() {
  size(300, 300);
  board = new Board();
  input  = new InputHandler();
  board.calcChance();
  solver = new Solver(board);
  currentClicked = board.getSmallSquare(0, 0, 0, 0);
  solver.solve();
}

void draw() {
  background(0);
  for (int a = 0; a < board.bSquare.size(); a++) {
    for (int b = 0; b < board.bSquare.get(a).size(); b++) {
      board.bSquare.get(a).get(b).draw();
    }
  }
}

void mouseClicked() {
  input.mouseClicked();
}

void keyPressed() {
  input.keyPressed();
}


void keyReleased() {
  input.keyReleased();
}