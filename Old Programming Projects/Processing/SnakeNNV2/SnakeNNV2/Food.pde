class Food {
  int x;
  int y;
  
  Food() {
    x = int(random(0,numBlocks));
    y = int(random(0,numBlocks));
  }
  
  void draw() {
  }
  
  void moveFood() {
    x = int(random(0, numBlocks));
    y = int(random(0, numBlocks));
  }
}
