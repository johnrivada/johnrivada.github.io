ArrayList<Animal> AnimalArray = new ArrayList<Animal>();
float prevY;

void setup() {
  size(500, 500);
  for (int x = 0; x < 10; x++) {
    AnimalArray.add(new Animal());
  }
  frameRate(1);
  drawStuff();
  
}

void draw() {
  run();

  float plotVar = AnimalArray.size();
  stroke(255, 0, 0);
  line(frameCount-1, prevY, frameCount, plotVar);
  prevY = plotVar;
}

void drawStuff() {
  background(0);
  for (int i = 0; i <= width; i += 50) {
    fill(0, 255, 0);
    text(i/2, i-10, height-15);
    stroke(255);
    line(i, height, i, 0);
  }
  for (int j = 0; j < height; j += 140) {
    fill(0, 255, 0);
    text(6-j/(height/6), 0, j);
    stroke(255);
    line(0, j, width, j);
  }
  
   
}
void run() {
  for (int x = 0; x < AnimalArray.size(); x++) {
    AnimalArray.get(x).run();
  }

  for (int x = 0; x < AnimalArray.size(); x++) {
    if (AnimalArray.get(x).alive == false) {
      AnimalArray.remove(x);
    }
  }
}

class Animal {
  boolean alive;
  int age;
  int maxAge;
  int matureAge;
  int hunger;

  Animal() {
    alive = true;
    age = 0;
    maxAge = 10;
    matureAge = 3;
    hunger = 0;
  }

  void run() {
    age++;
    if (age > maxAge) {
      alive = false;
    }

    if (age > matureAge) {
      int willMate = (int)random(-2, 2);

      if (willMate > 0) {
        AnimalArray.add(new Animal());
      }
    }
  }
}