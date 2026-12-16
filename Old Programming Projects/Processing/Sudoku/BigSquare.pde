class BigSquare {
  int colour = 255;
  float xPos;
  float yPos;
  ArrayList<ArrayList<SmallSquare>> sSquare = new ArrayList<ArrayList<SmallSquare>>();
  float size = 100 / 3;
  
  BigSquare(float x, float y) {
    xPos = x;
    yPos = y;

    for (int a = 0; a < 3; a++) {
      sSquare.add(new ArrayList<SmallSquare>());
      for (int b = 0; b < 3; b++) {
        sSquare.get(a).add(new SmallSquare( (xPos)+(a*size), (yPos)+(b*size) ) );
      }
    }
  }

  void draw() {
    fill(colour);
    rect(xPos, yPos, 100, 100);
    for (int a = 0; a < sSquare.size(); a++) {
      for (int b = 0; b < sSquare.get(a).size(); b++) {
        sSquare.get(a).get(b).draw();
      }
    }
  }

  void isClicked(float x, float y) {
    int rowClicked = 0;
    int colClicked = 0;

    if (x <= size) {
      rowClicked = 0;
    } else if (x<= (size*2)) {
      rowClicked = 1;
    } else {
      rowClicked = 2;
    }

    if (y <= size) {
      colClicked = 0;
    } else if (y <= (size*2)) {
      colClicked = 1;
    } else {
      colClicked = 2;
    }

    sSquare.get(rowClicked).get(colClicked).isClicked();
  }

}