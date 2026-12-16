class Interaction {
  float forceDirection;
  float startNumber;
  float endNumber;
  float peak;
  float number;
  float sign;

  Interaction(float s) {
    
    if(s < 0) {
      forceDirection = -1;
    } else { 
      forceDirection = 1;
    }
    startNumber = pSize;
    endNumber = percieveDistance;
    //endNumber = random(startNumber, percieveDistance);
    peak = 0.1;
  }


  float getMag(float distance) {
    if (distance < 0) { //0
      distance = 0;
    } else if (distance <= startNumber) { // 100
      number = (pSize*3) * pow(distance, -1);
    } else if ( distance <= ((endNumber-startNumber)/2)+startNumber) { //((200-100)/2)+100 = 150
      number = forceDirection * (peak * (distance-startNumber));
    } else if (distance < endNumber) {
      number = forceDirection * (peak * ((-1*distance)+endNumber) );
    } else if (distance > percieveDistance) {
      number = 0;
    } else {
      number = 0;
    }

    return number*-1;
  }
  //float getMag(float d) {
  //  if (direction < 0) {
  //    sign = -1;
  //  } else {
  //    sign = 1;
  //  }
  //  if (d > percieveDistance) {
  //   d = percieveDistance;
  //  }
  //  if (d < 0) {
  //    d = 0;
  //  } else if (d <= startNumber) {
  //    number = pow(d, -1);
  //  } else if ( d <= ((endNumber-startNumber)/2)) {
  //    number = sign * (peak * (d-startNumber));
  //  } else if (d < endNumber) {
  //    number = sign * (peak * ((-1*d)+endNumber) );
  //  } else {
  //    number = 0;
  //  }

  //  return number*-1;
  //}
}
