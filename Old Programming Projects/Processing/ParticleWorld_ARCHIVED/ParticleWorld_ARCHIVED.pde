  int windowWidth = 1500;
int windowLength = 1000;
ArrayList<Species> speciesList;
ArrayList<String> speciesName;
int percieveDistance = 100;
void setup() {
  size(1500, 1000);
  strokeWeight(0);
  speciesList = new ArrayList<Species>();
  speciesName = new ArrayList<String>();


  int minPop = 400;
  int maxPop = 400;
  
  int pSize = 10;
  makeSpecies("red", color(255, 0, 0), pSize);
  for (int a = 0; a < random(minPop, maxPop); a++) {
    makeParticle(getSpecies("red"));
    speciesList.get(speciesList.size()-1).particleList.get(a).location.x = random(0, windowWidth);
    speciesList.get(speciesList.size()-1).particleList.get(a).location.y = random(0, windowLength);
  }

  makeSpecies("green", color(0, 255, 0), pSize);
  for (int a = 0; a < random(minPop, maxPop); a++) {
    makeParticle(getSpecies("green"));
    //speciesList.get(speciesList.size()-1).particleList.get(a).location.x = random(0, windowWidth);
    //speciesList.get(speciesList.size()-1).particleList.get(a).location.y = random(0, windowLength);
    speciesList.get(speciesList.size()-1).particleList.get(a).location.x = random(0, windowWidth);
    speciesList.get(speciesList.size()-1).particleList.get(a).location.y = random(0, windowLength);
  }

  makeSpecies("blue", color(0, 0, 255), pSize);
  for (int a =0; a < random(minPop, maxPop); a++) {
    makeParticle(getSpecies("blue"));
    //speciesList.get(speciesList.size()-1).particleList.get(a).location.x = random(0, windowWidth);
    //speciesList.get(speciesList.size()-1).particleList.get(a).location.y = random(0, windowLength);
    speciesList.get(speciesList.size()-1).particleList.get(a).location.x = random(0, windowWidth);
    speciesList.get(speciesList.size()-1).particleList.get(a).location.y = random(0, windowLength);
  }

  //makeSpecies("yellow", color(255, 255, 0), pSize);
  //for (int a =0; a < random(minPop, maxPop); a++) {
  //  makeParticle(getSpecies("yellow"));
  //  //speciesList.get(speciesList.size()-1).particleList.get(a).location.x = random(0, windowWidth);
  //  //speciesList.get(speciesList.size()-1).particleList.get(a).location.y = random(0, windowLength);
  //  speciesList.get(speciesList.size()-1).particleList.get(a).location.x = random(0, windowWidth);
  //  speciesList.get(speciesList.size()-1).particleList.get(a).location.y = random(0, windowLength);
  //}

  //makeSpecies("purple", color(255, 0, 255), pSize);
  //for (int a =0; a < random(minPop, maxPop); a++) {
  //  makeParticle(getSpecies("purple"));
  //  //speciesList.get(speciesList.size()-1).particleList.get(a).location.x = random(0, windowWidth);
  //  //speciesList.get(speciesList.size()-1).particleList.get(a).location.y = random(0, windowLength);
  //  speciesList.get(speciesList.size()-1).particleList.get(a).location.x = random(0, windowWidth);
  //  speciesList.get(speciesList.size()-1).particleList.get(a).location.y = random(0, windowLength);
  //}

  //makeSpecies("cyan", color(0, 255, 255), pSize);
  //for (int a =0; a < random(minPop, maxPop); a++) {
  //  makeParticle(getSpecies("cyan"));
  //  //speciesList.get(speciesList.size()-1).particleList.get(a).location.x = random(0, windowWidth);
  //  //speciesList.get(speciesList.size()-1).particleList.get(a).location.y = random(0, windowLength);
  //  speciesList.get(speciesList.size()-1).particleList.get(a).location.x = random(0, windowWidth);
  //  speciesList.get(speciesList.size()-1).particleList.get(a).location.y = random(0, windowLength);
  //}  
  
  for(int a = 0; a < getSpecies("red").particleList.size(); a++) {
    getSpecies("red").particleList.get(a).interactions.get(speciesList.indexOf(getSpecies("red"))).direction = -1;
    getSpecies("red").particleList.get(a).interactions.get(speciesList.indexOf(getSpecies("green"))).direction = 1;
    getSpecies("red").particleList.get(a).interactions.get(speciesList.indexOf(getSpecies("blue"))).direction = -1;
  }
  
  for(int a = 0; a < getSpecies("green").particleList.size(); a++) {
    getSpecies("green").particleList.get(a).interactions.get(speciesList.indexOf(getSpecies("red"))).direction = 1;
    getSpecies("green").particleList.get(a).interactions.get(speciesList.indexOf(getSpecies("green"))).direction = -1;
    getSpecies("green").particleList.get(a).interactions.get(speciesList.indexOf(getSpecies("blue"))).direction = -1;
  }
  
  for(int a = 0; a < getSpecies("blue").particleList.size(); a++) {
    getSpecies("blue").particleList.get(a).interactions.get(speciesList.indexOf(getSpecies("red"))).direction = -1;
    getSpecies("blue").particleList.get(a).interactions.get(speciesList.indexOf(getSpecies("green"))).direction = -1;
    getSpecies("blue").particleList.get(a).interactions.get(speciesList.indexOf(getSpecies("blue"))).direction = 1;
  }
  
  //for(int a = 0; a < getSpecies("red").particleList.size(); a++) {
  //  getSpecies("red").particleList.get(a).interactions.get(speciesList.indexOf(getSpecies("red"))).direction = -1;
  //  getSpecies("red").particleList.get(a).interactions.get(speciesList.indexOf(getSpecies("green"))).direction = 1;
  //  getSpecies("red").particleList.get(a).interactions.get(speciesList.indexOf(getSpecies("blue"))).direction = -1;
  //}
  
  //for(int a = 0; a < getSpecies("green").particleList.size(); a++) {
  //  getSpecies("green").particleList.get(a).interactions.get(speciesList.indexOf(getSpecies("red"))).direction = 1;
  //  getSpecies("green").particleList.get(a).interactions.get(speciesList.indexOf(getSpecies("green"))).direction = -1;
  //  getSpecies("green").particleList.get(a).interactions.get(speciesList.indexOf(getSpecies("blue"))).direction = -1;
  //}
  
  //for(int a = 0; a < getSpecies("blue").particleList.size(); a++) {
  //  getSpecies("blue").particleList.get(a).interactions.get(speciesList.indexOf(getSpecies("red"))).direction = -1;
  //  getSpecies("blue").particleList.get(a).interactions.get(speciesList.indexOf(getSpecies("green"))).direction = -1;
  //  getSpecies("blue").particleList.get(a).interactions.get(speciesList.indexOf(getSpecies("blue"))).direction = 1;
  //}
}

