//entreeLab  = (1,0)  sortieLab = (lab.size,lab.size-2)
int iposX = 1;  
int iposY = 1;

int posX = iposX;
int posY = iposY;

int dirX = 0;
int dirY = 1;
int odirX = 0;
int odirY = 1;

boolean inLab2 = true;
boolean inLab = true;

void camera_joueur(){
  stroke(0);
  perspective(2*PI/3, float(width)/float(height), 1, 10000);
  if (animT)
    camera((posX-dirX*anim/20.0)*wallW,      (posY-dirY*anim/20.0)*wallH,      -15+2*sin(anim*PI/5.0), 
           (posX-dirX*anim/20.0+dirX)*wallW, (posY-dirY*anim/20.0+dirY)*wallH, -15+4*sin(anim*PI/5.0), 0, 0, -1);
  else if (animR)
    camera(posX*wallW, posY*wallH, -15, 
            (posX+(odirX*anim+dirX*(20-anim))/20.0)*wallW, (posY+(odirY*anim+dirY*(20-anim))/20.0)*wallH, -15-5*sin(anim*PI/20.0), 0, 0, -1);
  else {
    camera(posX*wallW, posY*wallH, -15, 
           (posX+dirX)*wallW, (posY+dirY)*wallH, -15, 0, 0, -1);
  }
  lightFalloff(0.0, 0.01, 0.0001);
  pointLight(255, 240, 180, posX*wallW, posY*wallH, 15);   //changement de parametres pour faire plus naturel
}
