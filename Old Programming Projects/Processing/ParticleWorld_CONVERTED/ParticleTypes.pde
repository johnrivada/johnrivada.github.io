class ParticleTypes {
  ArrayList<Float> m_col; //might not be of type float 
  ArrayList<Float> m_attract;
  ArrayList<Float> m_minR;
  ArrayList<Float> m_maxR;

  //void Resize(int size) {
  //  m_col.resize(size);
  //  m_attract.resize(size * size);
  //  m_minR.resize(size * size);
  //  m_maxR.resize(size * size);
  //}

  int Size() { 
    return m_col.size();
  }
  void Color(int i, float a) {
    m_col.set(i, a);
  }
  void Attaract(int i, int j, float a) { 
    m_attract.set(i*m_col.size() + j, a);
  }
  void MinR(int i, int j, float a) { 
    m_minR.set(i*m_col.size() + j, a);
  }
  void MaxR(int i, int j, float a) { 
    m_maxR.set(i*m_col.size() + j, a);
  }

  float getMinR(float i, float j) { 
    return m_minR.get(int(i*m_col.size() + j));
  }
  float getMaxR(int i, int j) { 
    return m_maxR.get(i*m_col.size() + j);
  }
}