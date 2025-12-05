class Plant{
  int type, row, col, hp, cd; //what plant + what tile is it on?
  float x, y; //center of tile
  boolean dead;
  PImage peashooterIdle[], sunflowerIdle[], wallnutIdle, 
         wallnutHurt, wallnutDamaged;
  PImage peashooterSelected, sunflowerSelected, wallnutSelected;
  int peashooterFrame, sunflowerFrame;

  
  Plant(Tile tile, int plantType){
    type = plantType;
    row = tile.row;
    col = tile.col; 
    //center of tile
    x = (tile.x1 + tile.x2) / 2;
    y = (tile.y1 + tile.y2) / 2; //reverted, I am stupid
    cd = 120; //initial cooldown in frames before first action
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

    //set hp based on type
    if (type == 1 || type == 2){
      hp = 100; //peashooter and sunflower
    } else if (type == 3){
      hp = 4000; //wallnut
    }
  }
  
  void update(){
     if (!dead){
       if (hp <= 0){
         //mark plant as dead (null logic on zombie side)
         dead = true;
       } else {
         //frame tracker
         if (frameCount % 30 == 0){
         peashooterFrame = (peashooterFrame + 1) % peashooterIdle.length;
         sunflowerFrame = (sunflowerFrame + 1) % sunflowerIdle.length;
         }
         //if you clicked on peashooter seed and then a tile...
         if (type == 1){
           if (cd > 0){
             cd = cd - 1; //shooting countdown
           } else {
           //pea shooting 
           boolean zombieAhead = false;
           //is there a zombie?
           for (int i = 0; i < zombies.size(); i += 1){
             Zombie z = zombies.get(i);
             if (!z.dead && z.row == row && z.pos.x > x){
               zombieAhead = true;
             }
           }
           //if yes, shoot on sight
           if (zombieAhead){
             Pea p = new Pea();
             //start just to the right of the peashooter (at its moutH)
             p.pos.set(x + 15, y);
             //pea speed;
             p.vel.set(4,0);
             p.row = row;
             //add to global arraylist
             peas.add(p);
             
             //to honor peashooter's 1.425 sec shoot speed
             cd = 86;
           }
           }
         
         //if you clicked on sunflower seed and then a tile...
         } else if (type == 2){
           if (cd > 0){ 
             cd = cd - 1; //cooldown to sundrop
           } else {
           //sundrop
           SunDrop s = new SunDrop();
           //start at sunflower's location
           s.pos.set(x, y);
           //small hop upwards
           s.vel.set(0, -2);
           //gravity pulling it down
           s.acc.set(0, 0.08);
           //where it will land (right at the feet of the flower)
           s.targetY = y + 30;
           //add to global arraylsit
           suns.add(s);
           //wait x amount of frames before next sun
           //sunflower in the og is 24 secs per sun
           //for this, it'll be 20 secs to make up for shorter lawn
           cd = 1200;  
           }
         } 
         }
     }
    }
 
  void show(){
    imageMode(CENTER);
    if (type == 1){
      image(peashooterIdle[peashooterFrame], x, y, 150, 150);
    } else if (type == 2){
      image(sunflowerIdle[sunflowerFrame], x, y, 150, 150);
    } else if (type == 3 && hp >= 2600){
      image(wallnutIdle, x, y, 150, 150);
    } else if (type == 3 && hp <= 2600 && hp >= 1300){
      image(wallnutHurt, x, y, 150, 150);
    } else if (type == 3 && hp <= 1300){
      image(wallnutDamaged, x, y, 150, 150);
    }   
  }
}
