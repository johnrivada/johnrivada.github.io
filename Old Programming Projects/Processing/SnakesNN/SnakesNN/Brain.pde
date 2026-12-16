class Brain {
  ArrayList<Node> inputLayer;
  ArrayList<Node> firstHiddenLayer;
  ArrayList<Node> secondHiddenLayer;
  ArrayList<Node> outputLayer;

  int numInputLayer;
  int numHiddenLayer;
  int numOutputLayer;


  Float[][] firstConnection;
  Float[][] secondConnection;
  Float[][] thirdConnection;

  boolean isThinking;

  Brain() {
    numInputLayer = 24;
    numHiddenLayer = 18;
    numOutputLayer = 4;

    firstConnection = new Float[numInputLayer][numHiddenLayer];
    secondConnection = new Float[numHiddenLayer][numHiddenLayer];
    thirdConnection = new Float[numHiddenLayer][numOutputLayer];

    isThinking = true;

    for (int a = 0; a < numInputLayer; a++) {
      for (int b = 0; b < numHiddenLayer; b++) {
        firstConnection[a][b] = random(-10, 10);
      }
    }

    for (int a = 0; a < numHiddenLayer; a++) {
      for (int b = 0; b < numHiddenLayer; b++) {
        secondConnection[a][b] = random(-10, 10);
      }
    }

    for (int a = 0; a < numHiddenLayer; a++) {
      for (int b = 0; b < numOutputLayer; b++) {
        thirdConnection[a][b] = random(0, 10);
      }
    }

    inputLayer = new ArrayList<Node>();
    for (int i = 0; i < numInputLayer; i++) {
      inputLayer.add(new Node(450, 20+(i*33)));
    }

    firstHiddenLayer = new ArrayList<Node>();
    for (int i = 0; i < numHiddenLayer; i++) {
      firstHiddenLayer.add(new Node(750, 23 +(i*20)+(i*23)));
    }

    secondHiddenLayer = new ArrayList<Node>();
    for (int i = 0; i < numHiddenLayer; i++) {
      secondHiddenLayer.add(new Node(1050, 23 +(i*20)+(i*23)));
    }

    outputLayer = new ArrayList<Node>();
    for (int i = 0; i < numOutputLayer; i++) {
      outputLayer.add(new Node(1350, 144 +(i*20)+(i*144)));
    }
  }
  void draw() {
    drawConnections();
    for (int i = 0; i < inputLayer.size(); i++) {
      inputLayer.get(i).draw();
    }

    for (int i = 0; i < firstHiddenLayer.size(); i++) {
      firstHiddenLayer.get(i).draw();
    }

    for (int i = 0; i < secondHiddenLayer.size(); i++) {
      secondHiddenLayer.get(i).draw();
    }

    for (int i = 0; i < outputLayer.size(); i++) {
      outputLayer.get(i).draw();
    }

    
  }

  void getInfo() {

    for (int a = 0; a < inputLayer.size(); a++) {
      inputLayer.get(a).colorCurrent = inputLayer.get(a).colorOff;
    }
    Float[] up = checkDirection(0, 1);
    inputLayer.get(0).setState(up[0]);
    inputLayer.get(8).setState(up[1]);
    inputLayer.get(16).setState(up[2]);

    Float[] down = checkDirection(0, -1);
    inputLayer.get(1).setState(down[0]);
    inputLayer.get(9).setState(down[1]);
    inputLayer.get(17).setState(down[2]);

    Float[] left = checkDirection(-1, 0);
    inputLayer.get(2).setState(left[0]);
    inputLayer.get(10).setState(left[1]);
    inputLayer.get(18).setState(left[2]);

    Float[] right = checkDirection(1, 0);
    inputLayer.get(3).setState(right[0]);
    inputLayer.get(11).setState(right[1]);
    inputLayer.get(19).setState(right[2]);

    Float[] upLeft = checkDirection(-1, 1);
    inputLayer.get(4).setState(upLeft[0]);
    inputLayer.get(12).setState(upLeft[1]);
    inputLayer.get(20).setState(upLeft[2]);

    Float[] upRight = checkDirection(1, 1);
    inputLayer.get(5).setState(upRight[0]);
    inputLayer.get(13).setState(upRight[1]);
    inputLayer.get(21).setState(upRight[2]);

    Float[] downLeft = checkDirection(1, -1);
    inputLayer.get(6).setState(downLeft[0]);
    inputLayer.get(14).setState(downLeft[1]);
    inputLayer.get(22).setState(downLeft[2]);

    Float[] downRight = checkDirection(-1, -1);
    inputLayer.get(15).setState(downRight[0]);
    inputLayer.get(7).setState(downRight[1]);
    inputLayer.get(23).setState(downRight[2]);
  }

  Float[] checkDirection(int dirX, int dirY) {
    int currentX;
    int currentY;

    Float[] looking = new Float[3];

    float counter;

    looking[0] = 0.0;
    looking[1] = 0.0;
    looking[2] = 0.0;

    //food
    counter = 0;
    currentX = snake.xSpots.get(0);
    currentY = snake.ySpots.get(0);
    while ( (currentX >= 0) && (currentX < numBlocks) && (currentY >= 0) && (currentY < numBlocks) ) {
      if (currentX == food.x) {
        if (currentY == food.y) {
          looking[0] = (20-counter)/20;
        }
      }
      currentX = currentX + dirX;
      currentY = currentY + dirY;
      counter++;
    }

    //tail
    counter = 0;
    currentX = snake.xSpots.get(0);
    currentY = snake.ySpots.get(0);
    while ( (currentX >= 0) && (currentX < numBlocks) && (currentY >= 0) && (currentY < numBlocks) ) {
      if (currentX == snake.xSpots.get(snake.xSpots.size()-1)) {
        if (currentY == snake.ySpots.get(snake.ySpots.size()-1)) {
          looking[1] = counter/20;
        }
      }
      currentX = currentX + dirX;
      currentY = currentY + dirY;
      counter++;
    }

    //wall
    counter = 0;
    currentX = snake.xSpots.get(0);
    currentY = snake.ySpots.get(0);
    while ( (currentX >= 0) && (currentX < numBlocks) && (currentY >= 0) && (currentY < numBlocks) ) {
      currentX = currentX + dirX;
      currentY = currentY + dirY;
      counter++;
    }
    looking[2] = counter/20;

    return looking;
  }

  void compute() {

    for (int a = 0; a < inputLayer.size(); a++) {
      for (int b = 0; b < firstHiddenLayer.size(); b++) {
        float sum = 0;
        sum += inputLayer.get(a).value * firstConnection[a][b];
        firstHiddenLayer.get(b).setState(sigmoid(sum));
      }
    }

    for (int a = 0; a < firstHiddenLayer.size(); a++) {
      for (int b = 0; b < secondHiddenLayer.size(); b++) {
        float sum = 0;
        sum += firstHiddenLayer.get(a).value * secondConnection[a][b];
        secondHiddenLayer.get(b).setState(sigmoid(sum));
      }
    }

    for (int a = 0; a < secondHiddenLayer.size(); a++) {
      for (int b = 0; b < outputLayer.size(); b++) {
        float sum = 0;
        sum += secondHiddenLayer.get(a).value * thirdConnection[a][b];
        outputLayer.get(b).setState(sigmoid(sum));
      }
    }

    int direction = 0;
    int secondDirection = -1;
    float highest = 0;
    
    for (int a = 0; a < outputLayer.size(); a++ ) {
      if (outputLayer.get(a).value > highest) {
        highest = outputLayer.get(a).value;
        secondDirection = direction;
        direction = a;
      }
    }
    
    if(direction == 1 && snake.lastPressed == "UP") {
      direction = secondDirection;
    } else if(direction == 2 && snake.lastPressed == "DOWN") {
      direction = secondDirection;
    } else if(direction == 3 && snake.lastPressed == "RIGHT") {
      direction = secondDirection;
    } else if(direction == 4 && snake.lastPressed == "LEFT") {
      direction = secondDirection;
    }

    if (isThinking) {
      if (direction == 0) {
        snake.move("UP");
      } else if (direction == 1) {
        snake.move("DOWN");
      } else if (direction == 2) {
        snake.move("RIGHT");
      } else {
        snake.move("LEFT");
      }
    }
  }

  void toggleThink() {
    if (isThinking) {
      isThinking = false;
    } else {
      isThinking = true;
    }
  }

  void drawConnections() {
    for (int i = 0; i < inputLayer.size(); i++) {
      for (int j = 0; j < firstHiddenLayer.size(); j++) {
        //strokeWeight(0.2);
        //line(450, 20+(i*33) , 750, 23 +(j*20)+(j*23));
      }
    }
    
    for (int i = 0; i < firstHiddenLayer.size(); i++) {
      for (int j = 0; j < secondHiddenLayer.size(); j++) {
        //strokeWeight(1);
        //line(750, 23 +(i*20)+(i*23), 1050, 23 +(j*20)+(j*23));
      }
    }
  }
}
