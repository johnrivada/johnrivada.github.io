int mouse;
float magnitude;
void setup() {
  size( 1000, 1000);
}

void draw() {
  background(255);

  if (mouseX < 600) {
    mouse = mouseX;
  } else {
    mouse = 600;
    
  }
  fill(color(20, 23, 132));
  circle(650, 500, 300);
  fill(color(140, 123, 3));
  circle(mouse, 500, 300);
  
  
  fill(color(0, 23, 132));
  circle (650, 500, 100);
  fill(color(123, 123, 3));
  circle(mouse, 500, 100);
  
  int distance = 0;
  distance = 550 - mouse;
  circle(650, 500 - graph(distance), 10);
}


float graph(float input) {
  float result = 0;
  float midpoint = 100;
  float endpoint = midpoint * 2;
  if (input > endpoint) {
    result = 0;
  } else if (input < 0) {
    result =  pow(input, 2);
    if (result > 400) {
      result = 400;
    }
  } else {
    if (input > midpoint) {
      result = (100 - ((input-midpoint) / midpoint) * 100);
    } else {
      result = 100-(midpoint-input);
    }
  }
  println(result);
  return result;
}
