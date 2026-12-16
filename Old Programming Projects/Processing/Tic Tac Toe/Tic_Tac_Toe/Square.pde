class Square {
  int rectX, rectY;      
  int rectSize;     
  String text;
  color rectColor, baseColor;
  color rectHighlight;
  boolean rectOver;  
  boolean clicked;

  Square(int x, int y, int i) {
    rectSize = 75;
    rectColor = color(0);
    rectHighlight = color(51);
    baseColor = color(102);
    rectX = x;
    rectY = y;
    text = "";
    rectOver = false;
    clicked = false;
  }

  void print(String text) {
    System.out.println(text);
  }

  boolean mouseOver(int x, int y, int width, int height) {
    if (mouseX >= rectX && mouseX <= rectX+width && 
      mouseY >= rectY && mouseY <= y+rectSize) {
      return true;
    } else {
      return false;
    }
  }

  void draw() {
    if (rectOver) {
      fill(rectHighlight);
    } else {
      fill(rectColor);
    }
    stroke(255);
    rect(rectX, rectY, rectSize, rectSize);
    fill(255);
    textAlign(CENTER, CENTER);
    textSize(20);
    text(text, (rectX)+(75/2), (rectY)+(75/2));
  }

  void mousePressed(String c) {
    text = c;
    clicked = true;
  }
}
