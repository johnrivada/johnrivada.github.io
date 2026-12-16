

void setup() {
  //load the numbers to process from .csv file
  
  Table data = loadTable ("table.csv", "header");
  
  //create the redults table to put the processed numbers into
  Table results = new Table();
  results.addColumn("ppm");
  results.addColumn("day");
  results.addColumn("hour");
  results.addColumn("minute");
  results.addColumn("second");
  results.addColumn("area");
  
  //two new columns to put in processed numbers
  results.addColumn("equivalent");
  results.addColumn("normalized");

  //use this to keep track of the current ppm being processed
  String current_ppm = "";

  //create the current time zero run (for each ppm)
  //make it a blank for the time being
  Run currentZero = new Run(0, 0, 0, 0, 0);

  //for each row in the loaded data set
  for (TableRow run : data.rows()) {
    //obtain data from the row
    String ppm = run.getString("ppm");
    int day = run.getInt("day");
    int hour = run.getInt("hour");
    int minute = run.getInt("minute");
    int second = run.getInt("second");
    float area = run.getFloat("area");

    //create a run object using the obtained data
    Run loadedRun = new Run(day, hour, minute, second, area);

    //check if the ppm is equal to the current ppm being worked on
    //if false (will happen for the first of each new run
       //set the zero value to the loaded run
    //if true (will happen to subsequent runs that have same ppm
       //calculate based off the current zero run
    if (current_ppm.equals(ppm)) {
      //do nothing if its the same
    } else {
      //change ppm if its different
      println("------");
      println("changing ppm: " + ppm);
      currentZero = loadedRun;
      current_ppm = ppm;
    }
    
    //create new table row
    TableRow currentRow = results.addRow();
    
    //only add it to the results if its NOT an empty row (ie not a blank run)
    if (loadedRun.day != 0) {
      currentRow.setString("ppm", ppm);
      currentRow.setInt("day", day);
      currentRow.setInt("hour", hour);
      currentRow.setInt("minute", minute);
      currentRow.setInt("second", second);
      currentRow.setFloat("area", area);
    }

    //display current runs
    print("Current Zero: ");
    currentZero.draw();
    print("Current Time: ");
    loadedRun.draw();

    //calc difference in time
    float difference = difference(currentZero, loadedRun);
    println(""+difference + " equivalents");
    
    // calc normalized area
    float normalized = loadedRun.area / currentZero.area;
    println("Normalized area: " + normalized);
    
    //make sure its not blank run
    //if true, addd processed numbers into the new row
    if (loadedRun.day != 0) {
      currentRow.setFloat("equivalent", difference);
      currentRow.setFloat("normalized", normalized);
    }
  }
  
  //once done, save the results
  saveTable(results, "data/results.csv");
  println("PROGRAM FINISHED! TERMINATING");
  
  //terminate program
  exit();
}

class Sequence {
  String ppm = "";
  ArrayList<Run> Runs = new ArrayList<Run>();

  Sequence() {
  }
}


//run object
class Run {
  int day;
  int hour;
  int minute;
  int second;
  float area;

  Run(int d, int h, int m, int s, float a) {
    day = d;
    hour = h;
    minute = m;
    second = s;
    area = a;
  }

  void draw() {
    println("Oct " + day + " 2017 " + hour + ":" + minute + ":" + second);
  }
}


//function to compute difference in time
float difference(Run first, Run second) {
  
  //current difference (in seconds)
  int difference = 0;

  //obtain data
  int s_second = second.second;
  int f_second = first.second;

  int s_minute = second.minute;
  int f_minute = first.minute;

  int s_hour = second.hour;
  int f_hour = first.hour;

  int s_day = second.day;
  int f_day = first.day;


  //check if seconds is greater, if so start borrowing from the greater units
  if (f_second > s_second) {
    if (s_minute == 0) {
      if (s_hour == 0) {
        s_day--;
        s_hour += 24;
      } else { 
        s_hour--;
        s_minute += 60;
      }
    } else {
      s_minute--;
      s_second += 60;
    }
  }

  //calc difference in seconds
  int d_second = s_second - f_second;

  //check if minutes is greater, if so start borrowing from the greater units
  if (f_minute> s_minute) { 
    if (s_hour == 0) {
      s_day--;
      s_hour += 24;
    } else { 
      s_hour--;
      s_minute += 60;
    }
  }

  //calc difference in minutes
  int d_minute = s_minute - f_minute;

  //check if hours is greater, if so start borrowing from the greater units
  if (f_hour > s_hour) {
    s_day--;
    s_hour += 24;
  }
  
  //calc difference in hours
  int d_hour = s_hour - f_hour;

  //calc difference in days
  int d_day = s_day - f_day;

  //display difference
  println(d_day+":"+d_hour+":"+d_minute+":"+d_second);


  //calc difference in terms of seconds
  difference = ( ( ( ( (d_day * 24) + d_hour) * 60) + d_minute) * 60) + d_second;

  //equivalents of 45 minutes (because each run is in 45 minutes)
  float equivalents = 0;
  
  //calc difference in minutes
  float differenceMinutes = difference/60;
  
  //calc difference in 45 minute units
  equivalents = differenceMinutes/45;


  //return final value
  return equivalents;
}