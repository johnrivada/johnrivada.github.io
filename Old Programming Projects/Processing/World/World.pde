Thing thing;

void setup() {
  size(800,800);
  thing = new Thing();
}

void draw() {
  background(0);
  thing.draw();
}