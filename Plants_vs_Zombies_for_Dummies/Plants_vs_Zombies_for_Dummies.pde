//Plants vs. Zombies for Dummies by Ryan Chen.
//All intellectual properties belong to PopCap and EA.
//All images are fanmade by yours truly, except for loseScreen.

//ui + backgrounds
PImage lawn, shovel, ui;
PImage peashooterSelected, sunflowerSelected, wallnutSelected;
PImage loseScreen, brain, trophy;

//tile state flags
boolean shoveling = false, plantingMode = false, reachedHouse = false;
//main resource
int sunBank = 50;
//grid layout for plants
int rows = 3, cols = 7; //3 rows, 7 columns
Tile[][] tiles = new Tile[rows][cols]; //each tile can hold 1 plant

int gameState = 1; //1 = gameplay, 2 = win, 3 = loss
//currently selected seed packet; 0 is none
int selectedPlantType = 0; //1 = peashooter, 2 = sunflower, 3 = wallnut

//global lists for dynamic objects
ArrayList<SunDrop> suns = new ArrayList<SunDrop>();
ArrayList<Pea> peas = new ArrayList<Pea>();
ArrayList<Zombie> zombies = new ArrayList<Zombie>();

int skySunInterval = 600; //how often sky suns appear (in frames)
int lastSkySunFrame = 0; //framecount when sky sun last spawned

//zombie wave logic, first few spawn slower
boolean firstZombie = true, secondZombie = false, thirdZombie = false;
//left to right: frames between zombie spawns, 
//# of zombies to kill for win, progress, temporary var to create "waves"
int zSpawn = 0, totalZombies = 20, zombiesKilled, zsSpawned = 0; 

//flags for music playing (so it doesn't repeat since theyre in draw)
boolean loseMusicPlayed = false, noPlayed = false, riffPlayed = false;
float loseCountdown = 120; //to delay "no" to be faithful to the game
int fontColour; //changes depending on win or lose

//sound files
import processing.sound.*;

SoundFile grassWalk, hit, yummy, pickup, planting, no, 
          loseMusic, shoveled, victoryRiff;


void setup(){

  size(960, 540);
  frameRate(60);
  imageMode(CENTER);
  
  //initializing images and sounds
  lawn = loadImage("lawn.png");
  ui = loadImage("lawnUI.png");
  shovel = loadImage("shovel.png");
    
  peashooterSelected = loadImage("peashooterSelected.png");
  sunflowerSelected = loadImage("sunflowerSelected.png");
  wallnutSelected = loadImage("wallnutSelected.png");
  
  loseScreen = loadImage("loseScreen.png");
  brain = loadImage("brain.png");
  trophy = loadImage("trophy.png");
  
  grassWalk = new SoundFile(this, "grasswalk.mp3");
  hit = new SoundFile(this, "plants-vs-zombies-hit.wav");
  yummy = new SoundFile(this, "SFX chomp.wav");
  pickup = new SoundFile(this, "plants-vs-zombies-sun-pickup.wav");
  planting = new SoundFile(this, "SFX plant.mp3");
  no = new SoundFile(this, "pvz-no.mp3");
  loseMusic = new SoundFile(this, "05. losemusic.mp3");
  shoveled = new SoundFile(this, "SFX shovel.mp3");
  victoryRiff = new SoundFile(this, "pvz-winning-music.wav");
  
  grassWalk.loop();
  
  //manually defined tile's mouse "hitboxes" in relation to 
  //row/column index. Only needed because handrawn = inconsistent size
  tiles[0][0] = new Tile(39, 111, 152, 222, 0, 0);
  tiles[0][1] = new Tile(159, 109, 281, 229, 0, 1);
  tiles[0][2] = new Tile(286, 112, 410, 224, 0, 2);
  tiles[0][3] = new Tile(413, 105, 532, 224, 0, 3);
  tiles[0][4] = new Tile(534, 103, 652, 222, 0, 4);
  tiles[0][5] = new Tile(652, 88, 780, 216, 0, 5);
  tiles[0][6] = new Tile(783, 87, 904, 213, 0, 6);
  
  tiles[1][0] = new Tile(38, 226, 153, 371, 1, 0);
  tiles[1][1] = new Tile(159, 230, 285, 373, 1, 1);
  tiles[1][2] = new Tile(286, 234, 409, 370, 1, 2);
  tiles[1][3] = new Tile(416, 231, 528, 366, 1, 3);
  tiles[1][4] = new Tile(538, 228, 654, 364, 1, 4);
  tiles[1][5] = new Tile(658, 230, 784, 369, 1, 5);
  tiles[1][6] = new Tile(786, 222, 915, 371, 1, 6);
  
  tiles[2][0] = new Tile(38, 377, 150, 503, 2, 0);
  tiles[2][1] = new Tile(158, 377, 280, 500, 2, 1);
  tiles[2][2] = new Tile(292, 379, 403, 498, 2, 2);
  tiles[2][3] = new Tile(416, 378, 525, 503, 2, 3);
  tiles[2][4] = new Tile(535, 375, 648, 499, 2, 4);
  tiles[2][5] = new Tile(661, 374, 786, 500, 2, 5);
  tiles[2][6] = new Tile(791, 376, 915, 506, 2, 6);
}

