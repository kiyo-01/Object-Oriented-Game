class Plant{
  int type, row, col, hp, cd;
  float x, y;
  boolean dead;
  
  Plant(Tile tile, int plantType){
    type = plantType;
    row = tile.row;
    col = tile.col; 
    x = (tile.x1 + tile.x2) / 2;
    y = (tile.y1 + tile.y2) / 1.5;
    cooldown = 0;
    dead = false;
    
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
         if (type == typePeashooter){
           if (cd > 0){
             

  

  
  
  
  
  
  
  
}
