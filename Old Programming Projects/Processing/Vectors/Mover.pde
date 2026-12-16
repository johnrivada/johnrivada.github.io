class Mover {
  float size = 50;

  PVector location;
  PVector velocity;
  float topSpeed;
  PVector acceleration;

  boolean isPressed;

  Mover() {
    location = new PVector(random(0, windowSize), random(0, windowSize));
    velocity = new PVector(0, 0);
    topSpeed = 50;
    acceleration = new PVector(0, 0);
  }

  void update() {
    velocity.add(acceleration);
    acceleration = new PVector(0,0);
    velocity.limit(topSpeed);
    location.add(velocity);
    
    PVector gravity = new PVector(0,0.98);
    acceleration.add(gravity);
  }

  void checkEdges() {
    
    if (location.x > (width-(size/2))) {
      location.x = (width-(size/2));
      velocity.x = velocity.x * -0.98;
    } else if (location.x < (size/2)) {
      location.x = size/2;
      velocity.x = velocity.x * -0.98;
    }

    if (location.y > (height-(size/2))) {
      location.y = (height-(size/2));
      velocity.y = velocity.y * -0.98;
    } else if (location.y < (size/2)) {
      location.y = size/2;
      //velocity.y = velocity.y * -0.98;
      velocity.y = 0;
    }
  }

  void draw() {
    stroke(0);
    fill(175);
    ellipse(location.x, location.y, size, size);
  }
}