class Pea{
  PVector pos = new PVector(); 
  PVector vel = new PVector();
  int row, dmg;
  int totalZombies = 20;
  boolean gone;
  PImage pea;

  
  
  
  Pea(){

    row = 0;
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
        int i;
        for (i = 0; i < zombies.size(); i += 1){
          Zombie z = zombies.get(i);
          if (!z.dead && z.row == row){
            //https://processing.org/reference/dist_.html
            float d = dist(pos.x, pos.y, z.pos.x, z.pos.y);
            if (d < 20){
              //hit 
              z.hp -= dmg;
              gone = true;
              hit.play();
              
              if (z.hp <= 0){
                z.dead = true;
                totalZombies -= 1;

              }
            }
          }
        }
      }
  
    }
  }
  
  void show(){
    if (!gone){
      image(pea, pos.x + 20, pos.y - 20);
      
    } 
}
}
