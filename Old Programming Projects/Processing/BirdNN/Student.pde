  class Student {
  Brain brain;
  float score;
  int numTested = 0;
  int numCorrect = 0;

  Student() {
    brain = new Brain();
    score = 0;
  }

  Student(Brain b) {
    brain = b;
  }

  void draw() {
    pushMatrix();
    translate(600, 0);
    brain.draw();
    popMatrix();
  }

  void compute(ArrayList<Bird> ts) {
    //ts = training set
    for (int a = 0; a < ts.size(); a++) {
      brain.matrixValues.get(0).set(0, ts.get(a).bodyWidth);
      brain.matrixValues.get(0).set(1, ts.get(a).beakSize);
      brain.compute();
      int highest = 0;

      //if (brain.matrixValues.get(brain.matrixValues.size()-1).get(0) == brain.matrixValues.get(brain.matrixValues.size()-1).get(1)) {
      //  highest = 3;
      //} else 
      if (brain.matrixValues.get(brain.matrixValues.size()-1).get(0) > brain.matrixValues.get(brain.matrixValues.size()-1).get(1)) {
        highest = 1;
      } else {
        highest = 2;
      }

      numTested++;
      if (highest == ts.get(a).colour) {
        numCorrect++;
      }
    }
    score = numCorrect;
    
  }
  
  void compute() {
    brain.compute();
  }
}