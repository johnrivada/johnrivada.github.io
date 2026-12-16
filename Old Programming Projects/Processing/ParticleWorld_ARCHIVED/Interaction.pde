class Interaction {
  float direction;
  float startNumber;
  float endNumber;
  float peak;
  float number;
  float sign;
  
  Interaction(float s) {
    direction = s;
    startNumber = 3;
    //startNumber = random(0, percieveDistance/4);
    endNumber = percieveDistance;
    //endNumber = random(startNumber*3, percieveDistance);
    peak = 0.01;
    //peak = random(0, 1);
  }



  float getMag(float d) {
    if (direction < 0) {
      sign = -1;
    } else {
      sign = 1;
    }
    if (d > percieveDistance) {
     d = percieveDistance;
    }
    if (d < 0) {
      d = 0;
    } else if (d <= startNumber) {
      number = pow(d, -1);
    } else if ( d <= ((endNumber-startNumber)/2)) {
      number = sign * (peak * (d-startNumber));
    } else if (d < endNumber) {
      number = sign * (peak * ((-1*d)+endNumber) );
    } else {
      number = 0;
    }
    
    return number*-1;
  }
}