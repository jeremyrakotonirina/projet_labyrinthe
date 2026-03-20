int wallW;
int wallH;
  
int anim = 0;
boolean animT=true;
boolean animR=false;

PImage  texture0;
PImage  portal_img;
PImage  textureSommet;

boolean Shades = true;
PShader sableShader;

void setup() { 
  pixelDensity(2);
  
  texture0 = loadImage("data/stones.jpg");
  portal_img = loadImage("data/portal.png");
  textureSommet = loadImage("data/sommet.jpg");
  
  sableShader = loadShader("sable_frag.glsl", "sable_vert.glsl");
  
  size(1000, 1000, P3D);
  surface.setResizable(true);   // pour faire varier la taille de la fenêtre comme on veut
  
  // Creation de tout ce qui est important pour les laby
  LAB_initialise();
  init_momie();
  
  // Creation de tout ce qui est important pour l'exterier
  sommet(wallW*2);
  
  // remettre NUM_LAB a l'etage que l'on veut
  NUM_LAB = 0;
}


void draw() {
  background(0,0,255);
  
  sphereDetail(6);  // pour les sphères de lumière
  
  if (anim>0) anim--;
  
  if(inLab2){
    pushMatrix();
    textSize(50);
    background(0);
    mape(NUM_LAB);
    fill(255, 255, 255);
    text("Laby : " + (NUM_LAB+1) + " / " + NB_LAB, width*2/3, height/14);
    popMatrix();
  }
  //placer la camera du joueur
  camera_joueur();
  
  // dessiner le laby  (il est important de le faire apres placer la camera)
  if(inLab2 && NUM_LAB != NB_LAB-1){
    draw_Lab_in(NUM_LAB);
    if(NUM_LAB != 0 && NUM_LAB != 1){
      placerMomie();
      deplacerMomie();
    }
  } else if(inLab2 && NUM_LAB == NB_LAB-1){
    dessinerDesert1();
    draw_Lab_in(NUM_LAB);
    placerMomie();
    deplacerMomie();
  } else {
    lights();
    dessinerDesert1();
    empilerPyramide();
  }
  
  CHECK();
}

void CHECK(){
  if(posX_momie < 0 || posX_momie > LAB_SIZE.get(NUM_LAB) || posY_momie < 0 || posY_momie > LAB_SIZE.get(NUM_LAB))
    throw new RuntimeException("Momie en dehors du laby");
    
  if(ARRAY_labyrinthes.get(NUM_LAB)[posY_momie][posX_momie] == '#' && (NUM_LAB % 2 != 1 || posX_momie != 2 ||posY_momie != 1) && (NUM_LAB % 2 != 0 || posX_momie != LAB_SIZE.get(NUM_LAB)-1 || posY_momie != LAB_SIZE.get(NUM_LAB)-2))
    throw new RuntimeException("Momie en dehors du laby");
}
