Equation equation;

void setup() {
  size(500, 500);
  strokeWeight(0);
  background(0);
  equation = new Equation();
}

void draw() {
  drawLines();
  equation.drawGraph();
}

void drawLines() {
  for (int x = 0; x < 500; x++) {
    fill(255);
    ellipse(x, 490, 1, 1);
    fill(0);
  }
  for (int y = 0; y < 500; y++) {
    fill(255);
    ellipse(10, y, 1, 1);
    fill(0);
  }
}

class Equation {
  int min = 50;
  
  void drawGraph() {
    for (int x = 0; x < 500; x++) {
      fill(color(255, 0, 0));
      ellipse(x, 500-function(x), 1, 1);
    }
  }

  float function(int x) {
    if(x < min) {
      return x+20;
    }
    return x;
  }
}
