class Snake {
  Brain brain;

  ArrayList<Integer> xSpots;
  ArrayList<Integer> ySpots;

  String direction = "";
  String lastDirection = "";

  int energy;
  int score; 

  Snake() {
    brain = new Brain();

    xSpots = new ArrayList<Integer>();
    ySpots = new ArrayList<Integer>();

    xSpots.add(int(random(0, numBlocks)));
    ySpots.add(int(random(0, numBlocks)));
    energy = 200;
    score = 0;
  }

  Snake(Brain b) {
    brain = b;

    xSpots = new ArrayList<Integer>();
    ySpots = new ArrayList<Integer>();

    xSpots.add(int(random(0, numBlocks)));
    ySpots.add(int(random(0, numBlocks)));
    energy = 200;
    score = 0;
  }

  void draw() {
    pushMatrix();
    translate(600, 0);
    brain.draw();
    popMatrix();
  }

  void changeDirection(String dir) {
    lastDirection = direction;
    if (dir == "UP") {
      if (lastDirection != "DOWN") {
        direction = "UP";
      }
    } else if (dir == "DOWN") {
      if (lastDirection != "UP") {
        direction = "DOWN";
      }
    } else if (dir == "LEFT") {
      if (lastDirection != "RIGHT") {
        direction = "LEFT";
      }
    } else if (dir == "RIGHT") {
      if (lastDirection != "LEFT") {
        direction = "RIGHT";
      }
    }
  }

  void move() {
    energy--;
    score++;
    ArrayList<Integer> txSpots = new ArrayList<Integer>();
    ArrayList<Integer> tySpots = new ArrayList<Integer>();

    for (int sIndex = 0; sIndex < xSpots.size(); sIndex++) {
      txSpots.add(xSpots.get(sIndex));
      tySpots.add(ySpots.get(sIndex));
    }

    if (direction == "UP") {
      ySpots.set(0, ySpots.get(0)-1);
    } else if (direction == "DOWN") {
      ySpots.set(0, ySpots.get(0)+1);
    } else if (direction == "LEFT") {
      xSpots.set(0, xSpots.get(0)-1);
    } else if (direction == "RIGHT") {
      xSpots.set(0, xSpots.get(0)+1);
    }

    for (int sIndex = 1; sIndex < xSpots.size(); sIndex++) {
      xSpots.set(sIndex, txSpots.get(sIndex-1));
      ySpots.set(sIndex, tySpots.get(sIndex-1));
    }
  }

  void ate() {
    score += 100 + energy;
    energy += 100;
    if (direction == "UP") {
      xSpots.add(xSpots.get(0));
      ySpots.add(ySpots.get(0)-1);
    } else if (direction == "DOWN") {
      xSpots.add(xSpots.get(0));
      ySpots.add(ySpots.get(0)+1);
    } else if (direction == "LEFT") {
      xSpots.add(xSpots.get(0)-1);
      ySpots.add(ySpots.get(0));
    } else if (direction == "RIGHT") {
      xSpots.add(xSpots.get(0));
      ySpots.add(ySpots.get(0)+1);
    }
  }
}