void draw(){
  //during gameplay...
  if (gameState == 1){
  image(lawn, width/2, height/2); //fixed!
 
  //draw ui
  drawUI();
  progressBar();
  //hide shovel when using it
  if (!shoveling){
  image(shovel, width/2, height/2);
  }
  //update and draw plants
  for (int r = 0; r < rows; r++){
  for (int c = 0; c < cols; c++){
    Tile t = tiles[r][c];
    if (t.plant != null && !t.plant.dead){
      t.plant.update(); //animation logic
      t.plant.show(); //drawn sprite
    }
  }
}

  
  //update and draw suns using arraylist
  for (int i = suns.size() - 1; i >= 0; i--){
    SunDrop s = suns.get(i);
      s.update();
      if (s.gone){
        //remove sun when collected or expired
        suns.remove(i);
      } else {
        s.show();
      }
  }
  //update and draw peas
  for (int i = peas.size() - 1; i >= 0; i -= 1){
      Pea p = peas.get(i);
      p.update();
      if (p.gone){
        peas.remove(i);
      } else { 
        p.show();
      }
    }
  // update and REMOVE zombies
  for (int i = zombies.size() - 1; i >= 0; i--) {
    Zombie z = zombies.get(i);
    z.update();
    if (z.dead) {
      zombies.remove(i);
    }
  }
  zSpawn += 1; 
  
  //draw ROW BY ROW; top row first, bottom row last
  for (int r = 0; r < rows; r++){ //rows: 0 = top, 2 = bottom
    for(int i = 0; i < zombies.size(); i++){
      Zombie z = zombies.get(i);
      if (z.row == r){
        z.show();
      }
    }
  }
  
  //zombie waves
  if (firstZombie && zSpawn >= 1500){
    spawnZombie();
    firstZombie = false;
    secondZombie = true;
    zSpawn = 0;
    zsSpawned += 1;
  } else if (secondZombie && zSpawn >= 1100){
    spawnZombie();
    secondZombie = false;
    thirdZombie = true;
    zSpawn = 0;
    zsSpawned += 1;
  } else if (thirdZombie && zSpawn >= 1000){
    spawnZombie();
    thirdZombie = false;
    zSpawn = 0;
    zsSpawned += 1;
//added on afterwards to increase difficulty after defenses are set up
  } else if (!firstZombie && !secondZombie &&
             !thirdZombie && zSpawn >= 700){
    spawnZombie();
    zSpawn = 0;
    zsSpawned += 1;
      if(zsSpawned == 5){
        spawnZombie();
        zSpawn = 0;
        zsSpawned += 1;
      }
      if (zsSpawned == 8){
          spawnZombie();
          spawnZombie();
          zSpawn = 0;
          zsSpawned = 2;
        
      }
  }
  //visual indicator for which seed selected
  select();
  //little system to spawn suns periodically
  if (frameCount - lastSkySunFrame > skySunInterval){
    spawnSkySun();
    lastSkySunFrame = frameCount;
  }
  //win/lose conditions
  if (zombiesKilled == totalZombies){
    gameState = 2;
  } else if (reachedHouse){
    gameState = 3;
  }
  //win state
  } else if (gameState == 2){
    background(255);
    image(trophy, width/2, height/2 - 20);
    if (!riffPlayed){
      victoryRiff.play();
      riffPlayed = true;
      fontColour = 0;
    }
    
  //lose state
  } else if (gameState == 3){
    background(0);
    image(brain, width/2, height/2 - 20);
    image(loseScreen, width/2, height/2 - 90, 423, 351);
    fontColour = 255;
    
    if (!loseMusicPlayed){
      loseMusic.play();
      loseMusicPlayed = true;
    }
    //delayed "no" sound
    if (loseCountdown > 0){
      loseCountdown -= 1;
    } else if (!noPlayed){
      no.play();
      noPlayed = true;
    }
  }
  //common end screen ui
  
  if (gameState != 1){
    grassWalk.stop();
    
    //https://processing.org/reference/textFont_.html
    PFont dwarf;
    //https://fontsfree.net/dwarven-stonecraft-font-download.html
    dwarf = createFont("DWARVESC.ttf", 24);
    fill(fontColour);
    textSize(24);
    textAlign(CENTER);
    textFont(dwarf);
    //first use of text
    text("Press R to restart", width/2, height - 30);
    
  }
}

