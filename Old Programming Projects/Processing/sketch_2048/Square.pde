class Square {
  int size = 100;

  int x = 0;
  int y = 0;

  int value = 0;

  Square(int a, int b) {
    x = a;
    y = b;
  }

  void draw() {
    stroke(255);
    rect(x, y, size, size);

    textAlign(CENTER, CENTER);
    //textSize(20);
    textSize(40);
    fill(0);
    if (value != 0) {
      text(value, x+50, y+50);
    }
    fill(255);
  }
  
  
}