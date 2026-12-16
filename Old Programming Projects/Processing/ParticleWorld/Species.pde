class Species {
  ArrayList<Particle> particleList;
  ArrayList<Species> s_otherSpecies;
  ArrayList<Interaction> interactions;
  color currentColor;
  float size;
  String name;

  Species(String n, color c, float s) {
    particleList = new ArrayList<Particle>();
    s_otherSpecies = new ArrayList<Species>();
    interactions = new ArrayList<Interaction>();
    currentColor = c;
    size = s;
    name = n;
  }

  String toString() {
    return name;
  }

  void draw() {
    for (int a = 0; a < particleList.size(); a++) {
      particleList.get(a).draw();
    }
  }

  void move() {
    for (int a = 0; a < particleList.size(); a++) {
      particleList.get(a).move();
    }
  }

  void makeParticle() {
    particleList.add(new Particle(currentColor, size, this));
    for (int a = 0; a < s_otherSpecies.size(); a++) {
      particleList.get(particleList.size()-1).otherSpecies.add(s_otherSpecies.get(a));
      particleList.get(particleList.size()-1).interactions.add(interactions.get(a));
    }
  }

  void addSpecies(Species s) {
    //if (this != s) {
      s_otherSpecies.add(s);
      Interaction i = new Interaction(random(-1, 1));
      print(this + " is " );
      if(i.forceDirection < 0) {
        print("attracted to ");
      } else {
        print ("repelled to ");
      }
      println(s);
      interactions.add(i);
      for (int a = 0; a < particleList.size(); a++) {
        particleList.get(a).otherSpecies.add(s);
        particleList.get(a).interactions.add(i);
      }
    //} else {
      //s_otherSpecies.add(s);
      //Interaction i = new Interaction(random(1, 1));
      //println("here");
      //i.startNumber = 0;
      //i.endNumber = 0;
      //interactions.add(i);
      //for (int a = 0; a < particleList.size(); a++) {
      //  particleList.get(a).otherSpecies.add(s);
      //  particleList.get(a).interactions.add(i);
      //}
    //}
  }
}
