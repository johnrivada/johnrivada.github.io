Board board;
Computer computer;

void setup() {
  size(450, 225);
  board = new Board();
  computer = new Computer(board);
}

void draw() {
  update(mouseX, mouseY);
  background(color(102));
  
  board.draw();
  computer.draw();
}

void update(int x, int y) {
  board.update();
}


void mousePressed() {
  if(board.mousePressed()) {
    board.changePlayer();
    computer.mousePressed();
    board.changePlayer();
  }
  computer.percieve();
}
