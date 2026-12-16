class Input {
  float value = 1;
  boolean clicked = false;
  float xBox = 0;
  float yBox = 0;
  float startingX;
  float startingY;
  Input(int x, int y) {
    startingX = x;
    startingY = y;
    
  }
  
  void draw() {
    value = ((xBox)/400)*30;
    
    fill(255);
    rect(startingX,startingY,400,5);
    
    if(clicked) { 
      fill(color(0,255,0));
    } else {
      fill(color(255,0,0));
    }
    rect(startingX + xBox, startingY - 3 + yBox, 11,11);
    
  }
}