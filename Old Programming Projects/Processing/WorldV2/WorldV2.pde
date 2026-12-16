Universe universe;

void setup() {
  size(900,900);
  universe = new Universe();
}

void draw() {
  background(0);
  universe.draw();
  universe.bjorg.brain.draw();
}

void mousePressed() {
  universe.bjorg.brain.inputLayer.add(new Node());
}