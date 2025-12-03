//testing animations 
PImage peaIdle[], flowerIdle[], zombieWalk[], zombieEat[];
PImage lawn, shovel, sun;
int peaFrame, flowerFrame, zombieFrame;
boolean noBlock = true, shoveling = false;



int rows = 3, cols = 7;
Tile[][] tiles = new Tile[rows][cols];

int gameState = 1; //1 = gameplay, 2 = win, 3 = loss
int typePeashooter = 1;
int typeSunflower = 2;
int typeWallnut = 3;

void setup(){

  size(960, 540);
  
  imageMode(CENTER);
  
  lawn = loadImage("lawn.png");
  shovel = loadImage("shovel.png");
  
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
  
  
  
  
  
  peaIdle = new PImage[4];
  for (int i = 0; i < peaIdle.length; i++){
    peaIdle[i] = loadImage("peashooter" + (i + 1) + ".png");
  }
  flowerIdle = new PImage[4];
  for (int i = 0; i < flowerIdle.length; i++){
    flowerIdle[i] = loadImage("sunflower" + (i + 1) + ".png");
  }
  zombieWalk = new PImage[2];
  for (int i = 0; i < zombieWalk.length; i++){
    zombieWalk[i] = loadImage("zombieWalk" + (i + 1) + ".png");
  }
  zombieEat = new PImage[2];
  for (int i = 0; i < zombieEat.length; i++){
    zombieEat[i] = loadImage("zombieEat" + (i + 1) + ".png");
}
}

void draw(){

  image(lawn, width/2, height/2);
  
  if (!shoveling){
    image(shovel, width/2, height/2);
  }
  if (frameCount % 20 == 0){
    peaFrame = (peaFrame + 1) % peaIdle.length;
    flowerFrame = (flowerFrame + 1) % flowerIdle.length;
  }
  if (frameCount % 50 == 0){
    zombieFrame = (zombieFrame + 1) % zombieWalk.length;
  }
  
  image(peaIdle[peaFrame], width/2, height/2, 180, 180);
  image(flowerIdle[flowerFrame], 100, height/2, 180, 180);
  
  if (noBlock){
    image(zombieWalk[zombieFrame], 700, height/2, 195, 270);
  } else {
    image(zombieEat[zombieFrame], 700, height/2, 195, 270);
  }
}

void keyPressed(){
  noBlock = !noBlock;
}

void mousePressed(){
  // find which tile was clicked
  Tile clicked = null;
  
  
  
  println("x " + mouseX + ", y " + mouseY);
}