void draw() {
  //getSpecies("red").particleList.get(0).location.x = mouseX;
  //getSpecies("red").particleList.get(0).location.y = mouseY;
  background(255);
  for (int a = 0; a < speciesList.size(); a++) {
    for (int b = 0; b < speciesList.get(a).particleList.size(); b++) {
      Particle current = speciesList.get(a).particleList.get(b);
      for (int c = 0; c < speciesList.size(); c++) {
        for (int d = 0; d < speciesList.get(c).particleList.size(); d++) {
          Particle target = speciesList.get(c).particleList.get(d);
          float diffX = current.location.x - target.location.x;
          float diffY = current.location.y - target.location.y;
          if ((diffX > (-1*percieveDistance)) && (diffX < percieveDistance)) {
            if ((diffY > (-1*percieveDistance)) && (diffY <percieveDistance)) {
              if (current != target) {
                current.nearby(target);
              }
            }
          }
        }
      }
    }
  }

  for (int a = 0; a < speciesList.size(); a++) {
    speciesList.get(a).move();
  }
  for (int a = 0; a < speciesList.size(); a++) {
    speciesList.get(a).draw();
  }
}


void arrow(float x1, float y1, float x2, float y2) {
  line(x1, y1, x2, y2);
  pushMatrix();
  translate(x2, y2);
  float a = atan2(x1-x2, y2-y1);
  rotate(a);
  stroke(color(255, 64, 0));
  //line(0, 0, -10, -10);
  //line(0, 0, 10, -10);
  stroke(0);
  popMatrix();
} 

Species getSpecies(String s) {
  return speciesList.get(speciesName.indexOf(s));
}

String getName(Species s) {
  return speciesName.get(speciesList.indexOf(s));
}

int getIndex(String s) {
  return speciesList.indexOf(speciesName.indexOf(s));
}

void makeSpecies(String n, color c, float s) {
  speciesName.add(n);
  Species newSpecies = new Species(n, c, s);
  for (int a = 0; a < speciesList.size(); a++) {
    speciesList.get(a).addSpecies(newSpecies);
  }
  speciesList.add(newSpecies);
  for (int a = 0; a < speciesList.size(); a++) {
    speciesList.get(speciesList.size()-1).addSpecies(speciesList.get(a));
  }
}

void makeParticle(Species s) {
  s.makeParticle();
}