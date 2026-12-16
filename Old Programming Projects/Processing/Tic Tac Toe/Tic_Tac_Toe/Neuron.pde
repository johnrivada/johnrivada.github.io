class Neuron {
  float value;
  ArrayList<Neuron> inputs;
  Neuron() {
    inputs = new ArrayList<Neuron>();
    value = 1.0;
  }
  
  void addConnection(Neuron i) {
    boolean alreadyConnected = false;
    if(inputs.size() == 0) {
      inputs.add(i);
    }
    
    for (int a = 0; a < inputs.size(); a++) {
      if (inputs.get(a) == i) {
        alreadyConnected = true;
      }

      if (!alreadyConnected) {
        inputs.add(i);
      }
    }
  }
  
  void update() {
    value = 0;
    
    for(int a = 0; a < inputs.size(); a++) {
      value += inputs.get(a).value;
    }
  }
}
