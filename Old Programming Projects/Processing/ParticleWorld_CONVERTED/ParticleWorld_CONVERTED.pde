//#include "Universe.h"
//https://github.com/HackerPoet/Particle-Life/blob/master/Particles.h
int window_w = 1600;
int window_h = 900;
int steps_per_frame_normal = 10;

float cam_x;
float cam_y;
float cam_zoom;
float cam_x_dest;
float cam_y_dest;
float cam_zoom_dest;
int last_scroll_time;
int track_index;
int steps_per_frame;

Universe universe;

void setup() {
  //std::cout << "=========================================================" << std::endl;
  //std::cout << std::endl;
  //std::cout << "               Welcome to Particle Life" << std::endl;
  //std::cout << std::endl;
  //std::cout << "  This is a particle-based game of life simulation based" << std::endl;
  //std::cout << "on random attraction and repulsion between all particle" << std::endl;
  //std::cout << "classes.  For more details about how this works and other" << std::endl;
  //std::cout << "fun projects, check out my YouTube channel 'CodeParade'." << std::endl;
  //std::cout << std::endl;
  //std::cout << "=========================================================" << std::endl;
  //std::cout << std::endl;
  //std::cout << "Controls:" << std::endl;
  //std::cout << "         'B' - Randomize (Balanced)" << std::endl;
  //std::cout << "         'C' - Randomize (Chaos)" << std::endl;
  //std::cout << "         'D' - Randomize (Diversity)" << std::endl;
  //std::cout << "         'F' - Randomize (Frictionless)" << std::endl;
  //std::cout << "         'G' - Randomize (Gliders)" << std::endl;
  //std::cout << "         'H' - Randomize (Homogeneity)" << std::endl;
  //std::cout << "         'L' - Randomize (Large Clusters)" << std::endl;
  //std::cout << "         'M' - Randomize (Medium Clusters)" << std::endl;
  //std::cout << "         'Q' - Randomize (Quiescence)" << std::endl;
  //std::cout << "         'S' - Randomize (Small Clusters)" << std::endl;
  //std::cout << "         'W' - Toggle Wrap-Around" << std::endl;
  //std::cout << "       Enter - Keep rules, but re-seed particles" << std::endl;
  //std::cout << "       Space - Hold for slow-motion" << std::endl;
  //std::cout << "         Tab - Print current parameters to console" << std::endl;
  //std::cout << "  Left Click - Click a particle to follow it" << std::endl;
  //std::cout << " Right Click - Click anywhere to unfollow particle" << std::endl;
  //std::cout << "Scroll Wheel - Zoom in/out" << std::endl;
  //std::cout << std::endl;
  //system("pause");


  //camera Settings
  cam_x = float(window_w/2);
  cam_y = float(window_h/2);
  cam_zoom = 1.0;
  cam_x_dest = cam_x;
  cam_y_dest = cam_y;
  cam_zoom_dest = cam_zoom;
  last_scroll_time = 0;
  track_index = -1;
  
  //Create the universe of particles
  universe = new Universe(9, 400, window_w, window_h);
  universe.ReSeed(-0.02, 0.06, 0.0, 20.0, 20.0, 70.0, 0.05, false);

  size(1600, 900);
}

void draw() {
  background(0);
  //Apply zoom
  if (track_index >= 0) {
    cam_x_dest = universe.GetParticleX(track_index);
    cam_y_dest = universe.GetParticleY(track_index);
  }
  cam_x = cam_x*0.9 + cam_x_dest*0.1;
  cam_y = cam_y*0.9 + cam_y_dest*0.1;
  cam_zoom = cam_zoom*0.8f + cam_zoom_dest*0.2f;
  universe.Zoom(cam_x, cam_y, cam_zoom);

  //Apply physics and drawr
  for (int i = 0; i < steps_per_frame; ++i) {
    float opacity = float(i + 1) / float(steps_per_frame);
    universe.Step();
    universe.Draw(opacity);
  }
}

