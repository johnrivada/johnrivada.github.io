class Entry {
  int data[] = new int[massLength];

  Entry(int d[]) {
    for (int i = 0; i < d.length; i++) {
      data[i] = d[i];
    }
  }

  void display() {
    String s = "[";
    for (int a = 0; a < data.length; a++) {
      s += data[a] + ", " ;
    }
    s+= "]";
    println(s);
  }
}