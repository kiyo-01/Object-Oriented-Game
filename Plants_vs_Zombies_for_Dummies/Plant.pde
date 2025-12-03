class Plant{
  int type, row, col, hp, cd;
  float x, y;
  boolean dead;
  PImage peashooterIdle[], sunflowerIdle[], wallnutIdle, 
         wallnutHurt, wallnutDamaged;
  PImage peashooterSelected, sunflowerSelected, wallnutSelected;
  int peashooterFrame, sunflowerFrame;

  
  Plant(Tile tile, int plantType){
    type = plantType;
    row = tile.row;
    col = tile.col; 
    x = (tile.x1 + tile.x2) / 2;
    y = (tile.y1 + tile.y2) / 2; //reverted, I am stupid
    cd = 0;
    dead = false;
    
  peashooterIdle = new PImage[4];
  for (int i = 0; i < peashooterIdle.length; i++){
    peashooterIdle[i] = loadImage("peashooter" + (i + 1) + ".png");
  }
  sunflowerIdle = new PImage[4];
  for (int i = 0; i < sunflowerIdle.length; i++){
    sunflowerIdle[i] = loadImage("sunflower" + (i + 1) + ".png");
  }
  
  wallnutIdle = loadImage("walnut1.png");
  wallnutHurt = loadImage("walnut2.png");
  wallnutDamaged = loadImage("walnut3.png");

    
    if (type == 1){
      hp = 100;
    } else if (type == 2){
      hp = 100;
    } else if (type == 3){
      hp = 900;
    }
  }
  
  void update(){
     if (!dead){
       if (hp <= 0){
         dead = true;
       } else {
         //frame tracker
         if (frameCount % 20 == 0){
         peashooterFrame = (peashooterFrame + 1) % peashooterIdle.length;
         sunflowerFrame = (sunflowerFrame + 1) % sunflowerIdle.length;
         }
         
         if (type == 1){
           if (cd > 0){
             cd = cd - 1;
           } else {
           //pea shooting 
           float shibal = 1;
           }
         } else if (type == 2){
           if (cd > 0){ 
             cd = cd - 1;
           } else {
           //sundrop
           float shibal = 2;
           }
         } else if (type == 3){
         }
     }
    }
  }
  void show(){
    imageMode(CENTER);
    if (type == 1){
      image(peashooterIdle[peashooterFrame], x, y, 180, 180);
    } else if (type == 2){
      image(sunflowerIdle[sunflowerFrame], x, y, 180, 180);
    } else if (type == 3){
      image(wallnutIdle, x, y, 180, 180);
    }
  }
  

}
