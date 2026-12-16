class Gloob {
  int colour = 150;
  
  int age = 0;
  int status = 1;

  float xPos = 33;
  float yPos = 33;

  float xVel = 0;
  float yVel = 0;

  float xAcc = 0;
  float yAcc = 0;

  float hunger = 10;
  float health = 0;

  String shout = "";
  int counter = 0;
  int ageCounter = 0;
  int numLayers = 0;
  int lastLayer;

  ArrayList<Gene> genome = new ArrayList<Gene>();


  NeuralNet brain;

  Gloob(ArrayList<Gene> g) {
    genome = g;
    brain = new NeuralNet();

    //input layer
    brain.newLayer();
    numLayers++;
    lastLayer = numLayers - 1;
    for (int i = 0; i <6; i++) {
      brain.newNode(0);
    }

    //MIDDLE LAYER
    brain.newLayer();
    numLayers++;
    lastLayer = numLayers - 1;
    for (int i = 0; i < 6; i++) {
      brain.newNode(1);
    }

    //RANDOM LAYERS AND NODES
    //int randomLayer = (int)random(3, 6);
    //for (int i = 1; i < randomLayer; i++) {
    //  brain.newLayer();
    //  numLayers++;
    //  lastLayer = numLayers - 1;
    //  int randomNode = (int)random(1, 6);
    //  for (int j = 0; j <randomNode; j++) {
    //    brain.newNode(i+1);
    //    brain.numNodes++;
    //  }
    //}

    for (int i = 0; i < genome.size(); i++) {
      Gene bGene = genome.get(i);

      int highest = 0;

      if (bGene.layer1 >= bGene.layer2) {
        highest = bGene.layer1;
      } else {
        highest = bGene.layer2;
      }

      if (highest >= getNumLayer()) {
        int dif = highest - getNumLayer();
        for (int a = 0; a < dif+1; a++) {
          brain.newLayer();
          numLayers++;
          lastLayer = numLayers - 1;
        }
      }

      if (bGene.node1 >= (getLayerSize(bGene.layer1))) {
        int dif = bGene.node1 - (getLayerSize(bGene.layer1) - 1);
        for (int a = 0; a < dif; a++) {
          brain.newNode(bGene.layer1);
        }
      }

      if (bGene.node2 >= (getLayerSize(bGene.layer2))) {
        int dif = bGene.node2 - (getLayerSize(bGene.layer2) - 1);
        for (int a = 0; a < dif; a++) {
          brain.newNode(bGene.layer2);
        }
      }


      Node bNode1 = getNode(bGene.layer1, bGene.node1);
      Node bNode2 = getNode(bGene.layer2, bGene.node2);
      brain.newAxon(bNode1, bNode2, bGene.weight, bGene.type, bGene.recursion);
    }

    if (getLayerSize(lastLayer) < 6) {
      int dif = 6 - getLayerSize(lastLayer);
      for (int i = 0; i < dif; i++) {
        brain.newNode(lastLayer);
      }
    }

    ////output layer
    //brain.newLayer();
    //numLayers++;
    //lastLayer = numLayers - 1;
    //for (int i = 0; i < 6; i++) {
    //  brain.newNode(lastLayer);
    //}

    //RANDOM AXONS
    //for (int i = 0; i < brain.nodes.size(); i++) {
    //  for (int j = 0; j < brain.nodes.get(i).size(); j++) {
    //    int nodesAfter = 0;
    //    for (int a = (i+1); a < brain.nodes.size(); a++) {
    //      nodesAfter += brain.nodes.get(a).size();
    //    }
    //    int randNumAxon = (int)random(nodesAfter);
    //    for (int k = 0; k < randNumAxon; k++) {
    //      int randLayer = (int)random(1, brain.nodes.size());
    //       randLayer = i+1;
    //      int randNode = (int)random(brain.nodes.get(randLayer).size());
    //      float randWeight = random(1);

    //      float randType = random(-2, 2);
    //      while (randType == 0) {
    //        randType = random(-2, 2);
    //      }
    //      if (randLayer < i) {
    //        brain.newAxon(brain.nodes.get(i).get(j), brain.nodes.get(randLayer).get(randNode), randWeight, randType, 1);
    //      } else {
    //        brain.newAxon(brain.nodes.get(i).get(j), brain.nodes.get(randLayer).get(randNode), randWeight, randType, 0);
    //      }
    //    }
    //  }
    //}
  }

  int getNumLayer() {
    return brain.nodes.size();
  }

  int getLayerSize(int i) {
    return brain.nodes.get(i).size();
  }

  Node getNode(int i, int j) {
    return brain.nodes.get(i).get(j);
  }

  int getNumAxon() {
    return brain.axons.size();
  }

  Axon getAxon(int i) {
    return brain.axons.get(i);
  }

  void think() {
    if (status == 1) {
      brain.nodes.get(0).get(0).value = (hunger);
      brain.nodes.get(0).get(1).value = (health);
      brain.nodes.get(0).get(2).value = ((int)xPos);
      brain.nodes.get(0).get(3).value = ((int)yPos);
      brain.nodes.get(0).get(4).value = ((mouseX));
      brain.nodes.get(0).get(5).value = ((mouseY));
    }
  }

  void compute() {
    ageCounter++;
    if(ageCounter > 100) {
      age++;
      shout = "" + age;
      ageCounter = 0;
    }
    counter++;
    if (counter > 1) {
      hunger--;
      if (hunger < 0) {
        hunger = 0;
        health--;
        if (health < 0) {
          health = 0;
          status = 0;
          colour = 0;
        }
      }
      counter = 0;
    }
    if (status == 1) {

      xPos += xVel;
      yPos += yVel;
    }
    if ( mouseX < (xPos + 10) ) {
      if ( mouseX > (xPos - 10) ) {
        if ( mouseY > (yPos - 10) ) {
          if ( mouseY < (yPos + 10) ) {
            hunger += 2;
            if ( hunger > 100) {
              hunger = 100;
              if (health < 100) {
                health += 10;
                hunger = 1;
                if (health > 100) {
                  health = 100;
                }
              }
            }
          }
        }
      }
    }
  }


  void output() {
    if (status == 1 ) {

      xVel = (brain.nodes.get(lastLayer).get(0).value); // - (brain.nodeNet.get(lastLayer).get(1).value);

      yVel = (brain.nodes.get(lastLayer).get(1).value) - sigmoid(brain.nodes.get(lastLayer).get(3).value);
    }
  }

  void draw() {
    int text = shout.length();
    text(shout, xPos - (text *2), yPos - 15);
    fill(colour);
    ellipse(xPos, yPos, 25, 25);
  }
}