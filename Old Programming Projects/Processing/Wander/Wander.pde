// The Nature of Code
// Daniel Shiffman
// http://natureofcode.com

// Demonstration of Craig Reynolds' "Wandering" behavior
// See: http://www.red3d.com/cwr/

// Click mouse to turn on and off rendering of the wander circle
//https://github.com/nature-of-code/noc-examples-processing/tree/master/chp06_agents/NOC_6_08_SeparationAndSeek

ArrayList<Vehicle> vehicles = new ArrayList<Vehicle>();
int wandererPopulation = 50;
boolean debug = true;

void setup() {
  size(800, 800);
  for (int i = 0; i < wandererPopulation; i++) {
    vehicles.add(new Vehicle(random(width), random(height)));
  }
}

void draw() {
  background(255);
  for (int i = 0; i < vehicles.size(); i++) {
    vehicles.get(i).wander();
    vehicles.get(i).run();
  }
}

void mousePressed() {
  debug = !debug;
}