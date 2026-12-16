
ArrayList<worker> workers = new ArrayList<worker>();
Action wander = new Action();

int counter = 0;
void setup() {
  size(500, 500);
  
  
  for (int i = 0; i < 5; i++) {
    addWorker();
  }
}

void draw() {
  background(0);
  counter++;
  text(counter, 200, 200);
  if (counter > 10) {
    for (int i = 0; i < workers.size(); i++) {
      workers.get(i).compute();
    }
    counter = 0;
  }
  for (int i = 0; i < workers.size(); i++) {
    workers.get(i).move();
    workers.get(i).draw();
  }
}

void addWorker() {
  workers.add(new worker());
}