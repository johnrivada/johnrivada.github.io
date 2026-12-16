class SmallSquare {
  int value = 0;
  int colour = 255;
  float xPos;
  float yPos;
  float size = 100/3;

  float[] valueChance = new float[9];
  int[] possibleNumbers = new int[9];

  int isSet = 0;

  int numPossibleNumbers = 0;
  int highestPercentIndex = 0;
  float highestPercent = 0;

  SmallSquare(float x, float y) {
    xPos = x;
    yPos = y;

    for (int i = 0; i < valueChance.length; i++) {
      valueChance[i] = 0;
      possibleNumbers[i] = 1;
    }
  }

  void draw() {
    fill(colour);
    rect(xPos, yPos, size, size);
    fill(0);
    if (value != 0) {
      text("" + value, xPos + (size/2), yPos +(size/2));
    }
    fill(colour);
  }


  void setValue(int v) {
    value = v; 
    colour = 150; 
    isSet = 1;
    for (int i = 0; i < possibleNumbers.length; i++) {
      possibleNumbers[i] = 0;
    }
  }

  void changeValue(int v) {
    if (value != 0) {
      possibleNumbers[value-1] = 1;
    }
    value = v;
  }

  void notClicked() {
    if (isSet == 0) {
      colour = 255;
    }
  }

  void isClicked() {
    if (isSet == 0) {
      currentClicked = this;
      if (colour == 255) {
        colour = 200;
      } else {
        colour = 255;
      }
    }
  }

  void displayInfo() {
    int totalPercent = 0;
    for (int i = 0; i < possibleNumbers.length; i++) {
      if (possibleNumbers[i] == 1) {
        totalPercent += valueChance[i];
      }
    }

    for (int i = 0; i < valueChance.length; i++) {
      if (possibleNumbers[i] == 1) {
        println( (i+1) + ": " + (int)( (valueChance[i])));
      }
    }
  }

  void updateInfo() {
    numPossibleNumbers = 0;
    highestPercentIndex = 0;
    highestPercent = 0;

    if (isSet == 0) {

      for (int i = 0; i < possibleNumbers.length; i++) {
        if (possibleNumbers[i] == 1) {
          numPossibleNumbers++;
        }
      }

      for (int i = 0; i < valueChance.length; i++) {
        if (possibleNumbers[i] == 1) {
          highestPercentIndex = i;
          break;
        }
      }

      for (int i = 0; i < valueChance.length; i++) {
        if (possibleNumbers[i] == 1) {
          if (valueChance[highestPercentIndex] >= valueChance[i]) {
            highestPercentIndex = i;
          }
        }
      }

      if (valueChance[highestPercentIndex] != 0) {
        highestPercent = ((1/valueChance[highestPercentIndex]) * 100);
      } else {
        highestPercent = 0 ;
      }
    }
  }

  ArrayList<Integer> getInfo() {
    ArrayList<Integer> info = new ArrayList<Integer>();
    if (isSet == 0) {
      info.add(numPossibleNumbers);
      info.add(highestPercentIndex);
      info.add((int)highestPercent);
      if (value != 0) {
        return null;
      } else {
        return info;
      }
    }
    return null;
  }
}