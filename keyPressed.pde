void keyPressed() {
  if (key=='t'){ //tricher
    if(NUM_LAB%2 == 0){  //car la sortie n'est pas la même si on est dans un lab paire ou impair
      iposX = LAB_SIZE.get(NUM_LAB)-1;  
      iposY = LAB_SIZE.get(NUM_LAB)-2;
      posX = iposX;
      posY = iposY;

      dirX = 1;
      dirY = 0;
      odirX = 1;
      odirY = 0;
      
      posX_momie = 1;
      posY_momie = 1;
      placerMomie();
    } else {
      iposX = 1;  
      iposY = 0;
      posX = iposX;
      posY = iposY;
      
      dirX = 0;
      dirY = -1;
      odirX = 1;
      odirY = 0;
      
      posX_momie = LAB_SIZE.get(NUM_LAB)-2;  
      posY_momie = LAB_SIZE.get(NUM_LAB)-2;
      placerMomie();
    }
  }
  
  if(key =='s') Shades = !Shades;
  
  if(inLab2){
    if (anim==0 && keyCode==UP){
      if(NUM_LAB%2 == 0 && posX+dirX == LAB_SIZE.get(NUM_LAB) && posY+dirY == LAB_SIZE.get(NUM_LAB)-2 && NUM_LAB < NB_LAB-1){  //car la sortie n'est pas la même si on est dans un lab paire ou impair
        // on a fini avec le lab, on a atteint le portail
        NUM_LAB++;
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
        
      } else if(NUM_LAB%2 == 1 && posX+dirX == 1 && posY+dirY == -1 && NUM_LAB < NB_LAB-1) {
        // on a fini avec le lab, on a atteint le portail
        NUM_LAB++;
        iposX = 1;  
        iposY = 1;
        
        posX = iposX;
        posY = iposY;
        
        dirX = 1;
        dirY = 0;
        odirX = 0;
        odirY = 1; 
        
        posX_momie = LAB_SIZE.get(NUM_LAB)-1;
        posY_momie = LAB_SIZE.get(NUM_LAB)-2;
      } else if((posX+dirX < 0 || posX+dirX >= LAB_SIZE.get(NUM_LAB) || posY+dirY < 0 || posY+dirY >= LAB_SIZE.get(NUM_LAB)) ||
      (ARRAY_labyrinthes.get(NUM_LAB)[posY+dirY][posX+dirX]!='#') ){
        // on avance normalement
        posX+=dirX; 
        posY+=dirY;
        anim=20;
        animT = true;
        animR = false;
        if(posX < 0 || posX >= LAB_SIZE.get(NUM_LAB) || posY < 0 || posY >= LAB_SIZE.get(NUM_LAB)){inLab2 = false;}  // si on est sorti du dernier lab
        
        // on decouvre les cases 
        decouvrir(posX, posY);
      }
    }
    
    if (anim==0 && keyCode==DOWN){
      if(NUM_LAB%2 == 0 && posX-dirX == LAB_SIZE.get(NUM_LAB) && posY-dirY == LAB_SIZE.get(NUM_LAB)-2 && NUM_LAB < NB_LAB-1){  //car la sortie n'est pas la même si on est dans un lab paire ou impair
        // on a fini avec le lab, on a atteint le portail
        NUM_LAB++;
        iposX = LAB_SIZE.get(NUM_LAB)-2;  
        iposY = LAB_SIZE.get(NUM_LAB)-2;
        
        posX = iposX;
        posY = iposY;
        
        dirX = -1;
        dirY = 0;
        odirX = 0;
        odirY = 1;
      } else if(NUM_LAB%2 == 1 && posX-dirX == 1 && posY-dirY == -1 && NUM_LAB < NB_LAB-1) {
        // on a fini avec le lab, on a atteint le portail
        NUM_LAB++;
        iposX = 1;  
        iposY = 1;
        
        posX = iposX;
        posY = iposY;
        
        dirX = 1;
        dirY = 0;
        odirX = 0;
        odirY = 1; 
      } else if((posX-dirX < 0 || posX-dirX >= LAB_SIZE.get(NUM_LAB) || posY-dirY < 0 || posY-dirY >= LAB_SIZE.get(NUM_LAB)) ||
      (ARRAY_labyrinthes.get(NUM_LAB)[posY-dirY][posX-dirX]!='#') ){
        // on recule normalement
        posX-=dirX; 
        posY-=dirY;
        if(posX < 0 || posX >= LAB_SIZE.get(NUM_LAB) || posY < 0 || posY >= LAB_SIZE.get(NUM_LAB)){inLab2 = false;}  // si on est sorti du dernier lab
        
        // on decouvre les cases 
        decouvrir(posX, posY);
      }
    }
    
    if (anim==0 && keyCode==LEFT){
      odirX = dirX;
      odirY = dirY;
      anim = 20;
      int tmp = dirX; 
      dirX=dirY; 
      dirY=-tmp;
      animT = false;
      animR = true;
    }
    
    if (anim==0 && keyCode==RIGHT){
      odirX = dirX;
      odirY = dirY;
      anim = 20;
      animT = false;
      animR = true;
      int tmp = dirX; 
      dirX=-dirY; 
      dirY=tmp;
    }
    
  }else{
    if (anim==0 && keyCode==UP){
      if((posX+dirX >= 0 && posX+dirX < LAB_SIZE.get(NUM_LAB) && posY+dirY >= 0 && posY+dirY < LAB_SIZE.get(NUM_LAB) && ARRAY_labyrinthes.get(NUM_LAB)[posY+dirY][posX+dirX]!='#')
      || (posX+dirX < 0 || posX+dirX >= LAB_SIZE.get(NUM_LAB) || posY+dirY < 0 || posY+dirY >= LAB_SIZE.get(NUM_LAB))){
        posX+=dirX; 
        posY+=dirY;
        anim=20;
        animT = true;
        animR = false;
        if(posX >= 0 && posX < LAB_SIZE.get(NUM_LAB) && posY >= 0 && posY < LAB_SIZE.get(NUM_LAB)){inLab2 = true;}
      }
    }
    
    if (anim==0 && keyCode==DOWN){
      if((posX-dirX >= 0 && posX-dirX < LAB_SIZE.get(NUM_LAB) && posY-dirY >= 0 && posY-dirY < LAB_SIZE.get(NUM_LAB) && ARRAY_labyrinthes.get(NUM_LAB)[posY-dirY][posX-dirX]!='#')
      || (posX-dirX < 0 || posX-dirX >= LAB_SIZE.get(NUM_LAB) || posY-dirY < 0 || posY-dirY >= LAB_SIZE.get(NUM_LAB))){
        posX-=dirX; 
        posY-=dirY;
        if(posX >= 0 && posX < LAB_SIZE.get(NUM_LAB) && posY >= 0 && posY < LAB_SIZE.get(NUM_LAB)){inLab2 = true;}
      }
    }
    
    if (anim==0 && keyCode==LEFT){
      odirX = dirX;
      odirY = dirY;
      anim = 20;
      int tmp = dirX; 
      dirX=dirY; 
      dirY=-tmp;
      animT = false;
      animR = true;
    }
    
    if (anim==0 && keyCode==RIGHT){
      odirX = dirX;
      odirY = dirY;
      anim = 20;
      animT = false;
      animR = true;
      int tmp = dirX; 
      dirX=-dirY; 
      dirY=tmp;
    }
    
  }
}
