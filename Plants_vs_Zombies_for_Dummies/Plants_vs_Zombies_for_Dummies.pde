//testing animations 
PImage peaIdle[], flowerIdle[];
int peaFrame, flowerFrame;



void setup(){

  size(960, 540);
  
  imageMode(CENTER);
  peaIdle = new PImage[4];
  for (int i = 0; i < peaIdle.length; i++){
    peaIdle[i] = loadImage("peashooter" + (i + 1) + ".png");
  }
  flowerIdle = new PImage[4];
  for (int i = 0; i < flowerIdle.length; i++){
    flowerIdle[i] = loadImage("sunflower" + (i + 1) + ".png");
  }
}

void draw(){
   background(255);
   
  if (frameCount % 20 == 0){
    peaFrame = (peaFrame + 1) % peaIdle.length;
    flowerFrame = (flowerFrame + 1) % flowerIdle.length;
  }
  
  image(peaIdle[peaFrame], width/2, height/2);
  image(flowerIdle[flowerFrame], 100, height/2);
}
