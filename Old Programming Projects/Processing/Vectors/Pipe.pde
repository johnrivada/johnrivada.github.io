class Pipe {
  PVector location;
  PVector velocity;
  float pHeight;

  Pipe() {
    location = new PVector(width, 0);
    velocity = new PVector(-5, 0);
    pHeight = 100;
  }

  void draw() {
    pHeight = height - mouseY;
    rect(location.x, height-pHeight, 75, pHeight);
  }

  void checkEdges() {
    if (location.x < 0) {
      location.x = width;
    }
  }

  void update() {
    location.add(velocity);
  }
}