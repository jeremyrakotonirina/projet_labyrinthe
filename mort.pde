void mort(){
  if(NUM_LAB%2 == 1) {
    iposX = LAB_SIZE.get(NUM_LAB)-2;  
    iposY = LAB_SIZE.get(NUM_LAB)-2;
        
    posX = iposX;
    posY = iposY;
        
    dirX = -1;
    dirY = 0;
    odirX = 0;
    odirY = 1;
        
    posX_momie = 2;
    posY_momie = 1;
  }else{
    iposX = 1;  
    iposY = 1;
        
    posX = iposX;
    posY = iposY;
        
    dirX = 0;
    dirY = 1;
    odirX = 0;
    odirY = 1; 
        
    posX_momie = LAB_SIZE.get(NUM_LAB)-1;
    posY_momie = LAB_SIZE.get(NUM_LAB)-2;
  } 
}
