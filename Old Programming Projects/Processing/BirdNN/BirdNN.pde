boolean training;
int brainWindowSize = 800;
int numBlocks = 25;

Student student;

ArrayList<Student> studentPopulation;
ArrayList<Student> nextStudentGeneration;


ArrayList<Bird> trainingSet;

int studentNum = 50;

int time;
int studentGenIndex;
int studentIndex;

float mutationRate = 0.25;

Input input1;
Input input2;

float confidenceLevel = 0;

void setup() {
  training = false;
  size(1400, 800);
  setupSigmoid();

  input1 = new Input(210, 140);
  input2 = new Input(210, 240);

  student = new Student();

  time = 0;
  studentGenIndex = 0;
  studentIndex = 0;
  studentPopulation = new ArrayList<Student>();
  nextStudentGeneration = new ArrayList<Student>();

  trainingSet = new ArrayList<Bird>();
  setupTrainingSet();
  setupGeneration();
}

void draw() {
  time++;
  background(0);
  frameRate(60);

  if (training) {
    studentPopulation.get(studentIndex).compute(trainingSet);
    studentPopulation.get(studentIndex).draw();
    respawn();
  } else {
    studentPopulation.get(studentIndex).compute();
    studentPopulation.get(studentIndex).draw();
    studentPopulation.get(studentIndex).brain.matrixValues.get(0).set(0, input1.value);
    studentPopulation.get(studentIndex).brain.matrixValues.get(0).set(1, input2.value);
  }

  input1.draw();
  input2.draw();

  fill(255);

  textAlign(LEFT);
  text("Time: " + time, 5, 550);
  text("Score: " + student.score, 5, 570);
  text("Generation: " + studentGenIndex, 5, 590);
  text("Student Number: " + studentIndex, 5, 610);
  String str = "";
  if (studentPopulation.get(studentIndex).brain.matrixValues.get(studentPopulation.get(studentIndex).brain.matrixValues.size()-1).get(0) >studentPopulation.get(studentIndex).brain.matrixValues.get(studentPopulation.get(studentIndex).brain.matrixValues.size()-1).get(1)) {
    str = "Green";
  } else {
    str = "Red";
  }
  text("Most likely color: " + str, 5, 630);
  text("Probability of green: " + studentPopulation.get(studentIndex).brain.matrixValues.get(studentPopulation.get(studentIndex).brain.matrixValues.size()-1).get(0), 5, 650);
  text("Probability of red: " + studentPopulation.get(studentIndex).brain.matrixValues.get(studentPopulation.get(studentIndex).brain.matrixValues.size()-1).get(1), 5, 670);
  text("Confidence Level: " + confidenceLevel* 100 + " % ", 5, 690);
  textSize(48);
  String str2 = "";
  if (training) {
    fill(255);
    str2 = "Learning";
  } else {
    if (str == "Red") {
      fill(color(255, 0, 0));
      str2 = str;
    } else {
      fill(color(0, 255, 0));
      str2 = str;
    }
  }
  text(str2, 400, 550);
  textSize(18);
  fill(color(255));
  text("Body Width", 100, 150);
  text("Beak Size", 100, 250);
  text("0", 210, 130);
  text("30", 600, 130);
  text("0", 210, 230);
  text("30", 600, 230);
  text("Body Width", 670, 270);
  text("Beak Size", 690, 540);
  text("Probability of green", 1225, 270);
  text("Probability of red", 1225, 540);
  textSize(12);
}

void setupGeneration() {
  for (int sIndex = 0; sIndex < studentNum; sIndex++) {
    studentPopulation.add(new Student());
  }
}

