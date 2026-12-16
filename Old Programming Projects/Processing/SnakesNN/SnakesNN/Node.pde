  class Node {
  int x;
  int y;

  int nodeSize;

  color colorOff;
  color colorOn;  
  color colorCurrent;

  float value;
  Node(int x2, int y2) {
    x = x2;
    y = y2;

    nodeSize = 20;

    colorOff = color(255, 0, 0);
    colorOn = color(0, 255, 0);


    colorCurrent = colorOff;
  }

  void draw() {
    stroke(255);
    fill(colorCurrent);
    ellipse(x, y, nodeSize, nodeSize);
    stroke(0);
  }

  void toggleState() {
    if (colorCurrent == colorOff) {
      colorCurrent = colorOn;
    } else {
      colorCurrent = colorOff;
    }
  }

  void setState(float v) {
    value = v;
    float temp = (255) * v;
    if (temp < 0) {
      colorCurrent = color(abs(temp), 0, 0);
    } else {
      colorCurrent = color(0, abs(temp), 0);
    }
  }
}