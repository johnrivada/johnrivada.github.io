class Brain {
  ArrayList<Node> inputLayer;
  ArrayList<Node> hiddenLayer;
  ArrayList<Node> outputLayer;
  Brain() {
    inputLayer = new ArrayList<Node>();
    hiddenLayer = new ArrayList<Node>();
    outputLayer = new ArrayList<Node>();
    
    inputLayer.add(new Node());
    
    for(int i = 0; i < 5; i++) {
      hiddenLayer.add(new Node());
      outputLayer.add(new Node());
    }
  }
  
  void draw() {
    int draw_xOffset = 500;
    int drawHeight = 400 - 40;
    int drawWidth = 500 - 40;
    
    int drawSpace = drawHeight / (inputLayer.size()+1);
    for(int i = 1; i <= inputLayer.size(); i++) {
      pushMatrix();
      ellipse((900/4) *1 , draw_xOffset+(drawSpace*i)+20, 10, 10);
      println(drawSpace);
      popMatrix();
    }
    drawSpace = drawHeight / (hiddenLayer.size()+1);
    for(int i = 1; i <= hiddenLayer.size(); i++) {
      pushMatrix();
      ellipse((900/4) *2 , draw_xOffset+(drawSpace*i)+20, 10, 10);
      println(drawSpace);
      popMatrix();
    }
    drawSpace = drawHeight / (outputLayer.size()+1);
    for(int i = 1; i <= outputLayer.size(); i++) {
      pushMatrix();
      ellipse((900/4) *3 , draw_xOffset+(drawSpace*i)+20, 10, 10);
      println(drawSpace);
      popMatrix();
    }
  }
}