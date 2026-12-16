class Particle {
  PVector location;
  PVector velocity;
  PVector acceleration;
  float radius;

  Species species;

  Particle(Species init_species) {
    species = init_species;
    radius = 10;

    location = new PVector();
    location.x = random(1000);
    location.y = random(1000);

    velocity = new PVector();

    acceleration = new PVector();
  }

  void draw() {
    pushMatrix();

    fill(species.c);
    circle(location.x, location.y, radius*2);


    PVector arrow = new PVector(0, 0);
    translate(location.x, location.y);
    arrow.add(velocity);
    arrow.mult(5);
    arrow(0, 0, arrow.x, arrow.y);
    popMatrix();
  }

  void step() {
    //acceleration.add(new PVector(random(-1,1), random(-1,1)));
    
    
    velocity.add(acceleration);
    location.add(velocity);
    velocity.mult(0.5);

    if (location.x > (windowWidth-(radius))) {
      location.x = (windowWidth-(radius));
      velocity.x = velocity.x *-1;
    } else if (location.x < (radius)) {
      location.x = (radius);
      velocity.x = velocity.x *-1;
    }

    if (location.y > (windowLength-(radius))) {
      location.y = (windowLength-(radius));
      velocity.y = velocity.y *-1;
    } else if (location.y < radius) {
      location.y = (radius);
      velocity.y = velocity.y *-1;
    }
    
    acceleration = new PVector(0,0);
  }

  void getForce(Particle other) {
    Force currentForce = species.getForce(other);
    PVector result = new PVector(0, 0);
    float distanceX = location.x - other.location.x;
    float distanceY = location.y - other.location.y;

    result = new PVector(distanceX, distanceY);
    if (location.dist(other.location) < (radius*2)) {
      float temp = 2+pow((location.dist(other.location)/30),-2);
      if(temp > 20) {
        temp = 20;
      }
      result.setMag(temp);
      
    } else {
      float multiplier = 0;
      if (location.dist(other.location) < (detectionRange - currentForce.midPoint)) {
        multiplier = (location.dist(other.location) - currentForce.midPoint)/ currentForce.midPoint;
        result.setMag(currentForce.peakForce * multiplier);
      } else {
        multiplier = (detectionRange - (location.dist(other.location))) / currentForce.midPoint;
        result.setMag(currentForce.peakForce * multiplier);
      }
      if (currentForce.polarity == 1) {
        result.x = result.x * -1;
        result.y = result.y * -1;
      }
    }
    acceleration.add(result);
  }
}
