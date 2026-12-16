
class Snake {
  ArrayList<Integer> xSpots = new ArrayList<Integer>();
  ArrayList<Integer> ySpots = new ArrayList<Integer>();
  String lastPressed = "";
  Brain brain;

  int energy;
  int score;
  Snake() {

    int xRand = int(random(0, numBlocks));
    int yRand = int(random(0, numBlocks));

    xSpots.add(int(xRand));
    ySpots.add(int(yRand));

    brain = new Brain();
    energy = 200;
    score = 0;
  }
  
  Snake(Brain b) {

    int xRand = int(random(0, numBlocks));
    int yRand = int(random(0, numBlocks));
    

    xSpots.add(int(xRand));
    ySpots.add(int(yRand));

    brain = b;
    energy = 200;
    score = 0;
  }
  
  void move(String dir) {

    ArrayList<Integer> xTemp = new ArrayList<Integer>();
    ArrayList<Integer> yTemp = new ArrayList<Integer>();

    for (int i = 0; i < xSpots.size(); i++) {
      xTemp.add(xSpots.get(i));
      yTemp.add(ySpots.get(i));
    }

    switch(dir) {
    case "UP":
      lastPressed = "UP";
      if ((ySpots.get(0)-1) >= 0) {
        if (checkMove(xSpots.get(0), ySpots.get(0)-1)) {
          ySpots.set(0, ySpots.get(0)-1);
          for (int i = 1; i < ySpots.size(); i++) {
            ySpots.set(i, yTemp.get(i-1));
            xSpots.set(i, xTemp.get(i-1));
          }
        } else {
          respawn();
        }
      } else {
        respawn();
      }

      break;

    case "DOWN":
      lastPressed = "DOWN";
      if ((ySpots.get(0)-1) < numBlocks-2) {
        if (checkMove(xSpots.get(0), ySpots.get(0)+1)) {
          ySpots.set(0, ySpots.get(0)+1);

          for (int i = 1; i < ySpots.size(); i++) {
            ySpots.set(i, yTemp.get(i-1));
            xSpots.set(i, xTemp.get(i-1));
          }
        } else {
          respawn();
        }
      } else {
        respawn();
      }

      break;
    case "LEFT":
      lastPressed = "LEFT";
      if ((xSpots.get(0)-1) >= 0) {
        if (checkMove(xSpots.get(0)-1, ySpots.get(0))) {
          xSpots.set(0, xSpots.get(0)-1);

          for (int i = 1; i < ySpots.size(); i++) {
            ySpots.set(i, yTemp.get(i-1));
            xSpots.set(i, xTemp.get(i-1));
          }
        } else {
          respawn();
        }
      } else {
        respawn();
      }

      break;
    case "RIGHT":
      lastPressed = "RIGHT";
      if ((xSpots.get(0)-1) < numBlocks-2) {
        if (checkMove(xSpots.get(0)+1, ySpots.get(0))) {
          xSpots.set(0, xSpots.get(0)+1);

          for (int i = 1; i < ySpots.size(); i++) {
            ySpots.set(i, yTemp.get(i-1));
            xSpots.set(i, xTemp.get(i-1));
          }
        } else {
          respawn();
        }
      } else {
        respawn();
      }

      break;
    }

    if ((xSpots.get(0) == food.x) && (ySpots.get(0) == food.y)) {
      xSpots.add(xTemp.get(xTemp.size()-1));
      ySpots.add(yTemp.get(yTemp.size()-1));

      food.moveFood();
      energy +=100;
      score += 100+energy;
      
      numFoodCaught++;
    }
    energy--;
    if(energy < 0) {
      respawn();
    }
  }

  boolean checkMove(int x, int y) {
    for (int a = 0; a < xSpots.size(); a++) {
      if (xSpots.get(a) == x) {
        if (ySpots.get(a) == y) {
          return false;
        }
      }
    }
    return true;
  }

  void compute() {
    brain.getInfo();
    brain.compute();
  }
}
