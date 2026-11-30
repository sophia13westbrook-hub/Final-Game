
PImage[] DamonImages;

// this will be my Animation
Animation DamonAnimation;

import processing.sound.*;

SoundFile silence;
SoundFile pew;

PImage back5Img;
PImage back6Img;
PImage Klaus2Img;
PImage houes1Img;
PImage Ev1Img;
PImage Cv2Img;
PImage winImg;
PImage loosImg;

// Game state: 0 = Start Screen, 1 = Info Screen, 2 = Game Screen, 3 = Win Screen, 4 = Game Over Screen
int state = 0;

// Button dimensions
float btnW = 150;
float btnH = 50;

// Start button position (side-by-side, lower down)
float startBtnX = 220;
float startBtnY = 420;

// Info button position (side-by-side, lower down)
float btnX = 430;
float btnY = 420;

// Shooting cooldown variables
int lastShotTime = 0;
int shootCooldown = 300; // milliseconds between shots

// Declare game objects
player p1;
ArrayList<Bullet> playerBullets;
ArrayList<Bullet> vampireBullets;
ArrayList<vampier> vampires;
ArrayList<House> houses;

void setup() {
  size(800, 600);
  imageMode(CENTER);
  rectMode(CENTER);
  
  int numDamonImages = 2;
  DamonImages = new PImage[numDamonImages];
 
  for(int index = 0; index < numDamonImages; index++){
    DamonImages[index] = loadImage("Damon"+ index +".png");  
  }
  
  // initialize var
  DamonAnimation = new Animation(DamonImages, 0.2, 3);
  
  back5Img = loadImage("back5.jpg");
  back5Img.resize(width, height); 
   
  back6Img = loadImage("back6.jpg");
  back6Img.resize(width, height); 
  
  winImg = loadImage("win.png");
  winImg.resize(width, height); 
  
  loosImg = loadImage("loos.png");
  loosImg.resize(width, height); 
  
  Klaus2Img = loadImage("Klaus2.png");
  houes1Img = loadImage("houes1.png");
  Ev1Img = loadImage("Ev1.png");
  Cv2Img = loadImage("Cv2.png");
  
  pew = new SoundFile(this, "pewSound.wav");
  pew.rate(4);
  
  silence = new SoundFile(this, "silence.wav");
  silence.rate(1);
  
  initGame();
}

void initGame() {
  // Initialize player (starts at the bottom)
  p1 = new player(width / 2, height - 70, 100, 50);
  
  playerBullets = new ArrayList<Bullet>();
  vampireBullets = new ArrayList<Bullet>();
  
  vampires = new ArrayList<vampier>();
  vampires.add(new vampier(100, 100, 70, 80, Klaus2Img));
  vampires.add(new vampier(300, 150, 70, 80, Ev1Img));
  vampires.add(new vampier(500, 200, 70, 80, Cv2Img));
 
  // Create 2 houses above the player to hide behind
  houses = new ArrayList<House>();
  houses.add(new House(200, height - 150, 130, 50, houes1Img));
  houses.add(new House(500, height - 150, 130, 50, houes1Img));
}

