int windowSize = 800;
ArrayList<circle> circles;
int circleSize = 100;

void setup() {
  size(800, 800);
  circles = new ArrayList<circle>();
  for (int i = 0; i < circleSize; i++) {
    circles.add(new circle());
  }
}

void keyPressed() {
  if(keyCode == UP) {
    for(int a = 0; a < circles.size(); a++) {
      circles.get(a).upperX++;
    }
  }
}

void draw() {
  background(255);
  for (int i = 0; i < circles.size(); i++) {
    circles.get(i).percieve(circles);
    circles.get(i).compute();
    circles.get(i).draw();
  }
}

class circle {
  float posX;
  float posY;

  float upperX;
  float upperY;
  
  float lowerX;
  float lowerY;
  ArrayList<Integer> nearby;
  ArrayList<PVector> nearbyV;

  circle() {
    posX = (int)random(0, windowSize);
    posX = 400;
    posY = (int)random(0, windowSize);
    posY = 400;

    upperX = 0.5;
    upperY = 0.5;
    
    lowerX = -0.5;
    lowerY = -0.5;
    
    nearby = new ArrayList<Integer>();
  }

  void draw() {
    fill(0);
    text("" + nearby.size(),posX+10, posY+10);
    fill(color(255,223,0));
    ellipse(posX, posY, 10, 10);
    fill(0);
    for (int i =0; i < nearby.size(); i++) {
      arrow(posX, posY, circles.get(nearby.get(i)).posX, circles.get(nearby.get(i)).posY);
    }
  }

  void arrow(float x1, float y1, float x2, float y2) {
    line(x1, y1, x2, y2);
    pushMatrix();
    translate(x2, y2);
    float a = atan2(x1-x2, y2-y1);
    rotate(a);
    stroke(color(255, 64, 0));
    //line(0, 0, -10, -10);
    //line(0, 0, 10, -10);
    stroke(0);
    popMatrix();
  } 
  
  void percieve(ArrayList<circle> c) {
    nearby = new ArrayList<Integer>();
    nearbyV = new ArrayList<PVector>();
    for (int i = 0; i < c.size(); i++) {
      float diffX = posX - c.get(i).posX;
      if ( (diffX < 50) && (diffX > -50) ) {
        float diffY = posY - c.get(i).posY;
        if ( (diffY < 50) && (diffY > -50) ) {
          nearby.add(i);
        }
      }
    }
  }

  void compute() {
    if (nearby.size() > 1) {
      for (int a = 0; a < nearby.size(); a++) {
        if (posX > circles.get(nearby.get(a)).posX) {
          upperX = upperX+0.02;
        } else if (posX < circles.get(nearby.get(a)).posX) {
          lowerX = lowerX-0.02;
        }
        
        if (posY > circles.get(nearby.get(a)).posY) {
          upperY = upperY+0.2;
        } else if (posY < circles.get(nearby.get(a)).posY) {
          lowerY = lowerY-0.02;
        }
      }
    } else {
      upperX = 0.5;
      upperY = 0.5;
      lowerX = -0.5;
      lowerY = -0.5;
    }
    
    if(posX == windowSize) {
      lowerX = lowerX - 0.01;
    } else if(posX == 0){
      upperX = upperX + 0.01;
    }
    
    if(posY == windowSize) {
      lowerY = lowerY - 0.01;
    } else if(posY == 0) {
      upperY = upperY + 0.01;
    }
    
    float randNum = random(lowerX, upperX);
    posX += randNum;
    if(posX > windowSize) {
      posX = windowSize;
    } else if(posX < 0) {
      posX = 0;
    }
    randNum = random(lowerY, upperY);
    posY += randNum;
    if(posY > windowSize) {
      posY = windowSize;
    } else if(posY < 0) {
      posY = 0;
    }
  }
}