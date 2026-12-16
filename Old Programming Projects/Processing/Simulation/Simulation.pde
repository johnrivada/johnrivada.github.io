Species red;
Species green;
Species blue;

int windowLength = 1000;
int windowWidth = 1000;

int cellRadius = 10;
int detectionRange = cellRadius * 7;


ArrayList<Particle> particleList = new ArrayList<Particle>();
int numParticles = 200;

void setup() {
  size(1000, 1000);
  
  red = new Species("red", color(255, 0, 0));
  green = new Species("green", color(0, 255, 0));
  blue = new Species("blue", color(0, 0, 255));

  red.addForce(red.name, new Force(1, 1, 40));
  red.addForce(green.name, new Force(1, 1, 40));
  red.addForce(blue.name, new Force(1, 1, 40));

  green.addForce(red.name, new Force(1, 1, 40));
  green.addForce(green.name, new Force(1, 1, 40));
  green.addForce(blue.name, new Force(1, 1, 40));

  blue.addForce(red.name, new Force(1, 1, 40));
  blue.addForce(green.name, new Force(1, 1, 40));
  blue.addForce(blue.name, new Force(1, 1, 40));
  
  for (int a = 0; a < numParticles; a++) {
    float rand = random(60);
    if (rand > 40) {
      particleList.add(new Particle(red));
    } else if (rand > 20) {
      particleList.add(new Particle(blue));
    } else {
      particleList.add(new Particle(green));
    }
  }
}

void draw() {
  background(255);
  for (int a = 0; a < particleList.size(); a++) {
    particleList.get(a).step();
    for (int b = 0; b < particleList.size(); b++) {
      if (a != b) {
        if (particleList.get(a).location.dist(particleList.get(b).location) < detectionRange) {
          particleList.get(a).getForce(particleList.get(b));
        }
      }
    }
  }
  for (int a = 0; a < particleList.size(); a++) {
    particleList.get(a).draw();
  }
}


void arrow(float x1, float y1, float x2, float y2) {
  line(x1, y1, x2, y2);
  pushMatrix();
  translate(x2, y2);
  float a = atan2(x1-x2, y2-y1);
  rotate(a);
  line(0, 0, -10, -10);
  line(0, 0, 10, -10);
  stroke(0);
  popMatrix();
} 
