class Particle {
  Species species;
  PVector location;
  PVector velocity;
  PVector acceleration;
  color currentColor;
  float size;
  float radius;
  float perceptionRadius;
  ArrayList<Species> otherSpecies;
  ArrayList<PVector> nearby;
  ArrayList<Interaction> interactions;

  Particle(color c, float sz, Species s) {
    otherSpecies = new ArrayList<Species>();
    nearby = new ArrayList<PVector>();
    interactions = new ArrayList<Interaction>();
    species = s;
    location = new PVector();
    velocity = new PVector();
    acceleration = new PVector();

    currentColor = c;
    size = sz;
    radius = size/2;
    perceptionRadius = size*3;
  }

  void move() {
    for (int a = 0; a < nearby.size(); a++) {
      //nearby.get(a).limit(0.5);
      acceleration.add(nearby.get(a));
      //velocity.add(nearby.get(a));
    }
    acceleration.limit(1); //5
    velocity.add(acceleration);
    velocity.limit(5); //25 
    location.add(velocity);
    velocity.mult(0.99);
    if (location.x > (windowWidth-radius)) {
      location.x = (windowWidth-radius);
      velocity.x = velocity.x *-1;
    } else if (location.x < radius) {
      location.x = radius;
      velocity.x = velocity.x *-1;
    }

    if (location.y > (windowLength-radius)) {
      location.y = (windowLength-radius);
      velocity.y = velocity.y *-1;
    } else if (location.y < radius) {
      location.y = radius;
      velocity.y = velocity.y *-1;
    }
    acceleration = new PVector();
  }

  void nearby(Particle other) {
    boolean foundInteraction = false;
    if (other != this) {
      PVector otherPosition = new PVector(other.location.x, other.location.y);
      otherPosition.sub(location);
      for (int a = 0; a < otherSpecies.size(); a++) {
        if (otherSpecies.get(a) == other.species) {
          foundInteraction = true;
          float distance = dist(location.x, location.y, other.location.x, other.location.y);
          otherPosition.mult(interactions.get(a).getMag(distance));
        }
      }
      if(!foundInteraction) {
        otherPosition.mult(0);
      }
      nearby.add(otherPosition);
    }
  }

  void draw() {
    //drawPerceptionRadius();
    pushMatrix();
    fill(currentColor);
    ellipse(location.x, location.y, size, size);
    translate(location.x, location.y);
    PVector arrow = new PVector(0, 0);
    arrow.add(velocity);
    arrow.mult(10);
    //arrow(0, 0, arrow.x, arrow.y);
    //text(location.x, 20, 10);
    popMatrix();

  //drawForces();
    nearby = new ArrayList<PVector>();
  }

  void drawPerceptionRadius() {
    pushMatrix();
    fill(color(236, 236, 236));
    ellipse(location.x, location.y, perceptionRadius, perceptionRadius);
    popMatrix();
  }

  void drawForces() {
    pushMatrix();
    translate(location.x, location.y);
    for (int a = 0; a < nearby.size(); a++) {
      stroke(currentColor);
      PVector arrow = new PVector(0,0);
      arrow.add(nearby.get(a));
      arrow.mult(0.5);
      arrow(0, 0, arrow.x, arrow.y);
      stroke(0);
    }
    popMatrix();
  }

  void percieve() {
  }
}