class worker {
  int colour = 255;
  float xPos = (int)random(500);
  float yPos = (int)random(500);

  float xVel = (int)random(0);
  float yVel = (int)random(0);

  float xAcc = 0;
  float yAcc = 0;

  int hunger = 0;
  int health = 100;
  
  String shout = "";
  
  ArrayList<Action> action = new ArrayList<Action>();
  ArrayList<Observation> observation = new ArrayList<Observation>();
  
  worker() {
  }

  void draw() {    //String text = (int)xPos + " " + (int)yPos;
    int text2 = shout.length();
    text(shout, xPos - (text2 *2), yPos - 15);
    fill(colour);
    ellipse(xPos, yPos, 25, 25);
  }

  void compute() {
    hunger++;
    if(hunger > 100) {
      shout = "I'm hungry.";
    }
    if (health > 0) {
      if (hunger > 100 ) {
        health -= hunger/100;
        if (health < 0) {
          health = 0;
          shout = "I died!";
        }
      }
    }
    
    getInput();
  }
  
  void getInput() {

  }
  
  void move() {


    if (health == 0) {
      colour = 100;
    }

    if (health > 0) {

      int number = 0;

      number = (int)random(12);
      if (number > 5) {
        xAcc += 0.1;
      } else {
        xAcc -= 0.1;
      }

      number = (int)random(12);
      if (number > 5) {
        yAcc += 0.1;
      } else {
        yAcc -= 0.1;
      }

      xVel += xAcc;
      yVel += yAcc;

      xPos += xVel;
      yPos += yVel;

      if (xPos > 490) {
        xPos = 490;
      } else if (xPos < 10) {
        xPos = 10;
      }
      if (yPos > 490) {
        yPos = 490;
      } else if (yPos < 10) {
        yPos = 10;
      }
    }
  }
}