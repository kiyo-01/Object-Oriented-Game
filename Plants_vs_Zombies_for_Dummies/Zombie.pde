class Zombie{
  PVector pos = new PVector();
  PVector vel = new PVector();
  int row, hp, zombieFrame;
  boolean dead, reachedHouse, eating = false;
  PImage zombieWalk[], zombieEat[];
 
  Zombie(){
    hp = 160;
    dead = false;
    reachedHouse = false;
    
    zombieWalk = new PImage[2];
    for (int i = 0; i < zombieWalk.length; i++){
      zombieWalk[i] = loadImage("zombieWalk" + (i + 1) + ".png");
    }
    zombieEat = new PImage[2];
    for (int i = 0; i < zombieEat.length; i++){
      zombieEat[i] = loadImage("zombieEat" + (i + 1) + ".png");
    }
  }
  
  void update(){
    if (!dead){
    
    boolean ediblePlant = false;
    int c;
    
    //look for plant in this row to eat
    for (c = 0; c < cols; c += 1){
      Tile t = tiles[row][c];
      if (t.plant != null && !t.plant.dead){
        Plant p = t.plant;
        float d = pos.x - p.x;
        
        //zombie overlapping / right next to plant
        if (d > -20 && d < 40){
          ediblePlant = true;
          
          //eat the plant
          p.hp -= 2;
          if (!yummy.isPlaying()){
          yummy.play();
          }
          if (p.hp <= 0){
            p.dead = true;
            t.plant = null;
          }
        }
      }
    }
    
    if (ediblePlant){
      eating = true;

    } else { 
      eating = false;
      //no plant in range to eat, keep moving
      pos.add(vel);
      if (pos.x < 0){
        reachedHouse = true;
      }
    }
    
 
    if (hp <= 0){
      dead = true;
    }
 
    
    //animation counter
     if (frameCount % 50 == 0){
    zombieFrame = (zombieFrame + 1) % zombieWalk.length;
  }
    
    }
  }
    
    void show(){
      if (!dead){
        imageMode(CENTER);
        if (eating){
          image(zombieEat[zombieFrame], pos.x, pos.y - 30, 130, 180);
        } else {
          image(zombieWalk[zombieFrame], pos.x, pos.y - 30, 130, 180);
        }
      }
    }
}
