class Bunny {
  float x;
  float y;

  Bunny(float startX, float startY) {
    x = startX;
    y = startY;
   }
  
  void draw() {
    ellipse(x,y, 10, 10);
  }
  
  void step() {
    x += random(-1,1);
    y += random(-1,1);
    
    if(x < 0) {
      x = 0;
    } else if(x > 800) {
      x = 800;
    }
    
    if(y < 0) {
      y = 0;
    } else if(y > 800) {
      y = 800;
    }
  }
}