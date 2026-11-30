class House {
  int hx;
  int hy;
  int hw;
  int hh;
  int hitsTaken = 0;
  PImage houseImg;
  
  House(int startingHx, int startingHy, int startingHw, int startingHh, PImage img) {
    hx = startingHx;
    hy = startingHy;
    hw = startingHw;
    hh = startingHh;
    houseImg = img;
  }
  
  void render() {
    pushStyle();
    if (houseImg != null) {
      imageMode(CORNER);
      tint(255, 255 - (hitsTaken * 30), 255 - (hitsTaken * 30));
      image(houseImg, hx, hy, hw, hh);
    } else {
      // Fallback rectangle if the image fails to load
      rectMode(CORNER);
      fill(255, 255 - (hitsTaken * 35), 255 - (hitsTaken * 35));
      rect(hx, hy, hw, hh);
    }
    popStyle();
  }
  
  void takeHit() {
    hitsTaken++;
  }
  
  boolean isDestroyed() {
    return hitsTaken >= 6;
  }
}
