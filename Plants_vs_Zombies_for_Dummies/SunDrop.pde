class SunDrop{
  PVector pos, vel, acc;
  PImage sun;
  float targetY = random(270, 540);
  int value, life;
  boolean gone;
  
  SunDrop(){
    PVector pos = new PVector();
    PVector vel = new PVector();
    PVector acc = new PVector();
    
    sun = loadImage("sun.png");
    
    value = 25;
    life = 0;
    gone = false;
  }
  
void update(){
  if (!gone){
    vel.add(acc);
    pos.add(vel);
    
    //hit landing point?
    if (pos.y >= targetY){
      pos.y = targetY;
      vel.y = 0;
      acc.y = 0;
      
      life += 1;
      //sit for a while, then disappear if not clicked (to stop crowding)
      if (life > 600){
        gone = true;
      }
    }
  }
}

void show(){
  if (!gone){
    imageMode(CENTER);
    image(sun, pos.x, pos.y);
  }
}


}
