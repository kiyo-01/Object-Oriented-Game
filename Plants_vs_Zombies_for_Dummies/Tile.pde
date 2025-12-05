class Tile{
  int row, col; 
  float x1, y1, x2, y2; //"box" for each tile
  Plant plant; //plant currently in tile (or null)
  
  Tile(float tx1, float ty1, float tx2, float ty2, int r, int c){
    x1 = tx1;
    y1 = ty1;
    x2 = tx2; 
    y2 = ty2;
    row = r;
    col = c;
    plant = null; //nothing is here yet
    //SORRY IF I CANT USE NULL PLEASE MESSAGE ME
  }
}
