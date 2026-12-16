
ArrayList<Square> list = new ArrayList<Square>();


void setup() {
  size(450, 450);
  for (int x = 0; x < 4; x++) {
    for (int y = 0; y < 4; y++) {
      list.add(new Square( ( (x*100) + (x*10)+10), (y*100) + (y*10)+10) );
    }
  }

  int ran = (int)random(0, 12);
  list.get(ran).value = 2;
  ran = (int)random(0, 12);
  list.get(ran).value = 2;

  list.get(11).value = 2;
}


void draw() {
  background(200);
  stroke(255);
  fill(255);

  for (int a = 0; a < list.size(); a++) {
    list.get(a).draw();
  }
}  

void keyReleased() {
  if (keyCode == UP) {
    keypress(1);
  } else if (keyCode == DOWN) {
    keypress(2);
  } else if (keyCode == LEFT) {
    keypress(3);
  } else if (keyCode == RIGHT) {
    keypress(4);
  }
}
//[ 0  4  8   12  ]
//[ 1  5  9   13  ]
//[ 2  6  10  14  ]
//[ 3  7  11  15  ]

void keypress(int dir) {
  switch(dir) {
  case 1: //up
    // [0,4,8,12]
    combine(1, 0, -1);
    combine(5, 4, -1);
    combine(9, 8, -1);
    combine(13, 12, -1);
    //list.get(5).value = -1;
    //list.get(9).value = -1;
    //list.get(13).value = -1;

    combine(2, 0, -1);
    combine(6, 4, -1);
    combine(10, 8, -1);
    combine(14, 12, -1);
    //list.get(2).value = -1;
    //list.get(6).value = -1;
    //list.get(10).value = -1;
    //list.get(14).value = -1;

    combine(3, 0, -1);
    combine(7, 4, -1);
    combine(8, 8, -1);
    combine(15, 12, -1);
    //list.get(3).value = -1;
    //list.get(7).value = -1;
    //list.get(15).value = -1;
    break;
  case 2: //down
    // [3,7,11,15]
    //list.get(2).value = -1;
    //list.get(6).value = -1;
    //list.get(10).value = -1;
    //list.get(14).value = -1;

    //list.get(1).value = -1;
    //list.get(5).value = -1;
    //list.get(9).value = -1;
    //list.get(13).value = -1;

    //list.get(0).value = -1;
    //list.get(4).value = -1;
    //list.get(8).value = -1;
    //list.get(12).value = -1;
    break;
  case 3: //left
    //[0,1,2,3]
    //list.get(4).value = -1;
    //list.get(5).value = -1;
    //list.get(6).value = -1;
    //list.get(7).value = -1;

    //list.get(8).value = -1;
    //list.get(9).value = -1;
    //list.get(10).value = -1;
    //list.get(11).value = -1;

    //list.get(12).value = -1;
    //list.get(13).value = -1;
    //list.get(14).value = -1;
    //list.get(15).value = -1;
    break;
  case 4: //right
    //[12,13,14,15]
    //list.get(8).value = -1;
    //list.get(9).value = -1;
    //list.get(10).value = -1;
    //list.get(11).value = -1;

    //list.get(4).value = -1;  
    //list.get(5).value = -1;
    //list.get(6).value = -1;
    //list.get(7).value = -1;

    //list.get(0).value = -1;
    //list.get(1).value = -1;
    //list.get(2).value = -1;
    //list.get(3).value = -1;
    break;
  default:
    println(-1);
  }
}

void combine(int start, int end, int direction) {
  if (list.get(start+direction).value != 0 || (start+direction) == end) {
    list.get(end).value += list.get(start).value;
    list.get(start).value = 0;
  } else {
    if (direction > 1) {
      combine(start, end, direction+1);
    } else {
      combine(start, end, direction-1);
    }
  }
}