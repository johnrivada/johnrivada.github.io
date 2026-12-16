int windowLength = 500;
int windowWidth = 500;

int[] keyPresses = new int[26];
Gloob bjorg;
ArrayList<Gene> bjorgGenome = new ArrayList<Gene>();
ArrayList<Integer> populationFitness = new ArrayList<Integer>();

ArrayList<ArrayList<Gene>> populationGenome = new ArrayList<ArrayList<Gene>>();

int generation = 0;
int organism = 1;
Table genomeFile;


void setup() {
  size(500, 500);

  Table load = loadTable("load.csv", "header");
  TableRow row = load.getRow(0);
  int generations = row.getInt("generation");
  int organism = row.getInt("organism");

  if (generations == -1) {
    println("no population..populating");
    populateGeneration();
    println("done populating");
    generations = 0;
    organism = 1;
  }

  for (int i = 0; i < keyPresses.length; i++) {
    keyPresses[i] = 0;
  }

  setupSigmoid();

  loadFile(generation, organism);
  //bjorgGenome = randomGenome();
  bjorg = new Gloob(bjorgGenome);
}

void populateGeneration() {
  for (int i = 0; i < 10; i++) {
    bjorgGenome = randomGenome();
    bjorg = new Gloob(bjorgGenome);

    saveGenome();

    bjorgGenome = new ArrayList<Gene>();
    loadFile(generation, organism);
    bjorg = new Gloob(bjorgGenome);
    organism++;
  }
  generation = 0;
  organism = 1;
}

void draw() {
  background(0);

  int netLength = windowLength;
  int netWidth = windowLength;

  float axonLength = netLength/bjorg.getNumLayer();

  compute();
  bjorg.draw();

  for (int i = 1; i < bjorg.getNumLayer(); i++) {
    for (int j = 0; j< bjorg.getLayerSize(i); j++) {
      bjorg.getNode(i, j).respond();
    }
  }

  for (int i = 0; i < bjorg.getNumAxon(); i++) {
    bjorg.getAxon(i).draw();
  }

  for (int i = 0; i < bjorg.getNumLayer(); i++) {
    for (int j = 0; j < bjorg.getLayerSize(i); j++) {
      float nodeVertSpace = netLength / bjorg.getLayerSize(i);
      bjorg.getNode(i, j).draw((axonLength/2) + axonLength * i, (nodeVertSpace / 2) + nodeVertSpace * j);
    }
  }
}

void keyPressed() {

  int keyIndex = -1;

  if (key >= 'A' && key <= 'Z') {
    keyIndex = key - 'A';
  } else if (key >= 'a' && key <= 'z') {
    keyIndex = key - 'a';
  }

  if (keyIndex == -1) {
    //not a letter
  } else { 
    //its a letter
    if (keyPresses[keyIndex] == 0) {
      keyPresses[keyIndex] = 1;

      pressButton(keyIndex);
    }
  }
}


void keyReleased() {

  int keyIndex = -1;

  if (key >= 'A' && key <= 'Z') {
    keyIndex = key - 'A';
  } else if (key >= 'a' && key <= 'z') {
    keyIndex = key - 'a';
  }

  if (keyIndex == -1) {
    //not a letter
  } else { 
    //its a letter
    if (keyPresses[keyIndex] == 1) {
      keyPresses[keyIndex] = 0;
    }
  }
}


void mouseClicked() {
  if (mouseButton == LEFT) {
    bjorg.health = 0;
  } else if (mouseButton == RIGHT) {
  }
}

void compute() {
  if (bjorg.status == 0) {
    saveGenome();
    populationGenome.add(bjorg.genome);
    populationFitness.add(bjorg.age);
    organism++;
    if (organism > 10) {
      organism = 1;
      mate();
    }
    bjorgGenome = new ArrayList<Gene>();
    loadFile(generation, organism);
    bjorg = new Gloob(bjorgGenome);
  }
  
  bjorg.think();
  bjorg.compute();
  bjorg.output();

  if (bjorg.xPos > 490) {
    bjorg.xPos = 490;
  } else if (bjorg.xPos < 0) {
    bjorg.xPos = 0;
  }

  if (bjorg.yPos > 490) {
    bjorg.yPos = 490;
  } else if (bjorg.yPos < 0) {
    bjorg.yPos = 0;
  }
}

int menuCount = 0;
float i_layer1 = 0;
float i_node1 = 0;
float i_layer2 = 0;
float i_node2 = 0;
float i_weight = 1.0;
int i_type = 1;

void pressButton(float i) {
  float input = i;
  println("---");
  println("Pressed button: " + input);
  switch(menuCount) {
  case 0:
    println("layer 1 input");
    i_layer1 = input;
    menuCount++;
    break;
  case 1:
    println("node 1 input");
    i_node1 = input;
    menuCount++;
    break;
  case 2:
    println("layer 2 input");
    i_layer2 = input;
    menuCount++;
    break;
  case 3:
    println("node 2 input");
    i_node2 = input;
    menuCount++;
    break;
  case 4:
    println("weight input");
    i_weight = input;
    menuCount++;
    break;
  case 5:
    println("type input");
    if (input != 0) {
      i_type = -1;
    } else {
      i_type = 1;
    }
    menuCount++;
    println("new axon");
    bjorgGenome.add(new Gene(bjorg.genome.size(), (int)i_layer1, (int)i_node1, (int)i_layer2, (int)i_node2, i_weight, i_type, 0));
    bjorg.brain.newAxon(bjorg.brain.nodes.get((int)i_layer1).get((int)i_node1), bjorg.brain.nodes.get((int)i_layer2).get((int)i_node2), i_weight, i_type, 0);
    menuCount = 0;
    break;
  }
}

