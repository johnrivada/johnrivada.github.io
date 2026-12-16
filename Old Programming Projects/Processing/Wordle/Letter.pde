class Letter {
  int x = 0;
  int y = 0;
  String letter = "";

  int letterWidth;
  int letterLength;

  int status = 0;

  Letter(int ix, int iy, String iLetter, int iwidth, int ilength) {
    x = ix;
    y = iy;
    letterWidth = iwidth;
    letterLength = ilength;

    letter = iLetter;
  }

  void draw() {
    noStroke();
    if(status == 0) {
      fill(200);
    } else if(status == 1) {
      fill(150);
    } else if(status == 2) {
      fill(212, 228, 0);
    } else if(status == 3) {
      fill(0, 228, 0);
    }
    for (int a = 0; a < 10; a++) {
      rect(x, y, letterLength, letterWidth, 8);
    }
    for (int a = 0; a < first.length(); a++) {
      textAlign(CENTER);
      fill(0);
      textSize(20);
      text(letter, x+(letterLength/2), y+33);
    }
  }
}
