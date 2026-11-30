class vampier {
  int vx;
  int vy;
  int vw;
  int vh;
  int vSpeed;
  int shootTimer = 0;
  int hitsTaken = 0; // Tracks how many times it has been hit
  PImage sprite = null; // Optional image for this specific vampire
  
  // Standard constructor (no image, draws red rectangle)
  vampier(int startingVx, int startingVy, int startingVw, int startingVh) {
    vx = startingVx;
    vy = startingVy;
    vw = startingVw;
    vh = startingVh;
    vSpeed = 4;  
  }

  // Second constructor that accepts an image (for Klaus!)
  vampier(int startingVx, int startingVy, int startingVw, int startingVh, PImage customImg) {
    vx = startingVx;
    vy = startingVy;
    vw = startingVw;
    vh = startingVh;
    vSpeed = 4;
    sprite = customImg;
  }
  
  void render() {
    if (sprite != null) {
      pushStyle();
      imageMode(CORNER); // Matches how rect(vx, vy, vw, vh) positions things
      image(sprite, vx, vy, vw, vh);
      popStyle();
    } else {
      fill(242, 0, 0); // Red vampire
      rect(vx, vy, vw, vh); 
    }
  }
  
  void move() {
    vx += vSpeed;  
    
    if (vx > width - vw || vx < 0) {
      vSpeed *= -1;
    }
  }
  
  void updateShooting(float targetX, float targetY, ArrayList<Bullet> list) {
    shootTimer++;
    
    if (shootTimer >= 60) {
      float startX = vx + (vw / 2);
      float startY = vy + vh;
      
      // Ensure the vampire can only shoot downward while aiming at the player
      float downwardTargetY = max(targetY, startY + 10);
      
      list.add(new Bullet(
        startX, 
        startY, 
        targetX, 
        downwardTargetY, 
        color(255, 0, 255) // Purple bullet
      ));
      shootTimer = 0; 
    }
  }
  
  // Called when hit by a player bullet
  void takeHit() {
    hitsTaken++;
  }
  
  // Returns true if the vampire has taken 3 hits
  boolean isDead() {
    return hitsTaken >= 3;
  }
}
