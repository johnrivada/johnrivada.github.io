class Board {
  int numBlocks = 20;
  int blockLength = 20;

  Boolean[][] occupiedSpots;

  boolean isOccupied = false;
  color colorOccupied = color(255);
  color colorUnoccupied = color(0);
  color colorFood = color(255, 0, 0);

  Board() { 
    occupiedSpots = new Boolean[numBlocks][numBlocks];
    for (int a = 0; a < numBlocks; a++) {
      for (int b = 0; b < numBlocks; b++) {
        occupiedSpots[a][b] = false;
      }
    }
  }


  void draw() {
    fill(255);
    textSize(20);
    text("Energy left: " + snake.energy, 10, 450);
    text("Generation: " + generationNumber, 10, 470);
    text("Species Number: " + secondPopulation.size(), 10, 490);
    text("Number foods caught this generation: " + numFoodCaught, 10, 510);
    snake.brain.draw();
    for (int i = 0; i < snake.xSpots.size(); i++) {
      occupiedSpots[snake.xSpots.get(i)][snake.ySpots.get(i)] = true;
    }

    for (int x = 0; x < numBlocks; x++) {
      for (int y = 0; y < numBlocks; y++) {

        pushMatrix();
        if (occupiedSpots[x][y]) {
          fill(colorOccupied);
        } else if ((food.x == x) && (food.y == y)) {
          fill(colorFood);
        } else {
          fill(colorUnoccupied);
        }

        rect(x*blockLength +(x*1), y*blockLength + (y*1), blockLength, blockLength);
        popMatrix();
      }
    }

    for (int a = 0; a < numBlocks; a++) {
      for (int b = 0; b < numBlocks; b++) {
        occupiedSpots[a][b] = false;
      }
    }
  }
}