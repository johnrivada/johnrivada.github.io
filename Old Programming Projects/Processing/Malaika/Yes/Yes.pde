void setup() {
  bake(12);
}

void bake(int maxSpace) {
  int cookies = 15;
  for(int counter = 0; counter < cookies; counter++) {
    if(counter < maxSpace) {
      println("There is still space on the tray! Placing cookie");
    } else {
      println("No more space! NOT placing cookie");
    }
  }
}