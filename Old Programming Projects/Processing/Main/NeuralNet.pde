class NeuralNet {
  ArrayList<ArrayList<Node>> nodes = new ArrayList<ArrayList<Node>>();
  ArrayList<Axon> axons = new ArrayList<Axon>();
  
  int numNodes = 0;

  void newLayer() {
    nodes.add( new ArrayList<Node>());
  }

  void newNode(int layer) {
    nodes.get(layer).add(new Node());
  }

  void newAxon(Node o, Node i, float w, float t, float r) {
    axons.add (new Axon(o, i, w, t, r));
  }
}