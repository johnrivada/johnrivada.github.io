Bunny fluffle[] = new Bunny[100];
Bunny chad = new Bunny();
void setup() {
  for(int i = 0; i < fluffle.length; i++) {
    fluffle[i] = new Bunny();
  }
}


void draw() {
  age();
  mate();
  die();
}

class Bunny {
  String status;
  int age;
  int gender; //1 for male 2 for female
  int maturationAge;
  boolean isPregnant;
  int pregnantTime;
  
  Bunny() {
    status = "Alive";
    age = (int)random(1,10);
    gender = (int)random(0,2);
    maturationAge = 4;
    isPregnant = false;
    pregnantTime = 0;
    
  }
}

void age() {
  for(int i = 0; i < fluffle.length; i++) {
    fluffle[i].age++;
    println(fluffle[i].age);
    if(fluffle[i].isPregnant) {
      fluffle[i].pregnantTime++;
    }
  }
}

void die() {
  for(int i = 0; i < fluffle.length; i++) {
    if(fluffle[i].age > 11) {
      fluffle[i].status = "Dead";
      println("DEATH");
    }
  }
}

void mate() {
  for(int i = 0; i > fluffle.length; i++) {
    if(fluffle[i].status == "Alive") {
      if(fluffle[i].gender == 2) {
        if(fluffle[i].age > fluffle[i].maturationAge) {
          int randomGuy = (int)random(0,100);
          if(fluffle[randomGuy].gender == 1) {
            if(fluffle[randomGuy].status == "Alive") {
              fluffle[i].isPregnant = true;
              println("HON HON HON");
            }
          }
        }
      }
    }
  }
}
            
          
        