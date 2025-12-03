//testing animations 
PImage peaIdle[], flowerIdle[], zombieWalk[], zombieEat[];
PImage lawn, shovel, sun;
int peaFrame, flowerFrame, zombieFrame;
boolean noBlock = true, shoveling = false;





void setup(){

  size(960, 540);
  
  imageMode(CENTER);
  
  lawn = loadImage("lawn.png");
  shovel = loadImage("shovel.png");
  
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
  shoveling = !shoveling;
}