void draw() {
  if (silence.isPlaying() == false) {
    silence.play();  
  }
  
  switch (state) {
    case 0: // START SCREEN
      background(back6Img);
      
      fill(0, 0, 255);
      textAlign(CENTER, CENTER);
      textSize(40);
      text("Hello, Brother! Game", width / 2, 280);
      
      // Draw the buttons side-by-side
      pushStyle();
      rectMode(CORNER);
      
      
      fill(0, 0,255); 
      rect(startBtnX, startBtnY, btnW, btnH, 10);
      fill(255);
      textSize(22);
      text("START", startBtnX + btnW / 2, startBtnY + btnH / 2);
      
      // Draw the "INFO" button (Blue)
      fill(0, 0, 255);
      rect(btnX, btnY, btnW, btnH, 10);
      fill(255);
      text("INFO", btnX + btnW / 2, btnY + btnH / 2);
      
      popStyle();
      break;
      
    case 1: // INFO SCREEN
      background(40, 20, 60);
      fill(255);
      textAlign(CENTER, CENTER);
      textSize(28);
      text("HOW TO PLAY", width / 2, 120);
      
      textSize(20);
      text("- Move left and right to dodge attacks", width / 2, 220);
      text("- Press SPACEBAR to shoot", width / 2, 260);
      text("- Hide behind houses for cover (they break over time!)", width / 2, 300);
      
      fill(200, 200, 0);
      text("Press B to go back to Start", width / 2, 450);
      break;
       
    case 2: // GAME SCREEN
      background(back5Img);
      
      // Check Win / Game Over states and transition to new cases
      if (p1.isDead()) {
        state = 4; // Switch to Game Over Screen
        break;
      }
      
      if (vampires.size() == 0) {
        state = 3; // Switch to Win Screen
        break;
      }
      
      p1.render();
      p1.move();
      
      // Render the houses
      for (int i = houses.size() - 1; i >= 0; i--) {
        House h = houses.get(i);
        h.render();
      }
      
      // Render and move vampires
      for (int i = vampires.size() - 1; i >= 0; i--) {
        vampier v = vampires.get(i);
        v.render();
        v.move();
        v.updateShooting(p1.px + (p1.pw / 2), p1.py + (p1.ph / 2), vampireBullets);
      }
      
      // Player bullets moving up
      for (int i = playerBullets.size() - 1; i >= 0; i--) {
        Bullet b = playerBullets.get(i);
        b.move();
        b.render();
        
        boolean hitDetected = false;
        
        // Check if player bullet hits a house
        for (int j = houses.size() - 1; j >= 0; j--) {
          House h = houses.get(j);
          if (b.x > h.hx && b.x < h.hx + h.hw && b.y > h.hy && b.y < h.hy + h.hh) {
            hitDetected = true;
            break;
          }
        }
        
        // Check if player bullet hits a vampire
        if (!hitDetected) {
          for (int j = vampires.size() - 1; j >= 0; j--) {
            vampier v = vampires.get(j);
            if (b.x > v.vx && b.x < v.vx + v.vw && b.y > v.vy && b.y < v.vy + v.vh) {
              hitDetected = true;
              v.takeHit();
              if (v.isDead()) {
                vampires.remove(j);
              }
              break;
            }
          }
        }
        
        if (hitDetected || b.isOffScreen()) {
          playerBullets.remove(i);
        }
      }
      
      // Vampire bullets aiming down at player
      for (int i = vampireBullets.size() - 1; i >= 0; i--) {
        Bullet b = vampireBullets.get(i);
        b.move();
        b.render();
        
        boolean hitHouse = false;
        
        // Check if vampire bullet hits a house
        for (int j = houses.size() - 1; j >= 0; j--) {
          House h = houses.get(j);
          if (b.x > h.hx && b.x < h.hx + h.hw && b.y > h.hy && b.y < h.hy + h.hh) {
            hitHouse = true;
            h.takeHit();
            if (h.isDestroyed()) {
              houses.remove(j);
            }
            break;
          }
        }
        
        if (hitHouse) {
          vampireBullets.remove(i);
        } else if (b.x > p1.px && b.x < p1.px + p1.pw && b.y > p1.py && b.y < p1.py + p1.ph) {
          p1.takeHit();
          vampireBullets.remove(i);
        } else if (b.isOffScreen()) {
          vampireBullets.remove(i);
        }
      }
      break;
      
    case 3: // WIN SCREEN
      background(winImg);
      fill(0, 255, 255);
      textAlign(CENTER, CENTER);
      textSize(20);
      text("Press B to return to Start", width / 2, height / 2 + 40);
      break;
      
    case 4: // GAME OVER SCREEN
      background(loosImg);
      fill(0, 255, 255);
      textAlign(CENTER, CENTER);
      textSize(20);
      text("Press B to return to Start", width / 2, height / 2 + 40);
      break;
  }
}

void mousePressed() {
  // Click buttons on Start Screen
  if (state == 0) {
    // Check Start Button click
    if (mouseX > startBtnX && mouseX < startBtnX + btnW && mouseY > startBtnY && mouseY < startBtnY + btnH) {
      initGame(); // Reset the game elements when starting
      state = 2;
    }
    // Check Info Button click
    if (mouseX > btnX && mouseX < btnX + btnW && mouseY > btnY && mouseY < btnY + btnH) {
      state = 1;
    }
  }
}

void keyPressed() {
  // Return to Start Screen from Info, Win, or Game Over Screen
  if ((state == 1 || state == 3 || state == 4) && (key == 'b' || key == 'B')) {
    state = 0;
  }

  // Shoot with Spacebar only during Game Screen
  if (state == 2 && key == ' ' && !p1.isDead()) {
    int currentTime = millis();
    
    if (currentTime - lastShotTime >= shootCooldown) {
      pew.play();
      
      float startX = p1.px + (p1.pw / 2);
      float startY = p1.py;
      
      playerBullets.add(new Bullet(
        startX,
        startY,
        startX,
        startY - 100,
        color(0, 255, 255)
      ));
      
      lastShotTime = currentTime;
    }
  }
}
