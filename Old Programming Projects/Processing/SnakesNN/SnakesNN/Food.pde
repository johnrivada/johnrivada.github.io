class Food {
  int x;
  int y;
  Food() {
    moveFood();
  }

  void moveFood() {
    x = int(random(0, numBlocks));
    y = int(random(0, numBlocks));
  }
}
