class Axon {

  Node outputNode;
  Node inputNode;

  float weight = 1;
  float type = 1;
  float recursion = 0;

  Axon(Node o, Node i, float w, float t, float r) {
    outputNode = o;
    o.newOutput(this);
    inputNode = i;
    i.newInput(this);
    weight = w;
    type = t;
    recursion = r;
  }

  void draw() {
    fill(255, 0, 0);
    if (outputNode.value != 0) {
      if (type > 0) {
        if (recursion > 0) {
          stroke(0, 255, 255);
        } else {
          stroke(0, 255, 0);
        }
      } else {
        if (recursion > 0) {
          stroke(0, 255, 255);
        } else {
          stroke(255, 0, 0);
        }
      }
    } else {
      stroke(255, 255, 255);
    }
    line(outputNode.xPos, outputNode.yPos, inputNode.xPos, inputNode.yPos);
    stroke(255);
  }
}