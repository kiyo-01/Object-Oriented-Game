class Pea{
  PVector pos = new PVector(); 
  PVector vel = new PVector();
  int row, dmg; //which row it goes + dmg for easy balancing
  boolean gone; //off screen or on hit
  PImage pea; 
  
  Pea(){

    row = 0; //row is overridden when created by peashooter
    dmg = 20; 
    gone = false; 
    pea = loadImage("pea.png");

  }
  
  void update(){
    if (!gone){
      //if pea exists make it move forward
      pos.add(vel);
      
      //off the right side of the screen
      if (pos.x > width + 20){
        gone = true;
      } else {
        //collision with zombies in the same row
        for (int i = 0; i < zombies.size(); i += 1){
          Zombie z = zombies.get(i);
          if (!z.dead && z.row == row){
            //https://processing.org/reference/dist_.html
            float d = dist(pos.x, pos.y, z.pos.x - 10, z.pos.y);
            if (d < 20){
              //hit + pea gone
              z.hp -= dmg;
              gone = true;
              hit.play();
              //kill zombie if their hp = 0, count it
              if (z.hp <= 0){
                z.dead = true;
                zombiesKilled++; //drive up progress bar
              }
            }
          }
        }
      }
    }
  }
  
  void show(){
    if (!gone){
      //slightly offset for visuals
      image(pea, pos.x + 20, pos.y - 20);
    } 
}
}
