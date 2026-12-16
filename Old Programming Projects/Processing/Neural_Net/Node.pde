class Node {
  float xPos;
  float yPos;

  int layer;

  ArrayList<Axon> outputAxon = new ArrayList<Axon>();
  ArrayList<Axon> inputAxon = new ArrayList<Axon>();

  int status;
  int colour;

  int value = 0;

  void Node() {
  }

  void newOutput(Axon o) {
    outputAxon.add(o);
  }

  void newInput(Axon i) {
    inputAxon.add(i);
  }
  
  void respond() {
    int sumValue = 0;
    for (int i = 0; i < inputAxon.size(); i++) {
      sumValue+= inputAxon.get(i).outputNode.value * inputAxon.get(i).weight * inputAxon.get(i).type;
    }
    value = sumValue;
  }

  void draw(float x, float y) {
    xPos = x;
    yPos =y;


    fill(255);
    ellipse(x, y, 30, 30);

    fill(255, 0, 0);

    text(value, x-3, y+3);
    fill(255);
  }
}