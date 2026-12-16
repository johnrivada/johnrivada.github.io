class Gloob {
  
  int colour;
  int diameter;
  
  int xPos;
  int yPos;
  
  int xVel;
  int yVel;
  
  Brain brain;
  
  Gloob() {
    colour = 255;
    diameter = 25;
    
    xPos = 400;
    yPos = 400;
    
    xVel = 0;
    yVel = 0;
    
    brain = new Brain();
  }
  
  void draw() {
    pushMatrix();
    fill(colour);
    ellipse(xPos,yPos, diameter, diameter);
    popMatrix();
  }
}