void createGeneration() {
  nextStudentGeneration = new ArrayList<Student>();
  for (int nsgIndex = 0; nsgIndex < studentNum * 0.15; nsgIndex++) {
    float ssHighest = 0;
    int ssIndex = 0;
    for (int spIndex = 0; spIndex < studentPopulation.size(); spIndex++) {
      if (studentPopulation.get(spIndex).score > ssHighest) {
        ssHighest = studentPopulation.get(spIndex).score;
        ssIndex = spIndex;
      }
    }

    nextStudentGeneration.add(studentPopulation.get(ssIndex));
    studentPopulation.remove(ssIndex);
  }

  //println("---");
  for (int a = 0; a < nextStudentGeneration.size(); a++) {
    //println(nextStudentGeneration.get(a).score);
  }

  studentPopulation = new ArrayList<Student>();

  for (int sIndex = 0; sIndex < studentNum; sIndex++) {
    int parentA = int(random(0, nextStudentGeneration.size()));
    int parentB = int(random(0, nextStudentGeneration.size()));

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
          tempBrain.matrixValues.get(lIndex).set(lnIndex, nextStudentGeneration.get(parentA).brain.matrixValues.get(lIndex).get(lnIndex) * modifier);
        } else {
          tempBrain.matrixValues.get(lIndex).set(lnIndex, nextStudentGeneration.get(parentB).brain.matrixValues.get(lIndex).get(lnIndex)  * modifier);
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
            tempBrain.matrixWeights.get(lIndex).get(lnIndex).set(plnIndex, nextStudentGeneration.get(parentA).brain.matrixWeights.get(lIndex).get(lnIndex).get(plnIndex) * modifier);
          } else {
            tempBrain.matrixWeights.get(lIndex).get(lnIndex).set(plnIndex, nextStudentGeneration.get(parentB).brain.matrixWeights.get(lIndex).get(lnIndex).get(plnIndex) * modifier);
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
          tempBrain.matrixBias.get(lIndex).set(lnIndex, nextStudentGeneration.get(parentA).brain.matrixBias.get(lIndex).get(lnIndex) * modifier);
        } else {
          tempBrain.matrixBias.get(lIndex).set(lnIndex, nextStudentGeneration.get(parentB).brain.matrixBias.get(lIndex).get(lnIndex) * modifier);
        }
      }
    }
    studentPopulation.add(new Student(tempBrain));
  }
}



void respawn() {
  float scoreTotal =0.0;
  float scoreAverage = 0.0;
  time = 0;
  studentIndex++;
  if (studentIndex >= studentNum) {
    studentIndex = 0;
    studentGenIndex++;
    for (int a = 0; a < studentPopulation.size(); a++) {
      scoreTotal += studentPopulation.get(a).score;
    }
    scoreAverage = scoreTotal / studentNum;
    confidenceLevel = scoreAverage / 21;

    createGeneration();
  }
  student = studentPopulation.get(studentIndex);
}

void setupTrainingSet() {
  //green = 1
  //red = 2
  trainingSet.add(new Bird(9.1, 22.3, 1));
  trainingSet.add(new Bird(15.4, 7.4, 2));
  trainingSet.add(new Bird(7.4, 12.6, 1));
  trainingSet.add(new Bird(6.1, 19.4, 1));
  trainingSet.add(new Bird(21.5, 6.8, 2));
  trainingSet.add(new Bird(4.5, 4.2, 1));
  trainingSet.add(new Bird(1.2, 3, 1));
  trainingSet.add(new Bird(1.8, 11, 1));
  trainingSet.add(new Bird(11, 18.7, 1));
  trainingSet.add(new Bird(5, 14.2, 1));
  trainingSet.add(new Bird(3.4, 1, 1));
  trainingSet.add(new Bird(5.2, 9.1, 1));
  trainingSet.add(new Bird(3.1, 21, 1));
  trainingSet.add(new Bird(15.7, 23, 2));
  trainingSet.add(new Bird(8.2, 3.7, 2));
  trainingSet.add(new Bird(11, 18.3, 2));
  trainingSet.add(new Bird(13, 4.9, 2));
  trainingSet.add(new Bird(17, 13, 2));
  trainingSet.add(new Bird(19, 4.6, 2));
  trainingSet.add(new Bird(21, 18.4, 2));
  trainingSet.add(new Bird(14.1, 18.7, 2));
  trainingSet.add(new Bird(16.8, 21, 2));
}

void keyPressed() {
  if (keyCode == UP) {
  } else if (keyCode == DOWN) {
  } else if (keyCode == LEFT) {
  } else if (keyCode == RIGHT) {
  } else if (keyCode == ENTER) {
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
    if (training) {
      training = false;
    } else {
      training = true;
    }
  } else if (keyCode == BACKSPACE) {
  } else {
  }
}

void mousePressed() {
  if ((mouseX > input1.xBox+input1.startingX) && (mouseX < (input1.xBox + 10 +input1.startingX)) && (mouseY > input1.yBox +input1.startingY) && (mouseY < (input1.yBox + 10 +input1.startingY))) {
    input1.clicked = true;
  }
  if ((mouseX > input2.xBox+input2.startingX) && (mouseX < (input2.xBox + 10 +input2.startingX)) && (mouseY > input2.yBox +input2.startingY) && (mouseY < (input2.yBox + 10 +input2.startingY))) {
    input2.clicked = true;
  }
}

void mouseReleased() {
  input1.clicked = false;
  input2.clicked = false;
}

void mouseDragged() {
  if (input1.clicked) {

    input1.xBox = mouseX-210;
    if (input1.xBox < 0) {
      input1.xBox = 0;
    } else if (input1.xBox > 400) {
      input1.xBox = 400;
    }
  }

  if (input2.clicked) {

    input2.xBox = mouseX-210;
    if (input2.xBox < 0) {
      input2.xBox = 0;
    } else if (input2.xBox > 400) {
      input2.xBox = 400;
    }
  }
}
