float size = 25;
float percieveDistance = size*5;
float startNumber = 25;

float forceDirection = 1;
float endNumber = 200;
float number = 0;
float peak = 1;


void setup() {
  size(500, 500);
  size = random(25, 150);
  percieveDistance = size*5;
  float ran = random(0, 10);
  if (ran < 5) {
    forceDirection = 1;
  } else {
    forceDirection = -1;
  }
  startNumber = random(0, size);
  endNumber = random(startNumber, percieveDistance);
  peak = random(0, 10);
}

void mouseReleased() {
  size = random(25, 150);
  percieveDistance = size*3;
  float ran = random(0, 10);
  if (ran < 5) {
    forceDirection = 1;
  } else {
    forceDirection = -1;
  }
  startNumber = random(0, size);
  endNumber = random(startNumber, percieveDistance);
  peak = random(0, 10);
}

void draw() {
  background(0);
  stroke(255);
  rect(0, 250, 500, 2);
  text(mouseX + ": " + getNumber(mouseX), 200, 100);
  text("size" + ": " + size, 200, 112);
  text("percieveDistance" + ": " + percieveDistance, 200, 124);
  text("startNumber" + ": " + startNumber, 200, 136);
  text("forceDirection" + ": " + forceDirection, 200, 148);
  text("endNumber" + ": " + endNumber, 200, 160);
  text("peak" + ": " + peak, 200, 172);
  for (int a = 0; a < 500; a ++) {
    stroke(color(255, 0, 0));
    rect( a, (250-getNumber(a)), 1, 1);
  }
  rect(startNumber, 0, 2, 500);
}

float getNumber(float distance) {

  if (distance < 0) { //0
    distance = 0;
  } else if (distance <= startNumber) { // 100
    number = (size*3) * pow(distance, -1);
  } else if ( distance <= ((endNumber-startNumber)/2)+startNumber) { //((200-100)/2)+100 = 150
    number = forceDirection * (peak * (distance-startNumber));
  } else if (distance < endNumber) {
    number = forceDirection * (peak * ((-1*distance)+endNumber) );
  } else if (distance > percieveDistance) {
    number = 0;
  } else {
    number = 0;
  }

  return number;
}
