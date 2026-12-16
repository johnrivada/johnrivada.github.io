class Brain {
  NNet nnet;
  float score;
  
  Brain() {
    nnet = new NNet();
    score = 0;
  }
  
  Brain(NNet n) {
    nnet = n;
    score = 0;
  }
  
  
  void getInput(ArrayList<Float> input) {
    for(int i = 0; i < input.size(); i++) {
      nnet.inputValue(i, input.get(i));
    }
  }
  
  void compute() {
    nnet.compute();
  }
  
  void getOutput() {
    ArrayList<Float> tempLayer = nnet.outputValue();
  }
}