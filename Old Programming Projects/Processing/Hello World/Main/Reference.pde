/*
Cell cell;
ArrayList<Cell> cellArray = new ArrayList<Cell>();

void setup() {
  size(500, 500);
  cellArray.add(new Cell(cellArray));
  cellArray.get(0).x = 100;
  cellArray.get(0).y = 100;
  cellArray.get(0).xSpeed = 5;
  cellArray.get(0).ySpeed = 1;

  cellArray.add(new Cell(cellArray));
  cellArray.get(1).x = 400;
  cellArray.get(1).y = 100;
  cellArray.get(1).xSpeed = -5;
  cellArray.get(1).ySpeed = 1;
}

void draw() {
  background(0);
  collision(cellArray.get(0), cellArray.get(1));
  for (Cell cell : cellArray) {
    cell.draw();
  }
}

class Cell {
  int mass = 10;
  int count = 0;
  int radius = 25;
  int diameter = 50;
  float x = (float)(Math.random() * 500);
  float y = (float)(Math.random() * 500);
  float xSpeed = (float)(Math.random() * 5);
  float ySpeed = (float)(Math.random() * 5);
  ArrayList<Cell> otherCells;
  int colour = 255;
  
  Cell(ArrayList<Cell> others) {
    ellipse(x, y, 100, 100);
    otherCells = others;
  }

  void draw() {
    x += xSpeed;
    y += ySpeed;
    if (x > 500 || x < 0) {
      xSpeed = -xSpeed;
    }
    if (y > 500 ||y < 0) {
      ySpeed = -ySpeed;
    }

    ellipse(x, y, diameter, diameter);
    fill(colour);
  }
}


void collision(Cell firstBall, Cell secondBall) {
  if (firstBall.x + firstBall.radius + secondBall.radius > secondBall.x 
    && firstBall.x < secondBall.x + firstBall.radius + secondBall.radius
    && firstBall.y + firstBall.radius + secondBall.radius > secondBall.y 
    && firstBall.y < secondBall.y + firstBall.radius + secondBall.radius)
  {
    double distance = Math.sqrt(
      ((firstBall.x - secondBall.x) * (firstBall.x - secondBall.x))
      + ((firstBall.y - secondBall.y) * (firstBall.y - secondBall.y))
      );
    if (distance < firstBall.radius + secondBall.radius)
    {
      float collisionPointX = 
        ((firstBall.x * secondBall.radius) + (secondBall.x * firstBall.radius)) 
        / (firstBall.radius + secondBall.radius);

      float collisionPointY = 
        ((firstBall.y * secondBall.radius) + (secondBall.y * firstBall.radius)) 
        / (firstBall.radius + secondBall.radius);


      ellipse(collisionPointX, collisionPointY, 20, 20);

      float newVelX1 = (firstBall.xSpeed * (firstBall.mass - secondBall.mass) + (2 * secondBall.mass * secondBall.xSpeed)) / (firstBall.mass + secondBall.mass);
      firstBall.xSpeed = newVelX1;
      float newVelY1 = (firstBall.ySpeed * (firstBall.mass - secondBall.mass) + (2 * secondBall.mass * secondBall.ySpeed)) / (firstBall.mass + secondBall.mass);
      firstBall.ySpeed = newVelY1;
      float newVelX2 = (secondBall.xSpeed * (secondBall.mass - firstBall.mass) + (2 * firstBall.mass * firstBall.xSpeed)) / (firstBall.mass + secondBall.mass);
      secondBall.xSpeed = newVelX2;
      float newVelY2 = (secondBall.ySpeed * (secondBall.mass - firstBall.mass) + (2 * firstBall.mass * firstBall.ySpeed)) / (firstBall.mass + secondBall.mass);
      secondBall.ySpeed = newVelY2;

      firstBall.x = firstBall.x + newVelX1;
      firstBall.y = firstBall.y + newVelY1;
      secondBall.x = secondBall.x + newVelX2;
      secondBall.y = secondBall.y + newVelY2;
      firstBall.colour = 150;
      secondBall.colour = 150;
    }
  } else {
    firstBall.colour = 255;
    secondBall.colour = 255;
  }
}
*/