class NNet {
  int ilnNum = 2; //Number of Input Layer Nodes
  int hlNum = 1; //Number of Hidden Layers
  int hlnNum = 3; //Number of Hidden Layer Nodes
  int olnNum = 2; //Number of Output Layer Nodes

  int nodeSize = 40;

  ArrayList<ArrayList<Float>> matrixValues;
  ArrayList<ArrayList<ArrayList<Float>>> matrixWeights;
  ArrayList<ArrayList<Float>> matrixBias;

  NNet() {

    matrixValues = new ArrayList<ArrayList<Float>>();
    matrixWeights = new ArrayList<ArrayList<ArrayList<Float>>>();
    matrixBias = new ArrayList<ArrayList<Float>>();

    matrixValues.add(createLayer(ilnNum, 0.0, 0.0));
    matrixValues.add(createLayer(hlnNum, 0.0, 0.0));
    matrixValues.add(createLayer(olnNum, 0.0, 0.0));

    for (int wlIndex = 0; wlIndex < hlNum+1; wlIndex++) {
      ArrayList<ArrayList<Float>> tempWeightLayer = new ArrayList<ArrayList<Float>>();
      for (int wlnIndex = 0; wlnIndex < matrixValues.get(wlIndex+1).size(); wlnIndex++) {
        tempWeightLayer.add(createLayer(matrixValues.get(wlIndex).size(), -5, 5));
      }
      matrixWeights.add(tempWeightLayer);
    }

    for (int blIndex = 0; blIndex < hlNum+1; blIndex++) {
      matrixBias.add(createLayer(matrixValues.get(blIndex+1).size(), -5, 5));
    }
  }

  void draw() {
    drawLines();
    drawNodes();
  }

  void drawNodes() {
    String str = "";

    stroke(0);
    textAlign(CENTER, CENTER);
    for (int layerIndex = 0; layerIndex < matrixValues.size(); layerIndex++) {
      for (int lnIndex = 0; lnIndex < matrixValues.get(layerIndex).size(); lnIndex++) {
        if (matrixValues.get(layerIndex).get(lnIndex) > 0.9) {
          fill(color(0, 255, 0));
        } else {
          fill(255);
        }
        ellipse( (brainWindowSize / (matrixValues.size()+1)) * (layerIndex+1), (brainWindowSize / (matrixValues.get(layerIndex).size()+1)) * (lnIndex+1), nodeSize, nodeSize);
        fill(0);
        str = nf(matrixValues.get(layerIndex).get(lnIndex), 2, 2);
        text(str, (brainWindowSize / (matrixValues.size()+1)) * (layerIndex+1), (brainWindowSize / (matrixValues.get(layerIndex).size()+1)) * (lnIndex+1));
      }
    }
  }

  void drawLines() {
    for (int layerIndex = 0; layerIndex < matrixWeights.size(); layerIndex++) {
      for (int lnIndex = 0; lnIndex < matrixWeights.get(layerIndex).size(); lnIndex++) {
        for (int plnIndex = 0; plnIndex < matrixWeights.get(layerIndex).get(lnIndex).size(); plnIndex++) {
          if (matrixWeights.get(layerIndex).get(lnIndex).get(plnIndex) > 0) {
            stroke(color(255, 0, 0));
          } else {
            stroke(color(0, 0, 255));
          }
          line( (brainWindowSize / (matrixValues.size()+1)) * (layerIndex+1), (brainWindowSize / (matrixValues.get(layerIndex).size()+1)) * (plnIndex+1), (brainWindowSize / (matrixValues.size()+1)) * (layerIndex+1+1), (brainWindowSize / (matrixValues.get(layerIndex+1).size()+1)) * (lnIndex+1));
          stroke(0);
        }
      }
    }
  }

  ArrayList<Float> createLayer(int layerSize, float lower, float upper) {
    ArrayList<Float> tempLayer = new ArrayList<Float>();
    for (int i = 0; i < layerSize; i++) {
      tempLayer.add(random(lower, upper));
    }
    return tempLayer;
  }
  
  void inputValue(int node, float value) {
    matrixValues.get(0).set(node, value);
  }
  
  ArrayList<Float> outputValue() {
    ArrayList<Float> tempLayer = new ArrayList<Float>();
    for(int i = 0; i < matrixValues.get(matrixValues.size()-1).size(); i++) {
      tempLayer.add(matrixValues.get(matrixValues.size()).get(i));
    }
    return tempLayer;
  }
  
  void compute() {
    for (int layerIndex = 1; layerIndex < matrixValues.size(); layerIndex++) {
      for (int lnIndex = 0; lnIndex < matrixValues.get(layerIndex).size(); lnIndex++) {
        float sum = 0;
        for (int plnIndex = 0; plnIndex < matrixValues.get(layerIndex-1).size(); plnIndex++) {
          sum += (matrixValues.get(layerIndex-1).get(plnIndex) * (1+matrixWeights.get(layerIndex-1).get(lnIndex).get(plnIndex)) + matrixBias.get(layerIndex-1).get(lnIndex));
        }
        matrixValues.get(layerIndex).set(lnIndex, sigmoid(sum));
      }
    }
  }
}