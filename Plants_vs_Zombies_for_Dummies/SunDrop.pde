class SunDrop{
  PVector pos, vel, acc;
  PImage sun;
  float targetY = random(270, 480); //where sky suns stop falling
  int value, life; //sun value and how long it sits on the ground
  boolean gone; //remove from list if true
  
  SunDrop(){
    pos = new PVector();
    vel = new PVector();
    acc = new PVector();
    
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
