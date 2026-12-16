class Thing {

  PVector velocity = new PVector();
  PVector location = new PVector();
  PVector acceleration = new PVector();
  float topspeed = 5;

  Thing() {
    velocity.x = 0;
    velocity.y = 0;

    location.x = 400;
    location.y = 400;

    acceleration.x = 0;
    acceleration.y = 0;

    topspeed = 5;
  }

  void draw() {
    update();
  }

  void update() {

    PVector mouse = new PVector(mouseX, mouseY);
    PVector dir = PVector.sub(mouse, location);

    dir.normalize();

    dir.mult(0.5);

    acceleration = dir;

    velocity.add(acceleration);
    velocity.limit(topspeed);
    //location.add(velocity);


    fill(255);
    ellipse(location.x, location.y, 50, 50);



    float angle = atan2(velocity.y, velocity.x);

    stroke(0);
    fill(175);
    pushMatrix();
    //rectMode(CENTER);
    translate(location.x, location.y);
    rotate(angle);
    rect(0, 0, 50, 4);
    popMatrix();
  }
}