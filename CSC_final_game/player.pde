class player {
  // vars
  int px;
  int py;
  int ph;
  int pw;
  int hitsTaken = 0; // Tracks how many times player has been hit
  
  // constructor
  player(int startingPx, int startingPy, int startingPh, int startingPw) {
    px = startingPx;
    py = startingPy;
    ph = startingPh;
    pw = startingPw;
  }
  
  // functions
  void render() {
    // Display your Damon animation centered on the player's coordinates
    //rect(px, py, pw, ph);
    DamonAnimation.display(px + 60, py + 90);
  }
  
  void move() {
    // Move side-to-side with mouse, locked near the bottom of the screen
    px = constrain(mouseX - (pw / 2), 0, width - pw);
    py = height - ph - 20;
  }
  
  void takeHit() {
    hitsTaken++;
    
    // Trigger the animation when hit!
    DamonAnimation.index = 0;          // Reset to the first frame
    DamonAnimation.isAnimating = true; // Start playing
  }
  
  boolean isDead() {
    return hitsTaken >= 3;
  }
}
