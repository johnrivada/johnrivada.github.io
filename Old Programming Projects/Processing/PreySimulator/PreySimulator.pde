Bunny bunny;

void setup() {
  size(800, 800);
  bunny = new Bunny(random(800), random(800));
}

void draw() {
  background(255);
  bunny.step();
  bunny.draw();
}