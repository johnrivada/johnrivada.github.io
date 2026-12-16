void setup() {

  int goal = -34;
  int starting = 0;
  int current = starting;
  int counter = 0;
  boolean isGood = false;
  int moves = 4;


  while (!isGood) {
    counter++;
    current = starting;

    System.out.println("----");
    for (int a = 0; a < moves; a++) {

      int random = (int)random(3);
      switch(random) {
      case 0:
        current = current - 5;
        System.out.println("-5");
        break;
      case 1:
        current = current + 7;
        System.out.println("+7");
        break;
      case 2:
        current = current -9;
        System.out.println("-9");
        break;
      //case 3:
      //  current = current * -1;
      //  System.out.println(4);
      //  break;
      default:
        System.out.println(random + "!");
        System.out.println("error");
      }
    }



    if (current == goal) {
      System.out.println("Ending number: " + current);
      System.out.println("WE DID IT!");
      isGood = true;
    }

    //if (counter > 10000) {
    //  isGood = true;
    //  System.out.println("Ending number: " + current);
    //  System.out.println("ending early");
    //}
  }
}