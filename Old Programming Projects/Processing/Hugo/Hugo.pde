worm[] worms = new worm[1];

void setup() {
  size(800, 800);

  for (int x = 0; x < worms.length; x++) {
    worms[x] = new worm();
  }
}

void draw() {
  background(0);
  for (int x = 0; x < worms.length; x++) {
    worms[x].compute();
    worms[x].draw();
  }
}



class worm {
  float[] segmentX = new float[5];
  float[] segmentY = new float[5];
  float segLength = 18;

  int posX, posY;

  worm() {
    strokeWeight(9);
    stroke(255, 100);
    posX = posY = 400;
  }

  void compute() {
    float randNum = random(-1, 2);
    posX += randNum;
    randNum = random(-1, 2);
    posY += randNum;
  }

  void draw() {
    strokeWeight(9);
    stroke(255, 100);
    dragSegment(0, posX, posY);
    for (int i=0; i<segmentX.length-1; i++) {
      dragSegment(i+1, segmentX[i], segmentY[i]);
    }
  }

  void dragSegment(int i, float xin, float yin) {
    float dx = xin - segmentX[i];
    float dy = yin - segmentY[i];
    float angle = atan2(dy, dx);  
    segmentX[i] = xin - cos(angle) * segLength;
    segmentY[i] = yin - sin(angle) * segLength;
    segment(segmentX[i], segmentY[i], angle);
  }

  void segment(float x, float y, float a) {
    pushMatrix();
    translate(x, y);
    rotate(a);
    line(0, 0, segLength, 0);
    popMatrix();
  }
}