void loadFile(int g, int o) {
  genomeFile = loadTable("creature-" + g + "-" + o + ".csv", "header");
  println("loaded" + " creature-" + g + "-" + o + ".csv");

  for (TableRow row : genomeFile.rows()) {

    int id = row.getInt("id");
    int layer1 = row.getInt("layer1");
    int node1 = row.getInt("node1");
    int layer2 = row.getInt("layer2");
    int node2 = row.getInt("node2");
    float type = row.getFloat("type");
    if (type != 0) {
      type = -1;
    } else {
      type = 1;
    }
    float weight = row.getFloat("weight");
    float recursion = row.getFloat("recursion");

    bjorgGenome.add(new Gene(id, layer1, node1, layer2, node2, weight, type, recursion));
  }
}

void saveGenome() {
  genomeFile = new Table();

  genomeFile.addColumn("id");
  genomeFile.addColumn("layer1");
  genomeFile.addColumn("node1");
  genomeFile.addColumn("layer2");
  genomeFile.addColumn("node2");
  genomeFile.addColumn("weight");
  genomeFile.addColumn("type");
  genomeFile.addColumn("recursion");
  genomeFile.addColumn("age");

  for (int i = 0; i < bjorg.genome.size(); i++) {
    TableRow newRow = genomeFile.addRow();
    newRow.setInt("id", i);
    newRow.setInt("layer1", bjorg.genome.get(i).layer1);
    newRow.setInt("node1", bjorg.genome.get(i).node1);
    newRow.setInt("layer2", bjorg.genome.get(i).layer2);
    newRow.setInt("node2", bjorg.genome.get(i).node2);
    if (bjorg.genome.get(i).type == 1) {
      newRow.setFloat("type", 0);
    } else {
      newRow.setFloat("type", 1);
    }
    newRow.setFloat("weight", bjorg.genome.get(i).weight);
    newRow.setFloat("recursion", bjorg.genome.get(i).recursion);
    newRow.setInt("age", bjorg.age);
  }

  saveTable(genomeFile, "data/creature-" + generation + "-" + organism + ".csv");
}

ArrayList<Gene> randomGenome() {
  ArrayList<Gene> genome = new ArrayList<Gene>();
  int randomGenes = (int)random(1, 7);
  int counter = 0;
  for (int i = 0; i < randomGenes; i++) {
    int l1 = (int)random(0, 3);
    int l2 = (int)random(0, 3);
    int n1 = (int)random(0, 6);
    int n2 = (int)random(0, 6);
    float w = random(0, 3);
    int t = (int)random(0, 2);
    int r = (int)random(0, 2);

    //Gene(int n, int l1, int n1, int l2, int n2, float w, float t, float r) {
    Gene gene = new Gene(counter, l1, n1, l2, n2, w, (float)t, (float)r);
    counter++;
    genome.add(gene);
  }
  return genome;
}

void mate() {
  println("mating");
  ArrayList<ArrayList<Gene>> newGeneration = new ArrayList<ArrayList<Gene>>();
  for (int i = 0; i < 10; i++) {
    int randomGenome1 = (int)random(0, 10);
    int randomGenome2 = (int)random(0, 10);
    ArrayList<Gene> newGene = new ArrayList<Gene>();

    for (int a = 0; a < populationGenome.get(randomGenome1).size(); a++) {
      newGene.add(populationGenome.get(randomGenome1).get(a));
    }

    for (int a = 0; a < populationGenome.get(randomGenome2).size(); a++) {
      println("new gene to check");
      int isDuplicate = 0;
      for (int b = 0; b < populationGenome.get(randomGenome1).size(); b++) {
        println("new second gene");
        int layer1 = populationGenome.get(randomGenome1).get(b).layer1;
        int node1 = populationGenome.get(randomGenome1).get(b).node1;
        int layer2 = populationGenome.get(randomGenome1).get(b).layer2;
        int node2 = populationGenome.get(randomGenome1).get(b).node2;

        int layer1b = populationGenome.get(randomGenome2).get(a).layer1;
        int node1b = populationGenome.get(randomGenome2).get(a).node1;
        int layer2b = populationGenome.get(randomGenome2).get(a).layer2;
        int node2b = populationGenome.get(randomGenome2).get(a).node2;

        if (layer1 == layer1b) {
          if (node1 == node1b) {
            if (layer1 == layer2b) {
              if (node2 == node2b) {
                isDuplicate = 1;
                println(layer1 + " " + node1  + " " +  layer2  + " " + node2);
                println(layer1b + " " + node1b  + " " +  layer2b  + " " + node2b);
                break;
              }
            }
          }
        } else {
          isDuplicate = 0;
          println(layer1 + " " + node1  + " " +  layer2  + " " + node2);
          println(layer1b + " " + node1b  + " " +  layer2b  + " " + node2b);
        }
        if (isDuplicate == 1) {
          println("duplicate");
          println("//");
        } else {
          println("not duplicate");
          println("//");
          newGene.add(populationGenome.get(randomGenome2).get(a));
        }
      }
    }
    newGeneration.add(newGene);
  }

  generation++;
  for (int i = 0; i < 10; i++) {
    bjorgGenome = newGeneration.get(i);
    bjorg = new Gloob(bjorgGenome);

    saveGenome();

    bjorgGenome = new ArrayList<Gene>();
    loadFile(generation, organism);
    bjorg = new Gloob(bjorgGenome);
    organism++;
  }

  populationFitness = new ArrayList<Integer>();
  populationGenome = new ArrayList<ArrayList<Gene>>();
  organism = 1;
}    