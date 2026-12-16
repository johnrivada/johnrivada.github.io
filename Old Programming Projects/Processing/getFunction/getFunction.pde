void setup() {
  size(1000,1000);
}

void draw() {
  background(0);
  float x = function((float)mouseX/100);
  text((float)mouseX/100, 20, 20);
  text(x, 100, 100);
}
float function(float x) {
  float result = pow(x,-1.5);
  //print(x + ": ");
  //println(result);
  return result;
}