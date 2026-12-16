class Board {
  int numBlocks;
  int blockSize;
  Boolean[][] occupiedSpots;
  Board(int nb) {
    numBlocks = nb;
    blockSize = 20;

    occupiedSpots = new Boolean[numBlocks][numBlocks];
    for (int a = 0; a < numBlocks; a++) {
      for (int b = 0; b < numBlocks; b++) {
        occupiedSpots[a][b] = false;
      }
    }
  }

  void draw() {
    pushMatrix();
    translate(2, 2);

    for (int i = 0; i < snake.xSpots.size(); i++) {
      occupiedSpots[snake.xSpots.get(i)][snake.ySpots.get(i)] = true;
    }

    for (int xbIndex = 0; xbIndex < numBlocks; xbIndex++) {
      for (int ybIndex = 0; ybIndex < numBlocks; ybIndex++) {

        pushMatrix();
        if (occupiedSpots[xbIndex][ybIndex]) {
          fill(255);
        } else if ((food.x == xbIndex) && (food.y == ybIndex)) {
          fill(color(255, 0, 0));
        } else {
          fill(0);
        }

        rect(1 + (blockSize * xbIndex) + (xbIndex*1), 1 + (blockSize * ybIndex) + (ybIndex*1), blockSize, blockSize);
        popMatrix();
      }
    }

    for (int a = 0; a < numBlocks; a++) {
      for (int b = 0; b < numBlocks; b++) {
        occupiedSpots[a][b] = false;
      }
    }

    stroke(255);
    noFill();
    rect(0, 0, (2+numBlocks*(blockSize+1)), (2+numBlocks*(blockSize+1)));
    popMatrix();

    snake.draw();
  }

  void getInput() {
    for (int ilnIndex = 0; ilnIndex < snake.brain.matrixValues.get(0).size(); ilnIndex++) {
      snake.brain.matrixValues.get(0).set(ilnIndex, 0.0);
    }
    if (snake.xSpots.get(0) == food.x) {
      if (snake.ySpots.get(0) > food.y) {
        snake.brain.matrixValues.get(0).set(0, float(abs(snake.ySpots.get(0) - food.y)));
      } else {
        snake.brain.matrixValues.get(0).set(1, float(abs(snake.ySpots.get(0) - food.y)));
      }
    }
    for (int bxIndex = snake.xSpots.get(0); bxIndex > 0; bxIndex--) {
      for (int byIndex = snake.ySpots.get(0); byIndex > 0; byIndex--) {
      }
    }
    if (snake.ySpots.get(0) == food.y) {
      if (snake.xSpots.get(0) > food.x) {
        snake.brain.matrixValues.get(0).set(2, float(abs(snake.xSpots.get(0) - food.x)));
      } else {
        snake.brain.matrixValues.get(0).set(3, float(abs(snake.xSpots.get(0) - food.x)));
      }
    }

    for (int bIndex = 0; bIndex < numBlocks; bIndex++) {

      if (((snake.xSpots.get(0) + bIndex) <= 24)) {
        if (((snake.ySpots.get(0) + bIndex) <= 24)) {
          if ((snake.xSpots.get(0) + bIndex) == food.x) {
            if ((snake.ySpots.get(0) + bIndex) == food.y) {
              snake.brain.matrixValues.get(0).set(4, float(abs(snake.xSpots.get(0) - food.x)));
            }
          }
        }

        if (((snake.ySpots.get(0) - bIndex) >= 0)) {
          if ((snake.xSpots.get(0) + bIndex) == food.x) {
            if ((snake.ySpots.get(0) - bIndex) == food.y) {
              snake.brain.matrixValues.get(0).set(5, float(abs(snake.xSpots.get(0) - food.x)));
            }
          }
        }
      }


      if (((snake.xSpots.get(0) - bIndex)) >= 0) {
        if (((snake.ySpots.get(0) + bIndex) <= 24)) {
          if ((snake.xSpots.get(0) - bIndex) == food.x) {
            if ((snake.ySpots.get(0) + bIndex) == food.y) {
              snake.brain.matrixValues.get(0).set(6, float(abs(snake.xSpots.get(0) - food.x)));
            }
          }
        }

        if (((snake.ySpots.get(0) - bIndex) >= 0)) {
          if ((snake.xSpots.get(0) - bIndex) == food.x) {
            if ((snake.ySpots.get(0) - bIndex) == food.y) {
              snake.brain.matrixValues.get(0).set(7, float(abs(snake.xSpots.get(0) - food.x)));
            }
          }
        }
      }
    }

    if (snake.xSpots.size() > 1) {
      if (snake.xSpots.get(snake.xSpots.size()-1) == snake.xSpots.get(0)) {
        if (snake.ySpots.get(snake.ySpots.size()-1) > snake.ySpots.get(0)) {
          snake.brain.matrixValues.get(0).set(8, float(abs(snake.ySpots.get(snake.ySpots.size()-1) - snake.ySpots.get(0))));
        } else {
          snake.brain.matrixValues.get(0).set(9, float(abs(snake.ySpots.get(snake.ySpots.size()-1) - snake.ySpots.get(0))));
        }
      }
      if (snake.ySpots.get(snake.ySpots.size()-1) == snake.ySpots.get(0)) {
        if (snake.xSpots.get(snake.xSpots.size()-1) > snake.xSpots.get(0)) {
          snake.brain.matrixValues.get(0).set(10, float(abs(snake.xSpots.get(snake.xSpots.size()-1) - snake.xSpots.get(0))));
        } else {
          snake.brain.matrixValues.get(0).set(11, float(abs(snake.xSpots.get(snake.xSpots.size()-1) - snake.xSpots.get(0))));
        }
      }
    }

    for (int bIndex = 0; bIndex < numBlocks; bIndex++) {

      if (((snake.xSpots.get(0) + bIndex) <= 24)) {
        if (((snake.ySpots.get(0) + bIndex) <= 24)) {
          if ((snake.xSpots.get(0) + bIndex) == snake.xSpots.get(snake.xSpots.size()-1)) {
            if ((snake.ySpots.get(0) + bIndex) == snake.ySpots.get(snake.ySpots.size()-1)) {
              snake.brain.matrixValues.get(0).set(12, float(abs(snake.xSpots.get(0) - snake.xSpots.get(snake.xSpots.size()-1))));
            }
          }
        }

        if (((snake.ySpots.get(0) - bIndex) >= 0)) {
          if ((snake.xSpots.get(0) + bIndex) == snake.xSpots.get(snake.xSpots.size()-1)) {
            if ((snake.ySpots.get(0) - bIndex) == snake.ySpots.get(snake.ySpots.size()-1)) {
              snake.brain.matrixValues.get(0).set(13, float(abs(snake.xSpots.get(0) - snake.xSpots.get(snake.xSpots.size()-1))));
            }
          }
        }
      }


      if (((snake.xSpots.get(0) - bIndex)) >= 0) {
        if (((snake.ySpots.get(0) + bIndex) <= 24)) {
          if ((snake.xSpots.get(0) - bIndex) == snake.xSpots.get(snake.xSpots.size()-1)) {
            if ((snake.ySpots.get(0) + bIndex) == snake.ySpots.get(snake.ySpots.size()-1)) {
              snake.brain.matrixValues.get(0).set(14, float(abs(snake.xSpots.get(0) - snake.xSpots.get(snake.xSpots.size()-1))));
            }
          }
        }

        if (((snake.ySpots.get(0) - bIndex) >= 0)) {
          if ((snake.xSpots.get(0) - bIndex) == snake.xSpots.get(snake.xSpots.size()-1)) {
            if ((snake.ySpots.get(0) - bIndex) == snake.ySpots.get(snake.ySpots.size()-1)) {
              snake.brain.matrixValues.get(0).set(15, float(abs(snake.xSpots.get(0) - snake.xSpots.get(snake.xSpots.size()-1))));
            }
          }
        }
      }
    }

    snake.brain.matrixValues.get(0).set(16, float(abs(snake.xSpots.get(0))));
    snake.brain.matrixValues.get(0).set(17, float(abs(24-snake.xSpots.get(0))));
    snake.brain.matrixValues.get(0).set(18, float(abs(snake.ySpots.get(0))));
    snake.brain.matrixValues.get(0).set(19, float(abs(24-snake.ySpots.get(0))));

    for (int bIndex = 0; bIndex < numBlocks; bIndex++) {

      if (((snake.xSpots.get(0) + bIndex) <= 24)) {
        if (((snake.ySpots.get(0) + bIndex) <= 24)) {
          if (((snake.xSpots.get(0) + bIndex) == 24)) {
            snake.brain.matrixValues.get(0).set(20, float(bIndex));
          } else if (((snake.ySpots.get(0) + bIndex) == 24)) {
            snake.brain.matrixValues.get(0).set(20, float(bIndex));
          }
        }

        if (((snake.ySpots.get(0) - bIndex) >= 0)) {
          if (((snake.xSpots.get(0) + bIndex) == 24)) {
            snake.brain.matrixValues.get(0).set(21, float(bIndex));
          } else if (((snake.ySpots.get(0) - bIndex) == 0)) {
            snake.brain.matrixValues.get(0).set(21, float(bIndex));
          }
        }
      }


      if (((snake.xSpots.get(0) - bIndex)) >= 0) {
        if (((snake.ySpots.get(0) + bIndex) <= 24)) {
          if (((snake.xSpots.get(0) - bIndex) == 0)) {
            snake.brain.matrixValues.get(0).set(22, float(bIndex));
          } else if (((snake.ySpots.get(0) + bIndex) == 24)) {
            snake.brain.matrixValues.get(0).set(22, float(bIndex));
          }
        }

        if (((snake.ySpots.get(0) - bIndex) >= 0)) {
          if (((snake.xSpots.get(0) - bIndex) == 0)) {
            snake.brain.matrixValues.get(0).set(23, float(bIndex));
          } else if (((snake.ySpots.get(0) - bIndex) == 0)) {
            snake.brain.matrixValues.get(0).set(23, float(bIndex));
          }
        }
      }
    }
  }

  void compute() {
    snake.brain.compute();
    
    if(snake.energy == 0) {
      respawn();
    }
    
    float highestValue = 0;
    int highestValueIndex = 0;
    for(int olnIndex = 0; olnIndex < snake.brain.matrixValues.get(snake.brain.matrixValues.size()-1).size(); olnIndex++) {
      if(snake.brain.matrixValues.get(snake.brain.matrixValues.size()-1).get(olnIndex) > highestValue) {
        highestValue = snake.brain.matrixValues.get(snake.brain.matrixValues.size()-1).get(olnIndex);
        highestValueIndex = olnIndex;
      }
    }
    
    if(highestValueIndex == 0) {
      snake.changeDirection("UP");
    } else if(highestValueIndex == 1) {
      snake.changeDirection("DOWN");
    } else if(highestValueIndex == 2) {
      snake.changeDirection("LEFT");
    } else if(highestValueIndex == 3) {
      snake.changeDirection("RIGHT");
    }
    
    if (snake.xSpots.get(0) == food.x && snake.ySpots.get(0) == food.y) {
      snake.ate();
      food.moveFood();
    }

    snake.move();

    if (snake.xSpots.get(0) > 24 || snake.xSpots.get(0) < 0 || snake.ySpots.get(0) > 24 || snake.ySpots.get(0) < 0) {
      respawn();
    }

    for (int sxIndex = 1; sxIndex < snake.xSpots.size(); sxIndex++) {
      if (snake.xSpots.get(0) == snake.xSpots.get(sxIndex)) {
        if (snake.ySpots.get(0) == snake.ySpots.get(sxIndex)) {
          respawn();
        }
      }
    }
  }
}
