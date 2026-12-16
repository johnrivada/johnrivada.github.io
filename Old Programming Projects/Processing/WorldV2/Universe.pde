class Universe {
  float height;
  float width;
  
  Gloob bjorg;
  
  Universe() {
    height = 500;
    width = 500;
    bjorg = new Gloob();
  }
  
  void draw() {
    rect(0,0,height, width);
    bjorg.draw();
    
  }
  
}