void drawUI(){
  
  PFont continuumB;
  
  continuumB = createFont("contb.ttf", 24);
  image(ui, width/2, height/2);
  textSize(24);
  textAlign(CENTER, CENTER);
  fill(0);
  textFont(continuumB);
  text(sunBank, 76, 96); //second use of text

}

void keyPressed(){
  //restart from win or lose screen
  if ((gameState == 2 || gameState == 3) && (key == 'r')){
    restartGame();
  }
}

void restartGame(){
  //return to state 1
  gameState = 1;
  reachedHouse = false;
  
  //resource reset
  sunBank = 50;
  plantingMode = false;
  shoveling = false;
  selectedPlantType = 0;
  
  //zombie wave reset
  zSpawn = 0;
  zombiesKilled = 0;
  firstZombie = true;
  secondZombie = false;
  thirdZombie = false;
  
  //clear lists
  suns.clear();
  peas.clear();
  zombies.clear();
  
  //clear plants off tiles
  for(int r = 0; r < rows; r++){
    for(int c = 0; c < cols; c++){
      tiles[r][c].plant = null;
    }
  }
  
  //reset music
  loseMusic.stop();
  no.stop();
  victoryRiff.stop();
  loseMusicPlayed = false;
  noPlayed = false;
  riffPlayed = false;
  loseCountdown = 120;
  
  //restart game music
  if (!grassWalk.isPlaying()){
    grassWalk.loop();
  }
}


void mousePressed(){
  
  if (gameState == 1){
    boolean clickedCard = false; //did you click seed?
    boolean clickedSun = false; //did you click sun?
    boolean clickedShovel = false; //did you click shovel?
    
    //sun clicking
    for (int i = suns.size() - 1; i >= 0; i--){
      SunDrop s = suns.get(i);
      float d = dist(mouseX, mouseY, s.pos.x, s.pos.y);
      if (d < 20){
        //collect sun if mouse is near
        sunBank += + s.value;
        s.gone = true;
        clickedSun = true;
        pickup.play();
      }
    }

    if (!clickedSun){
      clickedCard = false; //reset seed just in case
  
    //shovel hitbox and stuff
    if (mouseX >= 511 && mouseX <= 565 &&
        mouseY >= 15 && mouseY <= 64){
          clickedShovel = true;
          
      //shovel mode toggle.
      if (shoveling){
        shoveling = false;
      } else {
        shoveling = true;
        //turn off planting mode if shovel is selected.
        plantingMode = false;
        selectedPlantType = 0;
      }
    }
    
    //only handle seed packets if we did NOT click shovel
    if (!clickedShovel){
    
    //seed packet hitboxes
    
    //peashooter
    if (mouseX >= 151 && mouseX <= 241 && 
        mouseY >= 6 && mouseY <= 92){
        clickedCard = true;
    //if you click this square again, while already selected
    //"unselect" it
    if (plantingMode && selectedPlantType == 1) {
        plantingMode = false;
        selectedPlantType = 0;
    } else {
       //otherwise select as normal
        selectedPlantType = 1;
        plantingMode = true;
        shoveling = false; //turn off shovel if we choose to plant
    }
      //sunflower
    } else if (mouseX >= 265 && mouseX <= 348 && 
               mouseY >= 6 && mouseY <= 89){
      clickedCard = true;
    
    if (plantingMode && selectedPlantType == 2) {
        plantingMode = false;
        selectedPlantType = 0;
      } else {
        selectedPlantType = 2;
        plantingMode = true;
        shoveling = false;
      }
      //wallnut
    } else if (mouseX >= 375 && mouseX <= 446 &&
               mouseY >= 8 && mouseY <= 86){
      clickedCard = true;
    if (plantingMode && selectedPlantType == 3) {
        plantingMode = false;
        selectedPlantType = 0;
      } else {
        selectedPlantType = 3;
        plantingMode = true;
        shoveling = false;
      }
    }
    }
    }
  //interacting with tiles
  if (!clickedCard && !clickedSun && !clickedShovel) {
    
    //shovel mode = remove plant if there is one
    if (shoveling){
      for (int r = 0; r < rows; r++){
        for (int c = 0; c < cols; c++){
          Tile t = tiles[r][c];
          if (mouseX >= t.x1 && mouseX <= t.x2 &&
              mouseY >= t.y1 && mouseY <= t.y2){
                if (t.plant != null){
                  t.plant = null;
                  shoveled.play();
                }
              }
        }}
      //after one shovel turn it off 
      shoveling = false;
    //otherwise, if we're in planting mode with a selected seed...
    } else if (plantingMode && selectedPlantType != 0){
      for (int r = 0; r < rows; r++){
        for (int c = 0; c < cols; c++){
          Tile t = tiles[r][c];
          if (mouseX >= t.x1 && mouseX <= t.x2 
           && mouseY >= t.y1 && mouseY <= t.y2){
             if (t.plant == null){
               //cost depends on plant
                int cost = 0;
                if (selectedPlantType == 1){
                  cost = 100; //peashooter cost
                } else if (selectedPlantType == 2 || 
                           selectedPlantType == 3){
                  cost = 50; //sunflower and wallnut cost
                } 
                if (sunBank >= cost){
                  sunBank = sunBank - cost;
                  t.plant = new Plant(t, selectedPlantType);
                  planting.play(); 
                  //was playing when I couldn't afford a plant, fixed

                }
             }
           }
        }
      }
      //clicked not on a tile = not placed + exit planting mode
      //(removed if to make it always reset to 0 after planting)
        plantingMode = false;
        selectedPlantType = 0;
      
    } else {
      //click somewhere else while not in planting mode = just clear
      plantingMode = false;
      selectedPlantType = 0;
      shoveling = false;
    }
  }
  }
}
//selected seed packet overlay for visual clarity
void select(){
  if (selectedPlantType == 1 && plantingMode == true){
  image(peashooterSelected, width/2, height/2);  
  } else if (selectedPlantType == 2 && plantingMode == true){
  image(sunflowerSelected, width/2, height/2);
  } else if (selectedPlantType == 3 && plantingMode == true){
  image(wallnutSelected, width/2, height/2);
  }
}

