Thing  thing;
ArrayList<Food> foodList = new ArrayList<Food>();
void setup() {
  size(1000, 1000);
  textAlign(CENTER);

  thing = new Thing();
}

void draw() {
  clear();
  background(255);
  thing.think();
  thing.draw();

  for ( Food food : foodList) {
    food.draw();
  }
}

class Thing {
  PVector position = new PVector(150, 100);
  PVector velocity = new PVector(0, 0);
  PVector acceleration = new PVector(0, 0);

  float size = 50;
  float radius = size/2;

  String text = "text here";

  int ambient = 0;
  int hunger =0;

  Food nearestFood;
  double nearestFoodDistance;

  Thing() {
  }

  void think() {
    ambient++;

    if (ambient == 100) {
      ambient = 0;
      hunger++;
    }

    text = "hunger: " + hunger;
    if (hunger > 4) {
      text += " I AM HUNGRY!";
    }

    look();
  }

  void draw() {
    velocity.add(acceleration);
    position.add(velocity);
    if (position.x > 1000 || position.x < 0) {
      velocity.x *= -1;
    }
    if (position.y > 1000 || position.y < 0) {
      velocity.y *= -1;
    }
    fill(255);
    ellipse(position.x, position.y, size, size);
    fill(0);
    text(text, position.x, position.y - radius);
    line(position.x, position.y, position.x+velocity.x, position.y + velocity.y);
  }

  void look() {
    if (foodList.size() > 0) {
      for (Food food : foodList) {
        double distance = Math.sqrt(
          ((position.x - food.position.x) * (position.x - food.position.x))
          + ((position.y - food.position.y) * (position.y - food.position.y))
          );
        if (nearestFood == null) {
          nearestFood = food;
          nearestFoodDistance = distance;
        } else if (distance < nearestFoodDistance) {
          nearestFood = food;
          nearestFoodDistance = distance;
          text += nearestFoodDistance;
        }
        if(hunger > 4) {
            PVector dVect = new PVector((position.x - food.position.x) * 0.05,(position.y - food.position.y) * 0.05);
            velocity = dVect;
          }
      }
    }
  }
}

class Food {
  PVector position;
  Food(float x, float y) {
    position = new PVector(x, y);
  }

  void draw() {
    fill(150);
    ellipse(position.x, position.y, 10, 10);
  }
}

void mouseClicked() {
  foodList.add(new Food((float)Math.random()*1000, (float)Math.random() * 1000));
}