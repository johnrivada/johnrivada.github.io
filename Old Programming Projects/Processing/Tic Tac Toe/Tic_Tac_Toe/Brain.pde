 class Brain {

  ArrayList<Neuron> inputLayer;
  ArrayList<Neuron> outputLayer;
  ArrayList<Square> squareList = new ArrayList<Square>();



  Brain() {

    
    inputLayer = new ArrayList<Neuron>();
    outputLayer = new ArrayList<Neuron>();
    
    for (int a = 0; a < 9; a++) {
      inputLayer.add(new Neuron());
      outputLayer.add(new Neuron());
      addConnection(inputLayer.get(a), outputLayer.get(a));
    }

    int counter = 1;
    for (int a = 0; a < 3; a++) { //y value
      for (int b = 0; b < 3; b++) { //x value
        squareList.add(new Square((b*75)+225, (a*75), counter));
        counter++;
      }
    }
  }

  void draw() {
    for (int a = 0; a < squareList.size(); a++) {
      squareList.get(a).draw();
    }
  }

  void input(ArrayList<String> i) {
       
    for (int a = 0; a < i.size(); a++) {
      if(i.get(a) == "X") {
        inputLayer.get(a).value = 0.0;
      } else if(i.get(a) == "O") {
        inputLayer.get(a).value = 0.1;
      } else {
        inputLayer.get(a).value = 1.0;
      }
    }
    
    for(int a = 0; a < outputLayer.size(); a++) {
      outputLayer.get(a).update();
    }

    for (int a = 0; a < outputLayer.size(); a++) {  
      squareList.get(a).text = ""+outputLayer.get(a).value;
    }
   
  }
  
  void addConnection(Neuron i, Neuron o) {
    o.addConnection(i);
  }
}
