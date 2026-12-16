int brainWindowSize = 800;
int numBlocks = 25;

Board board;
Snake snake;
Food food;

ArrayList<Snake> snakePopulation;
ArrayList<Snake> nextSnakeGeneration;

int snakeNum = 2000;

int time;
int snakeGenIndex;
int snakeIndex;

float mutationRate = 0.25;

void setup() {
  size(1400, 800);
  setupSigmoid();

  board = new Board(numBlocks);
  snake = new Snake();
  food = new Food();

  time = 0;
  snakeGenIndex = 0;
  snakeIndex = 0;
  snakePopulation = new ArrayList<Snake>();
  nextSnakeGeneration = new ArrayList<Snake>();

  setupGeneration();
}

void draw() {
  time++;
  background(0);
  frameRate(60);

  board.getInput();
  board.compute();
  board.draw();

  fill(255);
  textAlign(LEFT);
  text("Time: " + time, 5, 550);
  text("Score: " + snake.score, 5, 570);
  text("Generation: " + snakeGenIndex, 5, 590);
  text("Snake Number: " + snakeIndex, 5, 610);
  text("UP: " + snake.brain.matrixValues.get(snake.brain.matrixValues.size()-1).get(0), 5, 630);
  text("DOWN: " + snake.brain.matrixValues.get(snake.brain.matrixValues.size()-1).get(1), 5, 650);
  text("LEFT: " + snake.brain.matrixValues.get(snake.brain.matrixValues.size()-1).get(2), 5, 670);
  text("RIGHT: " + snake.brain.matrixValues.get(snake.brain.matrixValues.size()-1).get(3), 5, 690);
  
}
void setupGeneration() {
  for (int sIndex = 0; sIndex < snakeNum; sIndex++) {
    snakePopulation.add(new Snake());
  }
}

void createGeneration() {
  nextSnakeGeneration = new ArrayList<Snake>();
  for (int nsgIndex = 0; nsgIndex < snakeNum * 0.05; nsgIndex++) {
    int ssHighest = 0;
    int ssIndex = 0;
    for (int spIndex = 0; spIndex < snakePopulation.size(); spIndex++) {
      if (snakePopulation.get(spIndex).score > ssHighest) {
        ssHighest = snakePopulation.get(spIndex).score;
        ssIndex = spIndex;
      }
    }

    nextSnakeGeneration.add(snakePopulation.get(ssIndex));
    snakePopulation.remove(ssIndex);
  }
  
  println("---");
  for(int a = 0; a < nextSnakeGeneration.size(); a++) {
    println(nextSnakeGeneration.get(a).score);
  }
  
  snakePopulation = new ArrayList<Snake>();

  for (int sIndex = 0; sIndex < snakeNum; sIndex++) {
    int parentA = int(random(0, nextSnakeGeneration.size()));
    int parentB = int(random(0, nextSnakeGeneration.size()));

    Brain tempBrain = new Brain();
    float randomNumber = 0;
    float randomMutation = 0;
    float modifier = 1;

    for (int lIndex = 0; lIndex < tempBrain.matrixValues.size(); lIndex++) {
      for (int lnIndex = 0; lnIndex < tempBrain.matrixValues.get(lIndex).size(); lnIndex++) {
        randomNumber = random (0, 100);
        randomMutation = random(0, 1);
        if (randomMutation < mutationRate) {
          modifier = 1+ random(-3, 3);
        } else {
          modifier = 1;
        }
        if (randomNumber > 50) {
          tempBrain.matrixValues.get(lIndex).set(lnIndex, nextSnakeGeneration.get(parentA).brain.matrixValues.get(lIndex).get(lnIndex) * modifier);
        } else {
          tempBrain.matrixValues.get(lIndex).set(lnIndex, nextSnakeGeneration.get(parentB).brain.matrixValues.get(lIndex).get(lnIndex)  * modifier);
        }
      }
    }

    for (int lIndex = 0; lIndex < tempBrain.matrixWeights.size(); lIndex++) {
      for (int lnIndex = 0; lnIndex < tempBrain.matrixWeights.get(lIndex).size(); lnIndex++) {
        for (int plnIndex =0; plnIndex < tempBrain.matrixWeights.get(lIndex).get(lnIndex).size(); plnIndex++) {
          randomNumber = random (0, 100);
          randomMutation = random(0, 1);
          if (randomMutation < mutationRate) {
            modifier = 1+ random(-1, 1.1);
          } else {
            modifier = 1;
          }

          if (randomNumber > 50) {
            tempBrain.matrixWeights.get(lIndex).get(lnIndex).set(plnIndex, nextSnakeGeneration.get(parentA).brain.matrixWeights.get(lIndex).get(lnIndex).get(plnIndex) * modifier);
          } else {
            tempBrain.matrixWeights.get(lIndex).get(lnIndex).set(plnIndex, nextSnakeGeneration.get(parentB).brain.matrixWeights.get(lIndex).get(lnIndex).get(plnIndex) * modifier);
          }
        }
      }
    }

    for (int lIndex = 0; lIndex < tempBrain.matrixBias.size(); lIndex++) {
      for (int lnIndex = 0; lnIndex < tempBrain.matrixBias.get(lIndex).size(); lnIndex++) {
        randomNumber = random (0, 100);
        randomMutation = random(0, 1);
        if (randomMutation < mutationRate) {
          modifier = 1+ random(-1, 1.1);
        } else {
          modifier = 1;
        }
        if (randomNumber > 50) {
          tempBrain.matrixBias.get(lIndex).set(lnIndex, nextSnakeGeneration.get(parentA).brain.matrixBias.get(lIndex).get(lnIndex) * modifier);
        } else {
          tempBrain.matrixBias.get(lIndex).set(lnIndex, nextSnakeGeneration.get(parentB).brain.matrixBias.get(lIndex).get(lnIndex) * modifier);
        }
      }
    }
    snakePopulation.add(new Snake(tempBrain));
  }
}



void respawn() {
  time = 0;
  snakeIndex++;
  if (snakeIndex >= snakeNum) {
    snakeIndex = 0;
    snakeGenIndex++;
    createGeneration();
  }
  snake = snakePopulation.get(snakeIndex);
}

void keyPressed() {
  if (keyCode == UP) {

    snake.changeDirection("UP");
  } else if (keyCode == DOWN) {
    snake.changeDirection("DOWN");
  } else if (keyCode == LEFT) {
    snake.changeDirection("LEFT");
  } else if (keyCode == RIGHT) {
    snake.changeDirection("RIGHT");
  } else if (keyCode == ENTER) {
    snake.changeDirection("STOP");
  } else if (keyCode == BACKSPACE) {
  } else {
  }
}

void keyReleased() {
  if (keyCode == UP) {
  } else if (keyCode == DOWN) {
  } else if (keyCode == LEFT) {
  } else if (keyCode == RIGHT) {
  } else if (keyCode == ENTER) {
    board.compute();
  } else if (keyCode == BACKSPACE) {
  } else {
  }
}