void spawnSkySun(){
  SunDrop s = new SunDrop();
  
  //random x somewhere in the lawn
  s.pos.set(random(width*0.2, width*0.8), -20);
  
  //slow downward speed plus gravity
  s.vel.set(0, 0.5);
  s.acc.set(0, 0.08); //because I NEED to have accel
  
  s.value = 25;
  suns.add(s);
}

void spawnZombie(){
  float lane = random(1);
  float startY;
  int rowNumber;
  
  //pick one of 3 rows based on lane
  if (lane < 1.0/3.0){
    //top row
    rowNumber = 0;
    startY = (tiles[0][0].y1 + tiles[0][0].y2)/2.0;
  } else if (lane < 2.0/3.0){
    //middle row
    rowNumber = 1;
    startY = (tiles[1][0].y1 + tiles[1][0].y2)/2.0;
  } else {
    //bottom row
    rowNumber = 2;
    startY = (tiles[2][0].y1 + tiles[2][0].y2)/2.0;
  }
  
  //slight vertical offset so they don't fuse
  float jitter = random(-6, 6);
  float rowTop = tiles[rowNumber][0].y1;
  float rowBottom = tiles[rowNumber][0].y2;
  startY = constrain(startY + jitter, rowTop, rowBottom-5);
  
  Zombie z = new Zombie();
  
  //start just off the right edge on the "road"
  z.pos.set(width + 60, startY);
  //walk left
  z.vel.set(-0.4, 0);
  //tell the zombie which row its in for collisions
  z.row = rowNumber;
  
  zombies.add(z);
  
}
//simple progress bar for visuals on when you "win"
void progressBar(){
  float barWidth = 200;
  float barHeight = 20;
  float x = width - barWidth - 30;
  float y = height - barHeight - 5;
  
  //fraction of goal
  float progress = zombiesKilled / (float)totalZombies;
  if (progress > 1){
    progress = 1;
  }
  
  //background of bar
  noStroke();
  fill(#464646, 200);
  rect(x, y, barWidth, barHeight);
  //filled part of bar
  fill(#D61146);
  rect(x, y, barWidth * progress, barHeight);
  //outline 
  noFill();
  stroke(0);
  rect(x, y, barWidth, barHeight);
}
  
