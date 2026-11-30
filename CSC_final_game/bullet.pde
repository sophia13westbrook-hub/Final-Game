class Bullet {
  float x;
  float y;
  float speedX;
  float speedY;
  float d;
  color bulletColor;
  
  // Constructor calculates trajectory toward a specific target (X, Y)
  Bullet(float startX, float startY, float targetX, float targetY, color c) {
    x = startX;
    y = startY;
    d = 10;
    bulletColor = c;
    
    // Calculate the angle to the target
    float angle = atan2(targetY - startY, targetX - startX);
    float speed = 7;
    
    // Split the speed into X and Y components using trig
    speedX = cos(angle) * speed;
    speedY = sin(angle) * speed;
  }
  
  void render() {
    fill(bulletColor);
    noStroke();
    ellipse(x, y, d, d);
  }
  
  void move() {
    x += speedX;
    y += speedY;
  }
  
  boolean isOffScreen() {
    return (x < 0 || x > width || y < 0 || y > height);
  }
}
