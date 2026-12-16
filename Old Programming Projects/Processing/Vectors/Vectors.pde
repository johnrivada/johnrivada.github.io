int windowSize = 800;
Mover mBall = new Mover();
Pipe pipe = new Pipe();
void setup() {
  size(800, 800);
}

void draw() {
  background(255);
  mBall.update();
  mBall.checkEdges();
  
  pipe.update();
  pipe.checkEdges();
  
  checkCollisions();
  mBall.draw();


  pipe.draw();

}

void mousePressed() {
}

void mouseReleased() {
}

void keyPressed() {
  println(keyCode);
  if (keyCode == 32) {
    PVector force = new PVector(0, -25);
    mBall.acceleration.add(force);
  }
}
void drawArrow(float x0, float y0, float x1, float y1, float beginHeadSize, float endHeadSize, boolean filled) {

  PVector d = new PVector(x1 - x0, y1 - y0);
  d.normalize();

  float coeff = 1.5;

  strokeCap(SQUARE);

  line(x0+d.x*beginHeadSize*coeff/(filled?1.0f:1.75f), 
    y0+d.y*beginHeadSize*coeff/(filled?1.0f:1.75f), 
    x1-d.x*endHeadSize*coeff/(filled?1.0f:1.75f), 
    y1-d.y*endHeadSize*coeff/(filled?1.0f:1.75f));

  float angle = atan2(d.y, d.x);

  if (filled) {
    //// begin head
    //pushMatrix();
    //translate(x0, y0);
    //rotate(angle+PI);
    //triangle(-beginHeadSize*coeff, -beginHeadSize, 
    //         -beginHeadSize*coeff, beginHeadSize, 
    //         0, 0);
    //popMatrix();
    // end head
    pushMatrix();
    translate(x1, y1);
    rotate(angle);
    triangle(-endHeadSize*coeff, -endHeadSize, 
      -endHeadSize*coeff, endHeadSize, 
      0, 0);
    popMatrix();
  } else {
    //// begin head
    //pushMatrix();
    //translate(x0, y0);
    //rotate(angle+PI);
    //strokeCap(ROUND);
    //line(-beginHeadSize*coeff, -beginHeadSize, 0, 0);
    //line(-beginHeadSize*coeff, beginHeadSize, 0, 0);
    //popMatrix();
    //// end head
    pushMatrix();
    translate(x1, y1);
    rotate(angle);
    strokeCap(ROUND);
    line(-endHeadSize*coeff, -endHeadSize, 0, 0);
    line(-endHeadSize*coeff, endHeadSize, 0, 0);
    popMatrix();
  }
}

void checkCollisions() {
  if (mBall.location.y + (mBall.size/2) >(height-pipe.pHeight)) {
    if (mBall.location.x + (mBall.size/2) > (pipe.location.x) && mBall.location.x + (mBall.size/2) < (pipe.location.x+75)) {
      mBall.location.y = 0;
      mBall.velocity.y = 0;
      mBall.velocity.x = 0;
      
      mBall.acceleration.y = 0;
      mBall.acceleration.x = 0;
    }
  }
}