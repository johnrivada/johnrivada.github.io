class Attempt {
  ArrayList<String> currentWord = new ArrayList<String>();
  String word = "";

  int startingX = 0;
  int startingY = 0;

  int squareWidth = 60;

  int[] colorList = {-1, -1, -1, -1, -1};

  Attempt(int ix, int iy) {
    startingX = ix;
    startingY = iy;
  }

  void draw() {
    stroke(220);
    for (int a = 0; a < 5; a++) {
      if (colorList[a] == 0) {
        fill(200);
      } else if (colorList[a] == 5) {
        fill(212, 228, 0);
      } else if (colorList[a] == 10) {
        fill(0, 228, 0);
      } else if (colorList[a] == -1) {
        fill(255);
      }
      square((squareWidth*a)+(10*a)+startingX, startingY, squareWidth);
    }

    fill(0);
    for (int a = 0; a < word.length(); a++) {
      if (colorList[a] == 0) {
        fill(255);
      } else if (colorList[a] == 5) {
        fill(255);
      } else if (colorList[a] == 10) {
        fill(255);
      }
      text(word.charAt(a), (startingX+33)+(70*a), startingY+37);
    }
  }

  void addLetter(String l) {
    if (word.length() < 5) {
      word += l;
    }
  }

  void resetWord() {
    word = "";
    for (int a = 0; a < colorList.length; a++) {
      colorList[a] = -1;
    }
  }

  void removeLetter() {
    if (word.length() > 0) {
      //bug
      word = word.replaceFirst(word.charAt(word.length()-1)+"", "");
    }
  }

  void submit(int[] c) {
    for (int a = 0; a < c.length; a++) {
      colorList[a] = c[a];
    }
  }
}
