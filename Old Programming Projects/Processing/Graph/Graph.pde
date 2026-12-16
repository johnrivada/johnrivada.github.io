float prevY;
 
void setup() {
  size(800, 700);
  //frameRate(1); To plot the graph at 1 point per second 
  frameRate(30);
  drawStuff();
}
void draw() {
  //CHANGE THIS VARIABLE TO THE VARIABLE YOU WANNA PLOT:
  float plotVar = random(height);
  stroke(255, 0, 0);
  line(frameCount-1, prevY, frameCount, plotVar);
  prevY = plotVar;
}
 
void drawStuff() {
  background(0);
  for (int i = 0; i <= width; i += 50) {
    fill(0, 255, 0);
    text(i/2, i-10, height-15);
    stroke(255);
    line(i, height, i, 0);
  }
  for (int j = 0; j < height; j += 140) {
    fill(0, 255, 0);
    text(6-j/(height/6), 0, j);
    stroke(255);
    line(0, j, width, j);
  }
}