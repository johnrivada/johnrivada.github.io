ArrayList<ArrayList<Node>> nodeNet = new ArrayList<ArrayList<Node>>();
ArrayList<Axon> axonNet = new ArrayList<Axon>();

int[] keyPresses = new int[26]; 
int counter = 0;
int numNodes = 0;

void setup() {
  size(500, 500);
  for (int i = 0; i < keyPresses.length; i++) {
    keyPresses[i] = 0;
  }
  
  newLayer();
  
  for(int i = 0; i < 4; i++) {
    newNode(0);
  }
  
  int randLayer = (int)random(4);
  for(int i = 0; i < randLayer; i++) {
    newLayer();
  }
  
  newLayer();
  for(int i = 0; i < 4; i++) {
    newNode(randLayer+1);
  }
}

void newLayer() {
  nodeNet.add( new ArrayList<Node>());
}

void newNode(int layer) {
  nodeNet.get(layer).add(new Node());
}

void newAxon(Node o, Node i, float w, int t, int r) {
  axonNet.add (new Axon(o, i, w, t, r));
}


void randomNet() {

  int randomLayer = (int)random(3, 6);

  for (int i = 0; i < randomLayer; i++) {
    newLayer();
    int randomNode = (int)random(1, 6);
    for (int j = 0; j <randomNode; j++) {
      newNode(i);
      numNodes++;
    }
  }

  for (int i = 0; i < nodeNet.size(); i++) {
    for (int j = 0; j < nodeNet.get(i).size(); j++) {
      int nodesAfter = 0;
      for (int a = (i+1); a < nodeNet.size(); a++) {
        nodesAfter += nodeNet.get(a).size();
      }
      int randNumAxon = (int)random(nodesAfter);
      for (int k = 0; k < randNumAxon; k++) {
        int randLayer = (int)random(1, nodeNet.size());
        int randNode = (int)random(nodeNet.get(randLayer).size());
        int randWeight = (int)random(1,4);
        
        int randType = (int)random(-2, 2);
        while (randType == 0) {
          randType = (int)random(-2, 2);
        }
        if(randLayer < i) {
          //newAxon(nodeNet.get(i).get(j), nodeNet.get(randLayer).get(randNode), randWeight, randType, 1);
        } else {
          newAxon(nodeNet.get(i).get(j), nodeNet.get(randLayer).get(randNode), randWeight, randType, 0);
        }
      }
    }
  }
}

void draw() {

  background(0);

  int windowLength = 500;
  int windowWidth = 500;

  int netLength = windowLength;
  int netWidth = windowLength;

  float axonLength = netLength/nodeNet.size();
  counter++;
  if (counter > 1) {
    for (int i = 1; i < nodeNet.size(); i++) {
      for (int j = 0; j< nodeNet.get(i).size(); j++) {
        nodeNet.get(i).get(j).respond();
      }
    }
    counter = 0;
  }
  for (int i = 0; i < axonNet.size(); i++) {
    axonNet.get(i).draw();
  }
  for (int i = 0; i < nodeNet.size(); i++) {
    for (int j = 0; j< nodeNet.get(i).size(); j++) {
      float nodeVertSpace = netLength / nodeNet.get(i).size();
      nodeNet.get(i).get(j).draw((axonLength/2) + axonLength * i, (nodeVertSpace / 2) + nodeVertSpace * j);
    }
  }
}

void keyPressed() {
  int keyIndex = -1;
  if (key >= 'A' && key <= 'Z') {
    keyIndex = key - 'A';
  } else if (key >= 'a' && key <= 'z') {
    keyIndex = key - 'a';
  }
  if (keyIndex == -1) {
    // If it's not a letter key, clear the screen
    background(0);
  } else { 
    // It's a letter key, fill a rectangle
    if (keyPresses[keyIndex] == 0) {

      if (keyIndex < nodeNet.get(0).size()) {
        nodeNet.get(0).get(keyIndex).value = 1;
        keyPresses[keyIndex] = 1;
      }
    }
  }
}


void keyReleased() {
  int keyIndex = -1;
  if (key >= 'A' && key <= 'Z') {
    keyIndex = key - 'A';
  } else if (key >= 'a' && key <= 'z') {
    keyIndex = key - 'a';
  }
  if (keyIndex == -1) {
    // If it's not a letter key, clear the screen
    background(0);
  } else { 
    // It's a letter key, fill a rectangle
    if (keyPresses[keyIndex] == 1) {
      nodeNet.get(0).get(keyIndex).value = 0;
      keyPresses[keyIndex] = 0;
    }
  }
}
//keypresses!!!

void mouseClicked() {
  if (mouseButton == LEFT) {
    //net.get(0).add(new Node());
    //nodeNet.add(nodeNet.size()-2,new ArrayList<Node>());
  } else if (mouseButton == RIGHT) {
    //net.get(0).remove( net.get(0).get(net.get(0).size()-1) );
    //nodeNet.remove(1);
  }
}