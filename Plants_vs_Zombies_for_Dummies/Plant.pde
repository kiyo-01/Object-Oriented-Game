class Plant{
  int type, row, col, hp, cd;
  float x, y;
  boolean dead;
  PImage peashooterIdle[], sunflowerIdle[], wallnutIdle, wallnutHurt, wallnutDamaged;
  int peashooterFrame, sunflowerFrame;
  int typePeashooter = 1;
  int typeSunflower = 2;
  int typeWallnut = 3;
  
  Plant(Tile tile, int plantType){
    type = plantType;
    row = tile.row;
    col = tile.col; 
    x = (tile.x1 + tile.x2) / 2;
    y = (tile.y1 + tile.y2) / 1.5;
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
  wallnutDamaged = loadImage("wallnut3.png");
    
    if (type == typePeashooter){
      hp = 100;
    } else if (type == typeSunflower){
      hp = 100;
    } else if (type == typeWallnut){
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
         
         if (type == typePeashooter){
           if (cd > 0){
             cd = cd - 1;
           } else {
           //pea shooting 
           float shibal = 1;
           }
         } else if (type == typeSunflower){
           if (cd > 0){ 
             cd = cd - 1;
           } else {
           //sundrop
           float shibal = 2;
           }
         } else if (type == typeWallnut){
         }
     }
    }
  }
  void show(){
    imageMode(CENTER);
    if (type == typePeashooter){
      image(peashooterIdle[peashooterFrame], x, y, 180, 180);
    } else if (type == typeSunflower){
      image(sunflowerIdle[sunflowerFrame], x, y, 180, 180);
    } else if (type == typeWallnut){
      image(wallnutIdle, x, y, 180, 180);
    }

  
  
  
  
  
  
  }
}
