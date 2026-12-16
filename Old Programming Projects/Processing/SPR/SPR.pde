float angle = 15;
float clickX = 0;
boolean pressed= false;
boolean buttonPressed = false;
ArrayList<Analyte> analytes = new ArrayList<Analyte>();
ArrayList<Antibody> antibodies = new ArrayList<Antibody>();
int bound = 0;

void setup() {
  size(500, 500);

  for (int a = 0; a < 10; a++) {
    analytes.add(new Analyte());
  }

  for (int x = 10; x < 500; x=x+50) {
    antibodies.add(new Antibody(x));
  }
}

void mousePressed() {


  if ( (mouseX > 425 && mouseX < 475) && (mouseY > 425 && mouseY < 575) ) {
    if (!buttonPressed) {
      buttonPressed = true;
    } else {
      buttonPressed = false;
    }
  } 
  if (mouseY > 100) {
    pressed = true;
    clickX = mouseX;
  }

  if (mouseY < 100) {
    ArrayList<Analyte> nearby = new ArrayList<Analyte>();

    for (int a = 0; a < analytes.size(); a++) {
      if (mouseX > analytes.get(a).location.x-30 && mouseX <analytes.get(a).location.x+30 && mouseY > analytes.get(a).location.y-30 && mouseY <analytes.get(a).location.y+30) {
        nearby.add(analytes.get(a));
      }
    }
    if (nearby.size() == 0 ) {
    } else if (nearby.size() > 1) {
      ArrayList<PVector> distance = new ArrayList<PVector>();
      for (int b = 0; b < nearby.size(); b++) {
        distance.add(new PVector(mouseX-nearby.get(b).location.x, mouseY- nearby.get(b).location.y));
      }
      int highest = 0;
      for (int c = 1; c < distance.size(); c++) {
        if (distance.get(0).mag() > distance.get(c).mag()) {
          highest = c;
        }
      }
      nearby.get(highest).clickedOn = true;
    } else {
      nearby.get(0).clickedOn = true;
    }
  }
}

void mouseReleased() {
  pressed = false;
  clickX = mouseX;
  bound = 0;
  for (int a = 0; a < analytes.size(); a++) {
    if (analytes.get(a).clickedOn == true) {
      analytes.get(a).clickedOn = false;
      analytes.get(a).c = color(134, 94, 231);
    }
  }
  for (int a = 0; a < analytes.size(); a++) {
    for (int x = 10; x < 500; x=x+50) {
      float diff = analytes.get(a).location.x - x;
      if (diff < 0) {
        diff = diff * -1;
      }
      if (analytes.get(a).location.y > 70) {
        if (diff < 30) {
          analytes.get(a).location.x = x+5;
          analytes.get(a).location.y = 80;
          analytes.get(a).c = color(123,123,123);
          bound++;
        }
      }
    }
  }
}

void draw() {
  background(0);


  if (mousePressed == true) {
    if (pressed) {
      float diff = clickX - mouseX;
      angle = angle + (diff*1);

      if (angle < 15) {
        angle = 15;
      } else if (angle > 45) {
        angle = 45;
      }

      clickX = mouseX;
    }
  }



  //************************************ reflected light
  pushMatrix();
  translate(250, 110);
  rotate(radians(angle*-1));

  fill(255, 233, 0);
  stroke(255, 233, 0);
  triangle(0, 0, -30, 300, 30, 300);
  stroke(0);
  fill(255);

  popMatrix();
  //*************************************

  //************************************* bottom black
  fill(0);
  rect(0, 400, 500, 100);
  fill(255);
  //*************************************





  //************************************* rotated black
  pushMatrix();
  translate(400, 300);
  rotate(PI/3.0);

  fill(0); // rotated black
  rect(10, -150, 300, 600);
  fill(255);
  popMatrix();
  //*************************************

  //************************************* source light
  pushMatrix();
  translate(250, 110);
  rotate(radians(angle));

  fill(255, 233, 0);
  stroke(255, 233, 0);
  triangle(0, 0, -20, 300, 20, 300); //light
  stroke(0);
  fill(255);
  rect(-30, 300, 60, 20); //light box

  popMatrix();
  //*************************************

  //************************************* resonance
  pushMatrix();
  translate(250, 110);
  rotate(radians(-29-bound));

  fill(0);
  triangle(0, 0, -5, 300, 5, 300);
  fill(255);

  popMatrix();

  //*************************************


  //************************************ prism
  pushMatrix();
  noFill();
  stroke(175, 238, 238);
  strokeWeight(5);
  ellipse(250, 100, 250, 250);
  strokeWeight(0);
  popMatrix();
  fill(255);
  //************************************

  //************************************* matrix
  rect(0, 100, 500, 10); //matrix
  fill(0);
  rect(0, 0, 500, 100);
  fill(255);
  //*************************************

  //************************************* sensor
  pushMatrix();
  translate(400, 300);
  rotate(PI/3.0);
  rect(10, -30, 10, 150);
  popMatrix();
  //*************************************


  boolean mouseOver = false;
  if ( (mouseX > 425 && mouseX < 475) && (mouseY > 425 && mouseY < 575) ) {
    mouseOver = true;
  } else {
    mouseOver = false;
  }

  if (mouseOver) {
    fill(255, 200, 200);
  } else {
    if (buttonPressed) {
      fill(0, 255, 0);
    } else {
      fill(255, 0, 0);
    }
  }
  ellipse(450, 450, 50, 50);

  for (int a = 0; a < antibodies.size(); a++) {
    antibodies.get(a).draw();
  }

  if (buttonPressed) {
    for (int a = 0; a < analytes.size(); a++) {
      analytes.get(a).draw();
    }
  }
}

class Antibody {
  PVector location = new PVector();
  color c = color(233);
  Antibody(float x) {
    location.x = x;
  }
  void draw() {
    fill(c);
    rect(location.x, 80, 10, 20);
  }
}

class Analyte {
  PVector location = new PVector(random(0, 500), random(0, 50));
  PVector velocity = new PVector(0, 0);
  color c = color(134, 94, 231);
  color o = color(93, 212, 169);
  boolean clickedOn = false;
  void draw() {
    if (clickedOn) {
      location.x = mouseX;
      location.y = mouseY;
    }
    if (location.x < 10) {
      location.x = 10;
    } else if (location.x > 490) {
      location.x = 490;
    }
    if (location.y < 10) {
      location.y = 10;
    } else if (location.y > 90) {
      location.y = 90;
    }
    if (mouseX > location.x-30 && mouseX <location.x+30 && mouseY > location.y-30 && mouseY <location.y+30) {
      fill(o);
    } else {
      fill(c);
    }
    ellipse(location.x, location.y, 30, 30);
  }
}