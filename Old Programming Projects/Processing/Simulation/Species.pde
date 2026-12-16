class Species {
  String name;
  color c;
  String temp;
  Force tempForce;


  ArrayList<Force> forceList;
  ArrayList<String> speciesList;

  Species(String init_name, color init_c) {
    name = init_name;
    c = init_c;

    forceList = new ArrayList<Force>();
    speciesList = new ArrayList<String>();
  }

  void addForce(String other, Force init_force) {
    forceList.add(init_force);
    speciesList.add(other);
  }

  Force getForce(Particle other) {
    int index = 0;
    for (int a = 0; a < speciesList.size(); a++) {
      if (speciesList.get(a) == other.species.name) {
        index = a;
      }
    }
    return forceList.get(index);
  }
}
