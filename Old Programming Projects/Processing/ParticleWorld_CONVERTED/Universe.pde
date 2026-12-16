class Universe { //<>// //<>//

  float radius = 5.0;
  float diameter = 2.0 * radius;
  float r_smooth = 2.0;

  float m_center_x;
  float m_center_y;
  float m_zoom;
  boolean m_wrap;

  ArrayList<Particle> m_particles;
  ArrayList<ParticleTypes> m_types;
  float m_width;
  float m_height;


  int m_rand_gen; //randmo generator???

  float m_attract_mean;
  float m_attract_std;
  float m_minr_lower;
  float m_minr_upper;
  float m_maxr_lower;
  float m_maxr_upper;
  float m_friction;
  boolean m_flat_force;


  Universe (int num_types, int num_particles, int width, int height) {
    //Initialize everything
    //m_rand_gen.seed((unsigned int)time(0)); ??????
    SetPopulation(num_types, num_particles);
    SetSize(float(width), float(height));
    m_center_x = m_width * 0.5f;
    m_center_y = m_height * 0.5f;
    m_zoom = 1.0f;
    m_attract_mean = 0.0f;
    m_attract_std = 0.0f;
    m_minr_lower = 0.0f;
    m_minr_upper = 0.0f;
    m_maxr_lower = 0.0f;
    m_maxr_upper = 0.0f;
    m_friction = 0.0f;
    m_flat_force = false;
    m_wrap = false;

    m_types = new ArrayList<ParticleTypes>();
    m_particles = new ArrayList<Particle>();
  }

  void ReSeed(float attract_mean, float attract_std, float minr_lower, float minr_upper, float maxr_lower, float maxr_upper, float friction, boolean flat_force) {
    m_attract_mean = attract_mean;
    m_attract_std = attract_std;
    m_minr_lower = minr_lower;
    m_minr_upper = minr_upper;
    m_maxr_lower = maxr_lower;
    m_maxr_upper = maxr_upper;
    m_friction = friction;
    m_flat_force = flat_force;
    SetRandomTypes();
    SetRandomParticles();
  }

  float GetParticleX(int index) {
    return m_particles.get(index).x;
  }

  float GetParticleY(int index) {
    return m_particles.get(index).y;
  }

  int GetIndex(int x, int y) {
    //ToCenter(x, y, cx, cy);
    float cx = m_center_x + (x - m_width / 2) / m_zoom;
    float  cy = m_center_y + (y - m_height / 2) / m_zoom;


    for (int i = 0; i < m_particles.size(); i++) {
      float dx = m_particles.get(i).x - cx;
      float dy = m_particles.get(i).y - cy;
      if (dx*dx + dy*dy < radius*radius) {
        return i;
      }
    }
    return -1;
  }

  void SetPopulation(int num_types, int num_particles) {
    //m_types.Resize(num_types);
    //m_particles.resize(num_particles);
  }

  void SetSize(float w, float h) {
    m_width = w;
    m_height = h;
  }

  void SetRandomTypes() {
    float rand_attr = random(m_attract_mean-m_attract_std, m_attract_mean+m_attract_std);
    float rand_minr = random(m_minr_lower, m_minr_upper);
    float rand_maxr = random(m_maxr_lower, m_maxr_upper);
    for (int i = 0; i < m_types.size(); ++i) {
      m_types.get(0).Color(i, (float)i); //FromHSV(float(i) / m_types.Size(), 1.0f, float(i % 2)*0.5f + 0.5f);
      for (int j = 0; j < m_types.size(); ++j) {
        if (i == j) {
          m_types.get(0).Attaract(i, j, abs(rand_attr));
          m_types.get(0).MinR(i, j, diameter);
        } else {
          m_types.get(0).Attaract(i, j, rand_attr);
          m_types.get(0).MinR(i, j, max(rand_minr, DIAMETER));
        }
        m_types.get(0).MaxR(i, j, max(rand_maxr, m_types.get(0).m_minR.get(i*m_types.get(0).m_col.size() + j)));

        //Keep radii symmetric
        m_types.get(0).MaxR(j, i, m_types.get(0).m_maxR.get(i*m_types.get(0).m_col.size() + j));
        m_types.get(0).MinR(j, i, m_types.get(0).m_minR.get(i*m_types.get(0).m_col.size() + j));
      }
    }
  }

  void SetRandomParticles() {
    int randType = (int)random(0, m_types.size() - 1);
    float randomX = random(0, 1);
    float randomY = random(0, 1);
    float randomVectX = random(0, 1);
    float randomVectY = random(0, 1);

    for (int a = 0; a < m_particles.size(); a++) {
      Particle p = m_particles.get(a);
      p.type = randType;
      p.x = (randomX *0.5 + 0.25) * m_width;
      p.y = (randomY*0.5 + 0.25) * m_height;
      p.vx = randomVectX * 0.2;
      p.vy = randomVectY * 0.2;
    }
  }

  void ToggleWrap() {
    m_wrap = !m_wrap;
  }

  void Zoom(float cx, float cy, float zoom) {
    //Apply the zoom
    m_center_x = cx;
    m_center_y = cy;
    m_zoom = max(1.0f, zoom);

    //Clamp to make sure camera doesn't go out of bounds
    m_center_x = min(m_center_x, (m_width) * (1.0 - 0.5/m_zoom));
    m_center_y = min(m_center_y, (m_height) * (1.0 - 0.5 / m_zoom));
    m_center_x = max(m_center_x, (m_width) * (0.5 / m_zoom));
    m_center_y = max(m_center_y, (m_height) * (0.5 / m_zoom));
  }

  void Step() {
    for (int i = 0; i < m_particles.size(); i++) {
      //Current particle
      Particle p = m_particles.get(i);
      //Interactions
      for (int j = 0; j < m_particles.size(); ++j) {
        //Other particle
        Particle q = m_particles.get(j);
        //Get deltas
        float dx = q.x - p.x;
        float dy = q.y - p.y;
        if (m_wrap) {
          if (dx > m_width*0.5f) {
            dx -= m_width;
          } else if (dx < -m_width*0.5f) {
            dx += m_width;
          }
          if (dy > m_height*0.5f) {
            dy -= m_height;
          } else if (dy < -m_height*0.5f) {
            dy += m_height;
          }
        }

        //Get distance squared
        float r2 = dx*dx + dy*dy;
        //float minR = m_types.getMinR(p.type, q.type);
        //float maxR = m_types.getMaxR(p.type, q.type);

        float minR = 0;
        float maxR = 1;

        if (r2 > maxR*maxR || r2 < 0.01) {
          //continue;
        } else {

          //Normalize displacement
          float r = sqrt(r2);
          dx /= r;
          dy /= r;

          //Calculate force
          float f = 0.0;
          if (r > minR) {
            if (m_flat_force) {
              //f = m_types.Attaract(p.type, q.type);
            } else {
              float numer = 2.0 * abs(r - 0.5*(maxR + minR));
              float denom = maxR - minR;
              //f = m_types.Attaract(p.type, q.type) * (1.0 - numer / denom);
            }
          } else {
            f = r_smooth*minR*(1.0/(minR + r_smooth) - 1.0 / (r + r_smooth));
          }

          //Apply force
          p.vx += f * dx;
          p.vy += f * dy;
        }
      }
    }
    //Update position
    for (int a = 0; a < m_particles.size(); ++a) {
      //Current particle
      Particle p = m_particles.get(a);

      //Update position and velocity
      p.x += p.vx;
      p.y += p.vy;
      p.vx *= (1.0f - m_friction);
      p.vy *= (1.0f - m_friction);

      //Check for wall collisions
      if (m_wrap) {
        if (p.x < 0) {
          p.x += m_width;
        } else if (p.x >= m_width) {
          p.x -= m_width;
        }
        if (p.y < 0) {
          p.y += m_height;
        } else if (p.y >= m_height) {
          p.y -= m_height;
        }
      } else {
        if (p.x <= diameter) {
          p.vx = -p.vx;
          p.x = diameter;
        } else if (p.x >= m_width - diameter) {
          p.vx = -p.vx;
          p.x = m_width - diameter;
        }
        if (p.y <= diameter) {
          p.vy = -p.vy;
          p.y = diameter;
        } else if (p.y >= m_height - diameter) {
          p.vy = -p.vy;
          p.y = m_height - diameter;
        }
      }
    }
  }

  void Draw(float opacity) {
    float cRadius = radius * m_zoom;

    for (int i = 0; i < m_particles.size(); i++) {
      Particle p = m_particles.get(i);
      float x = (p.x - m_center_x)*m_zoom + (m_width/2);
      float y = (p.y - m_center_y)*m_zoom + (m_height/2);
      pushMatrix();
      //fill(m_types.Color(p.type);
      //col.a = opacity * 255;
      ellipse(x, y, cRadius, cRadius);
      popMatrix();
    }
  }



  void ToCenter(int x, int y, float cx, float cy) {
  }
  //void Universe::ToCenter(int x, int y, float& cx, float& cy) const {
  //  cx = m_center_x + float(x - m_width / 2) / m_zoom;
  //  cy = m_center_y + float(y - m_height / 2) / m_zoom;
  //}

  void PrintParams() {
    //  std::cout << "\nAttract:\n";
    //  for (size_t i = 0; i < m_types.Size(); ++i) {
    //    for (size_t j = 0; j < m_types.Size(); ++j) {
    //      std::cout << std::fixed << std::setw(8) << std::setprecision(4) << m_types.Attaract(i, j) << "  ";
    //    }
    //    std::cout << "\n";
    //  }
    //  std::cout << "MinR:\n";
    //  for (size_t i = 0; i < m_types.Size(); ++i) {
    //    for (size_t j = 0; j < m_types.Size(); ++j) {
    //      std::cout << std::fixed << std::setw(8) << std::setprecision(4) << m_types.MinR(i, j) << "  ";
    //    }
    //    std::cout << "\n";
    //  }
    //  std::cout << "MaxR:\n";
    //  for (size_t i = 0; i < m_types.Size(); ++i) {
    //    for (size_t j = 0; j < m_types.Size(); ++j) {
    //      std::cout << std::fixed << std::setw(8) << std::setprecision(4) << m_types.MaxR(i, j) << "  ";
    //    }
    //    std::cout << "\n";
    //  }
  }
}