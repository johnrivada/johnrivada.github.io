Board board;
Snake snake;
Food food;

int numBlocks;

boolean autoMove;

ArrayList<Snake> population;
ArrayList<Snake> secondPopulation;

int populationSize;
int generationNumber;
int numFoodCaught;

void setup() {
  size(1400, 800);

  numBlocks = 20;

  board = new Board();
  snake = new Snake();
  food = new Food();

  autoMove = false;

  population = new ArrayList<Snake>();
  secondPopulation = new ArrayList<Snake>();

  generationNumber = 1;
  populationSize = 200;
  numFoodCaught = 0;

  setupGeneration();
  setupSigmoid();
}

void draw() {
  background(0);
  snake.compute();

  if (autoMove) {
    int dir = int(random(0, 4));
    if (dir == 0) {
      snake.move("UP");
    } else if (dir == 1) {
      snake.move("DOWN");
    } else if (dir == 2) {
      snake.move("RIGHT");
    } else {
      snake.move("LEFT");
    }
  }

  board.draw();
}
void respawn() {
  secondPopulation.add(snake);
  food.moveFood();

  if (secondPopulation.size() < population.size()) {
    snake = population.get(secondPopulation.size());
  } else {
    generationNumber++;
    numFoodCaught = 0;
    ArrayList<Snake> highestScore = new ArrayList<Snake>();
    for (int a = 0; a < secondPopulation.size(); a++) {
      if (secondPopulation.get(a).score > 0) {
        highestScore.add(secondPopulation.get(a));
      }
    }

    secondPopulation = highestScore;
    if (secondPopulation.size() > 0) {
      for (int a = secondPopulation.size(); a < populationSize; a++ ) {
        int randomnumber = int(random(0, highestScore.size()));
        secondPopulation.add(highestScore.get(randomnumber));
      }
    } else {
      secondPopulation.add(new Snake());
    }
    population = new ArrayList<Snake>();

    while (population.size() < populationSize) {
      int randomIndex =int(random(0, secondPopulation.size()));
      int randomIndex2 = int(random(0, secondPopulation.size()));
      int randomNum;
      Brain b1 = new Brain();
      float mutationRate = 0.2;
      float modifier;
      float randomMutation;
      //firstConnection
      for (int a = 0; a < b1.firstConnection.length; a++) {
        for (int b = 0; b < b1.firstConnection[a].length; b++) {

          randomMutation = random(0, 1);
          if (randomMutation < mutationRate) {
            modifier = random(-1, 1);
          } else {
            modifier = 1;
          }

          randomNum = int(random(0, 100));
          if (randomNum < 50) {
            b1.firstConnection[a][b] = secondPopulation.get(randomIndex).brain.firstConnection[a][b] * modifier;
          } else {
            b1.firstConnection[a][b] = secondPopulation.get(randomIndex2).brain.firstConnection[a][b] * modifier;
          }
        }
      }

      //secondConnection
      for (int a = 0; a < b1.secondConnection.length; a++) {
        for (int b = 0; b < b1.secondConnection[a].length; b++) {

          randomMutation = random(0, 1);
          if (randomMutation < mutationRate) {
            modifier = random(-1, 1);
          } else {
            modifier = 1;
          }

          randomNum = int(random(0, 100));
          if (randomNum < 50) {
            b1.secondConnection[a][b] = secondPopulation.get(randomIndex).brain.secondConnection[a][b] * modifier;
          } else {
            b1.secondConnection[a][b] = secondPopulation.get(randomIndex2).brain.secondConnection[a][b] * modifier;
          }
        }
      }
      //thirdConnection
      for (int a = 0; a < b1.thirdConnection.length; a++) {
        for (int b = 0; b < b1.thirdConnection[a].length; b++) {

          randomMutation = random(0, 1);
          if (randomMutation < mutationRate) {
            modifier = random(-1, 1);
          } else {
            modifier = 1;
          }

          randomNum = int(random(0, 100));
          if (randomNum < 50) {
            b1.thirdConnection[a][b] = secondPopulation.get(randomIndex).brain.thirdConnection[a][b] * modifier;
          } else {
            b1.thirdConnection[a][b] = secondPopulation.get(randomIndex2).brain.thirdConnection[a][b] * modifier;
          }
        }
      }

      population.add(new Snake(b1));
    }
    secondPopulation = new ArrayList<Snake>();
  }
}

void setupGeneration() {
  for (int a = 0; a < populationSize; a++) {
    population.add(new Snake());
  }
}

void keyReleased() {
  if (keyCode == UP) {
    snake.move("UP");
  } else if (keyCode == DOWN) {
    snake.move("DOWN");
  } else if (keyCode == LEFT) {
    snake.move("LEFT");
  } else if (keyCode == RIGHT) {
    snake.move("RIGHT");
  } else if (keyCode == ENTER) {
    if (autoMove) {
      autoMove = false;
    } else {
      autoMove = true;
    }
  } else if (keyCode == BACKSPACE) {
    snake.brain.toggleThink();
  }
}