//void mousePressed() {
//    if (event.type == sfEventKeyPressed) {
//    const sfKeyboardKey keycode = event.key.code;
//    if (keycode == sfKeyboardEscape) {
//      window.close();
//      break;
//    } else if (::::keycode == sfKeyboardB) { //Balanced
//      universe.SetPopulation(9, 400);
//      universe.ReSeed(-0.02f, 0.06f, 0.0f, 20.0f, 20.0f, 70.0f, 0.05f, false);
//    } else if (::::keycode == sfKeyboardC) { //Chaos
//      universe.SetPopulation(6, 400);
//      universe.ReSeed(0.02f, 0.04f, 0.0f, 30.0f, 30.0f, 100.0f, 0.01f, false);
//    } else if (::::keycode == sfKeyboardD) { //Diversity
//      universe.SetPopulation(12, 400);
//      universe.ReSeed(-0.01f, 0.04f, 0.0f, 20.0f, 10.0f, 60.0f, 0.05f, true);
//    } else if (::::keycode == sfKeyboardF) { //Frictionless
//      universe.SetPopulation(6, 300);
//      universe.ReSeed(0.01f, 0.005f, 10.0f, 10.0f, 10.0f, 60.0f, 0.0f, true);
//    } else if (::::keycode == sfKeyboardG) { //Gliders
//      universe.SetPopulation(6, 400);
//      universe.ReSeed(0.0f, 0.06f, 0.0f, 20.0f, 10.0f, 50.0f, 0.1f, true);
//    } else if (::::keycode == sfKeyboardH) { //Homogeneity
//      universe.SetPopulation(4, 400);
//      universe.ReSeed(0.0f, 0.04f, 10.0f, 10.0f, 10.0f, 80.0f, 0.05f, true);
//    } else if (::::keycode == sfKeyboardL) { //Large Clusters
//      universe.SetPopulation(6, 400);
//      universe.ReSeed(0.025f, 0.02f, 0.0f, 30.0f, 30.0f, 100.0f, 0.2f, false);
//    } else if (::::keycode == sfKeyboardM) { //Medium Clusters
//      universe.SetPopulation(6, 400);
//      universe.ReSeed(0.02f, 0.05f, 0.0f, 20.0f, 20.0f, 50.0f, 0.05f, false);
//    } else if (::::keycode == sfKeyboardQ) { //Quiescence
//      universe.SetPopulation(6, 300);
//      universe.ReSeed(-0.02f, 0.1f, 10.0f, 20.0f, 20.0f, 60.0f, 0.2f, false);
//    } else if (::::keycode == sfKeyboardS) { //Small Clusters
//      universe.SetPopulation(6, 600);
//      universe.ReSeed(-0.005f, 0.01f, 10.0f, 10.0f, 20.0f, 50.0f, 0.01f, false);
//    } else if (::::keycode == sfKeyboardW) {
//      universe.ToggleWrap();
//    } else if (::::keycode == sfKeyboardEnter) {
//      universe.SetRandomParticles();
//    } else if (::::keycode == sfKeyboardTab) {
//      universe.PrintParams();
//    } else if (::::keycode == sfKeyboardSpace) {
//      steps_per_frame = 1;
//    }
//  } else if (::::event.type == sfEventKeyReleased) {
//    const sfKeyboardKey keycode = event.key.code;
//    if (::::keycode == sfKeyboardSpace) {
//      steps_per_frame = steps_per_frame_normal;
//    }
//  } else if (::::event.type == sfEventMouseWheelMoved) {
//    cam_zoom_dest *= stdpow(1.1f, event.mouseWheel.delta);
//    cam_zoom_dest = stdmax(stdmin(cam_zoom_dest, 10.0f), 1.0f);
//    const int32_t cur_time = clock.getElapsedTime().asMilliseconds();
//    if (cur_time - last_scroll_time > 300) {
//      //Only update position if scroll just started
// sfVector2i mouse_pos = sfMousegetPosition(window);
//      universe.ToCenter(mouse_pos.x, mouse_pos.y, cam_x_dest, cam_y_dest);
//    }
//    last_scroll_time = cur_time;
//  } else if (::::event.type == sfEventMouseButtonPressed) {
//    if (::::event.mouseButton.button == sfMouseLeft) {
//      track_index = universe.GetIndex(event.mouseButton.x, event.mouseButton.y);
//    } else if (::::event.mouseButton.button == sfMouseRight) {
//      track_index = -1;
//    }
//  }
//}