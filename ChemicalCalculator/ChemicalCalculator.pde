int masses[] = { 50, 10, 5, 2, 1 };
int massLength = masses.length;
ArrayList<Entry> entries = new ArrayList<Entry>();
float unknown = 308; //250
boolean debug = false;

void dprintln(String s) {
  if (debug) {
    println(s);
  }
}

void setup() {
  int i = 0;    
  int quotient = 1;
  int remainder = (int)unknown;
  int possibleOutcome[] = new int[massLength];

  println("Uknown Mass: " + unknown);
  while (i < masses.length) {
    int remainderUnknown = remainder;
    dprintln("RemainderUnkown: " + remainderUnknown);

    quotient = (int)remainder/masses[i];
    dprintln("Quotient: " + (int)remainder + "/" + masses[i] + "=" + quotient);

    if (quotient > 0) {
      dprintln("Quotient > 0");
      remainder = (int(remainderUnknown-masses[i]*quotient));
      dprintln("Remainder: " + remainder);
      dprintln(masses[i] + ": " + (int)remainderUnknown + "-" + (masses[i]*quotient) + "=" + remainder);
        possibleOutcome[i] = quotient;
    } else { 
      dprintln("Quotient < 0");
      possibleOutcome[i] = 0;
    }
    dprintln("---");
    i++;
  }

  entries.add(new Entry(possibleOutcome));
  println("start");
  branchOut(possibleOutcome);
  dprintln("Done branching");
  displayEntries();
}

void displayEntries() {
  println("Possible combinations:");
  for (int i = 0; i < entries.size(); i++) {
    entries.get(i).display();
  }
}

void branchOut(int e[]) {
  int current[] = new int[massLength];
  for (int i = 0; i < e.length; i++) {
    current[i] = e[i];
  }

  boolean lowestFound = false;
  int offset = 2;
  boolean end = false;
  while (!end) {
    offset = 2;
    lowestFound = false;

    while (!lowestFound) {
      if (!end) {   
        dprintln("current offset value: " + current[masses.length-offset]);
        if (current[masses.length-offset] <= 0) {
          offset++;
          if (offset == (massLength+1)) {
            end = true;
            lowestFound = true;
          }
        } else {
          lowestFound = true;
        }
      }
    }
    if (!end) {
      int currentIndex = masses.length-offset;

      dprintln("CurrentIndex: " + currentIndex);

      dprintln(""+current);
      current[currentIndex]--;
      dprintln("------------");

      int value = masses[currentIndex];
      dprintln("starting value: " + value);

      int localRemainder= value;
      dprintln("starting LR:" + localRemainder);

      int localOffset = 1;

      while (localRemainder > 0) {
        dprintln("Starting loop");
        dprintln("localOffset: " + localOffset);

        int localQuotient = (int)localRemainder/masses[currentIndex+localOffset];
        dprintln("LQ: " + localQuotient);

        dprintln("LR before: " + localRemainder);
        localRemainder = localRemainder - (localQuotient * masses[currentIndex+localOffset]);
        dprintln("LR after: " + localRemainder);

        dprintln("currentIndex+localOffset: " + (currentIndex+localOffset));
        dprintln("localQuotient * masses[currentIndex+localOffset]: " + (localQuotient * masses[currentIndex+localOffset]));
        current[currentIndex+localOffset] += localQuotient;

        dprintln("Adding " + (localQuotient) + " to spot: " + (currentIndex+localOffset));
        dprintln("---");
        localOffset++;
      }
    }

    //current[currentIndex+1] += masses[currentIndex]/masses[currentIndex+1];



    dprintln(""+current);
    dprintln("------");
    dprintln("");
    entries.add(new Entry(current));
  }
}