int windowSize = 800;
Brain brain;

void setup() {
  size(800, 800);

  setupSigmoid();

  brain = new Brain();
}

void draw() {
  background(0);
  brain.compute();
  brain.draw();
}

void keyPressed() {
  if (keyCode == UP) {
    brain.matrixValues.get(0).set(0, 1.0);
  } else if (keyCode == DOWN) {
    brain.matrixValues.get(0).set(1, 2.0);
  } else if (keyCode == LEFT) {
  } else if (keyCode == RIGHT) {
  } else if (keyCode == ENTER) {
  } else if (keyCode == BACKSPACE) {
  } else {
  }
}

void keyReleased() {
  if (keyCode == UP) {
    brain.matrixValues.get(0).set(0, 0.0);
  } else if (keyCode == DOWN) {
    brain.matrixValues.get(0).set(1, 0.0);
  } else if (keyCode == LEFT) {
  } else if (keyCode == RIGHT) {
  } else if (keyCode == ENTER) {
  } else if (keyCode == BACKSPACE) {
  } else {
  }
}
