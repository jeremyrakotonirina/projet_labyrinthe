//Object[] create_lab()      //
//void afficher_lab(int LAB_i)  // affiche le laby au terminal
//PShape[] construit_lab(int NUM_LAB) //renvoi un tab contenant les PShape du labyrinthe, les sols et plafonds et les portails
//void mape(float wallW, float wallH)  // dessine la mape
//void draw_Lab_in(int NUM_LAB)  //dessine l'etage du laby ou on est (NUM_LAB)
//LAB_initialise()   // initialise le tout pour les lab

int NB_LAB = 10;
int NUM_LAB = 0;
int WALLD = 1;

ArrayList<char[][]> ARRAY_labyrinthes;
ArrayList<char[][][]> ARRAY_sides;
ArrayList<boolean[][]> zones_decouvertes;



ArrayList<Integer> LAB_SIZE;
ArrayList<PShape> Labys;
ArrayList<PShape> Ceilings0;  // le plafond des non-murs
ArrayList<PShape> Ceilings1;  // le plafond des murs
ArrayList<PShape> Portals;

Object[] create_lab(){
  Object[] rep = new Object[2];   // type Object car on a un tab 2D et un 3D
  char labyrinthe [][] = new char[LAB_SIZE.get(NUM_LAB)][LAB_SIZE.get(NUM_LAB)];
  char sides [][][] = new char[LAB_SIZE.get(NUM_LAB)][LAB_SIZE.get(NUM_LAB)][4];
  //on construit le labirynthe
  int todig = 0;
  for (int j=0; j<LAB_SIZE.get(NUM_LAB); j++) {
    for (int i=0; i<LAB_SIZE.get(NUM_LAB); i++) {
      sides[j][i][0] = 0;
      sides[j][i][1] = 0;
      sides[j][i][2] = 0;
      sides[j][i][3] = 0;
      if (j%2==1 && i%2==1) {
        labyrinthe[j][i] = '.';
        todig ++;
      } else
        labyrinthe[j][i] = '#';
    }
  }
  int gx = 1;
  int gy = 1;
  while (todig>0 ) {
    int oldgx = gx;
    int oldgy = gy;
    int alea = floor(random(0, 4)); // selon un tirage aleatoire
    if      (alea==0 && gx>1)          gx -= 2; // le fantome va a gauche
    else if (alea==1 && gy>1)          gy -= 2; // le fantome va en haut
    else if (alea==2 && gx<LAB_SIZE.get(NUM_LAB)-2) gx += 2; // .. va a droite
    else if (alea==3 && gy<LAB_SIZE.get(NUM_LAB)-2) gy += 2; // .. va en bas

    if (labyrinthe[gy][gx] == '.') {
      todig--;
      labyrinthe[gy][gx] = ' ';
      labyrinthe[(gy+oldgy)/2][(gx+oldgx)/2] = ' ';
    }
  }

  labyrinthe[0][1]                   = ' '; // entree
  labyrinthe[LAB_SIZE.get(NUM_LAB)-2][LAB_SIZE.get(NUM_LAB)-1] = ' '; // sortie

  for (int j=1; j<LAB_SIZE.get(NUM_LAB)-1; j++) {
    for (int i=1; i<LAB_SIZE.get(NUM_LAB)-1; i++) {
      if (labyrinthe[j][i]==' ') {
        if (labyrinthe[j-1][i]=='#' && labyrinthe[j+1][i]==' ' &&
          labyrinthe[j][i-1]=='#' && labyrinthe[j][i+1]=='#')
          sides[j-1][i][0] = 1;// c'est un bout de couloir vers le haut 
        if (labyrinthe[j-1][i]==' ' && labyrinthe[j+1][i]=='#' &&
          labyrinthe[j][i-1]=='#' && labyrinthe[j][i+1]=='#')
          sides[j+1][i][3] = 1;// c'est un bout de couloir vers le bas 
        if (labyrinthe[j-1][i]=='#' && labyrinthe[j+1][i]=='#' &&
          labyrinthe[j][i-1]==' ' && labyrinthe[j][i+1]=='#')
          sides[j][i+1][1] = 1;// c'est un bout de couloir vers la droite
        if (labyrinthe[j-1][i]=='#' && labyrinthe[j+1][i]=='#' &&
          labyrinthe[j][i-1]=='#' && labyrinthe[j][i+1]==' ')
          sides[j][i-1][2] = 1;// c'est un bout de couloir vers la gauche
      }
    }
  }
  rep[0] = labyrinthe;
  rep[1] = sides;
  return rep;
}

void afficher_lab(int LAB_i){
  // un affichage texte pour vous aider a visualiser le labyrinthe en 2D
  for (int j=0; j<LAB_SIZE.get(LAB_i); j++) {
    for (int i=0; i<LAB_SIZE.get(LAB_i); i++) {
      print(ARRAY_labyrinthes.get(LAB_i)[j][i]);
    }
    println("");
  }
  println("finLAB");
}

PShape[] construit_lab(int NUM_LAB){
  PShape laby;
  PShape ceiling0;  // le plafond
  PShape ceiling1;  // le sol ou l'inverse
  PShape portal;
  ceiling0 = createShape();
  ceiling1 = createShape();
  
  ceiling1.beginShape(QUADS);
  ceiling0.beginShape(QUADS);
  
  laby = createShape();
  laby.beginShape(QUADS);
  laby.texture(texture0);
  laby.noStroke();
  
  portal = createShape();
  portal.beginShape(QUADS);
  portal.texture(portal_img);
  
  for (int j=0; j<LAB_SIZE.get(NUM_LAB); j++) {
    for (int i=0; i<LAB_SIZE.get(NUM_LAB); i++) {
      
      if (ARRAY_labyrinthes.get(NUM_LAB)[j][i]=='#') {      // si on est sur un mur
      
        //front du mur
        if (j==0 || ARRAY_labyrinthes.get(NUM_LAB)[j-1][i]==' ') {
          laby.normal(0, -1, 0);
          for (int k=0; k<WALLD; k++)
            for (int l=-WALLD; l<WALLD; l++) {
              laby.vertex(i*wallW-wallW/2+(k+0)*wallW/WALLD, j*wallH-wallH/2, (l+0)*50/WALLD, k/(float)WALLD*texture0.width, (0.5+l/2.0/WALLD)*texture0.height);
              
              laby.vertex(i*wallW-wallW/2+(k+1)*wallW/WALLD, j*wallH-wallH/2, (l+0)*50/WALLD, (k+1)/(float)WALLD*texture0.width, (0.5+l/2.0/WALLD)*texture0.height);
              
              laby.vertex(i*wallW-wallW/2+(k+1)*wallW/WALLD, j*wallH-wallH/2, (l+1)*50/WALLD, (k+1)/(float)WALLD*texture0.width, (0.5+(l+1)/2.0/WALLD)*texture0.height);
              
              laby.vertex(i*wallW-wallW/2+(k+0)*wallW/WALLD, j*wallH-wallH/2, (l+1)*50/WALLD, k/(float)WALLD*texture0.width, (0.5+(l+1)/2.0/WALLD)*texture0.height);
            }
        }

        // l'arrière du mur
        if (j==LAB_SIZE.get(NUM_LAB)-1 || ARRAY_labyrinthes.get(NUM_LAB)[j+1][i]==' ') {
          laby.normal(0, 1, 0);
          for (int k=0; k<WALLD; k++)
            for (int l=-WALLD; l<WALLD; l++) {
              laby.vertex(i*wallW-wallW/2+(k+0)*wallW/WALLD, j*wallH+wallH/2, (l+1)*50/WALLD, (k+0)/(float)WALLD*texture0.width, (0.5+(l+1)/2.0/WALLD)*texture0.height);
              laby.vertex(i*wallW-wallW/2+(k+1)*wallW/WALLD, j*wallH+wallH/2, (l+1)*50/WALLD, (k+1)/(float)WALLD*texture0.width, (0.5+(l+1)/2.0/WALLD)*texture0.height);
              laby.vertex(i*wallW-wallW/2+(k+1)*wallW/WALLD, j*wallH+wallH/2, (l+0)*50/WALLD, (k+1)/(float)WALLD*texture0.width, (0.5+(l+0)/2.0/WALLD)*texture0.height);
              laby.vertex(i*wallW-wallW/2+(k+0)*wallW/WALLD, j*wallH+wallH/2, (l+0)*50/WALLD, (k+0)/(float)WALLD*texture0.width, (0.5+(l+0)/2.0/WALLD)*texture0.height);
            }
        }

        // cote droit du mur
        if (i==0 || ARRAY_labyrinthes.get(NUM_LAB)[j][i-1]==' ') {
          laby.normal(-1, 0, 0);
          for (int k=0; k<WALLD; k++)
            for (int l=-WALLD; l<WALLD; l++) {
              laby.vertex(i*wallW-wallW/2, j*wallH-wallH/2+(k+0)*wallW/WALLD, (l+1)*50/WALLD, (k+0)/(float)WALLD*texture0.width, (0.5+(l+1)/2.0/WALLD)*texture0.height);
              laby.vertex(i*wallW-wallW/2, j*wallH-wallH/2+(k+1)*wallW/WALLD, (l+1)*50/WALLD, (k+1)/(float)WALLD*texture0.width, (0.5+(l+1)/2.0/WALLD)*texture0.height);
              laby.vertex(i*wallW-wallW/2, j*wallH-wallH/2+(k+1)*wallW/WALLD, (l+0)*50/WALLD, (k+1)/(float)WALLD*texture0.width, (0.5+(l+0)/2.0/WALLD)*texture0.height);
              laby.vertex(i*wallW-wallW/2, j*wallH-wallH/2+(k+0)*wallW/WALLD, (l+0)*50/WALLD, (k+0)/(float)WALLD*texture0.width, (0.5+(l+0)/2.0/WALLD)*texture0.height);
            }
        }

        // cote gauche du mur
        if (i==LAB_SIZE.get(NUM_LAB)-1 || ARRAY_labyrinthes.get(NUM_LAB)[j][i+1]==' ') {
          laby.normal(1, 0, 0);
          for (int k=0; k<WALLD; k++)
            for (int l=-WALLD; l<WALLD; l++) {
              laby.vertex(i*wallW+wallW/2, j*wallH-wallH/2+(k+0)*wallW/WALLD, (l+0)*50/WALLD, (k+0)/(float)WALLD*texture0.width, (0.5+(l+0)/2.0/WALLD)*texture0.height);
              laby.vertex(i*wallW+wallW/2, j*wallH-wallH/2+(k+1)*wallW/WALLD, (l+0)*50/WALLD, (k+1)/(float)WALLD*texture0.width, (0.5+(l+0)/2.0/WALLD)*texture0.height);
              laby.vertex(i*wallW+wallW/2, j*wallH-wallH/2+(k+1)*wallW/WALLD, (l+1)*50/WALLD, (k+1)/(float)WALLD*texture0.width, (0.5+(l+1)/2.0/WALLD)*texture0.height);
              laby.vertex(i*wallW+wallW/2, j*wallH-wallH/2+(k+0)*wallW/WALLD, (l+1)*50/WALLD, (k+0)/(float)WALLD*texture0.width, (0.5+(l+1)/2.0/WALLD)*texture0.height);
            }
        }
        
        // le plafond du mur
        ceiling1.fill(32, 255, 0);
        ceiling1.vertex(i*wallW-wallW/2, j*wallH-wallH/2, 50);
        ceiling1.vertex(i*wallW+wallW/2, j*wallH-wallH/2, 50);
        ceiling1.vertex(i*wallW+wallW/2, j*wallH+wallH/2, 50);
        ceiling1.vertex(i*wallW-wallW/2, j*wallH+wallH/2, 50); 
        
      }else{           // si on est pas dans un mur
      
        if(j == LAB_SIZE.get(NUM_LAB)-2 && i == LAB_SIZE.get(NUM_LAB)-1 && NUM_LAB % 2 == 0 && NUM_LAB != NB_LAB-1){  //sortie cote gauche du mur
          
          portal.normal(1, 0, 0);
          laby.normal(1, 0, 0);
          for (int k=0; k<WALLD; k++)
            for (int l=-WALLD; l<WALLD; l++) {
              portal.vertex(i*wallW+wallW/2-5, j*wallH-wallH/2+(k+0)*wallW/WALLD, (l+0)*50/WALLD, (k+0)/(float)WALLD*portal_img.width, (0.5+(l+0)/2.0/WALLD)*portal_img.height);
              portal.vertex(i*wallW+wallW/2-5, j*wallH-wallH/2+(k+1)*wallW/WALLD, (l+0)*50/WALLD, (k+1)/(float)WALLD*portal_img.width, (0.5+(l+0)/2.0/WALLD)*portal_img.height);
              portal.vertex(i*wallW+wallW/2-5, j*wallH-wallH/2+(k+1)*wallW/WALLD, (l+1)*50/WALLD, (k+1)/(float)WALLD*portal_img.width, (0.5+(l+1)/2.0/WALLD)*portal_img.height);
              portal.vertex(i*wallW+wallW/2-5, j*wallH-wallH/2+(k+0)*wallW/WALLD, (l+1)*50/WALLD, (k+0)/(float)WALLD*portal_img.width, (0.5+(l+1)/2.0/WALLD)*portal_img.height);
              
              laby.vertex(i*wallW+wallW/2, j*wallH-wallH/2+(k+0)*wallW/WALLD, (l+0)*50/WALLD, (k+0)/(float)WALLD*texture0.width, (0.5+(l+0)/2.0/WALLD)*texture0.height);
              laby.vertex(i*wallW+wallW/2, j*wallH-wallH/2+(k+1)*wallW/WALLD, (l+0)*50/WALLD, (k+1)/(float)WALLD*texture0.width, (0.5+(l+0)/2.0/WALLD)*texture0.height);
              laby.vertex(i*wallW+wallW/2, j*wallH-wallH/2+(k+1)*wallW/WALLD, (l+1)*50/WALLD, (k+1)/(float)WALLD*texture0.width, (0.5+(l+1)/2.0/WALLD)*texture0.height);
              laby.vertex(i*wallW+wallW/2, j*wallH-wallH/2+(k+0)*wallW/WALLD, (l+1)*50/WALLD, (k+0)/(float)WALLD*texture0.width, (0.5+(l+1)/2.0/WALLD)*texture0.height);
            }
          
        }else if(j == 0 && i == 1 && NUM_LAB % 2 == 1 && NUM_LAB != NB_LAB-1){   //sortie coté arriere du mur
          
          //le portal
          portal.normal(0, -1, 0);
          laby.normal(0, -1, 0);
          for (int k=0; k<WALLD; k++){
            for (int l=-WALLD; l<WALLD; l++) {
              portal.vertex(i*wallW-wallW/2+(k+0)*wallW/WALLD, j*wallH-wallH/2+5, (l+0)*50/WALLD, k/(float)WALLD*portal_img.width, (0.5+l/2.0/WALLD)*portal_img.height);
              portal.vertex(i*wallW-wallW/2+(k+1)*wallW/WALLD, j*wallH-wallH/2+5, (l+0)*50/WALLD, (k+1)/(float)WALLD*portal_img.width, (0.5+l/2.0/WALLD)*portal_img.height);
              portal.vertex(i*wallW-wallW/2+(k+1)*wallW/WALLD, j*wallH-wallH/2+5, (l+1)*50/WALLD, (k+1)/(float)WALLD*portal_img.width, (0.5+(l+1)/2.0/WALLD)*portal_img.height);
              portal.vertex(i*wallW-wallW/2+(k+0)*wallW/WALLD, j*wallH-wallH/2+5, (l+1)*50/WALLD, k/(float)WALLD*portal_img.width, (0.5+(l+1)/2.0/WALLD)*portal_img.height);
              
              laby.vertex(i*wallW-wallW/2+(k+0)*wallW/WALLD, j*wallH-wallH/2, (l+0)*50/WALLD, k/(float)WALLD*texture0.width, (0.5+l/2.0/WALLD)*texture0.height);
              laby.vertex(i*wallW-wallW/2+(k+1)*wallW/WALLD, j*wallH-wallH/2, (l+0)*50/WALLD, (k+1)/(float)WALLD*texture0.width, (0.5+l/2.0/WALLD)*texture0.height);
              laby.vertex(i*wallW-wallW/2+(k+1)*wallW/WALLD, j*wallH-wallH/2, (l+1)*50/WALLD, (k+1)/(float)WALLD*texture0.width, (0.5+(l+1)/2.0/WALLD)*texture0.height);
              laby.vertex(i*wallW-wallW/2+(k+0)*wallW/WALLD, j*wallH-wallH/2, (l+1)*50/WALLD, k/(float)WALLD*texture0.width, (0.5+(l+1)/2.0/WALLD)*texture0.height);

            }
          }
        }  
          
        //le sol
        laby.fill(192);
        laby.vertex(i*wallW-wallW/2, j*wallH-wallH/2, -50, 0, 0);
        laby.vertex(i*wallW+wallW/2, j*wallH-wallH/2, -50, 0, 1);
        laby.vertex(i*wallW+wallW/2, j*wallH+wallH/2, -50, 1, 1);
        laby.vertex(i*wallW-wallW/2, j*wallH+wallH/2, -50, 1, 0);
          
        //le plafond
        ceiling0.fill(32);
        ceiling0.vertex(i*wallW-wallW/2, j*wallH-wallH/2, 50);
        ceiling0.vertex(i*wallW+wallW/2, j*wallH-wallH/2, 50);
        ceiling0.vertex(i*wallW+wallW/2, j*wallH+wallH/2, 50);
        ceiling0.vertex(i*wallW-wallW/2, j*wallH+wallH/2, 50);
      }
    }
  }
  
  laby.endShape();
  ceiling0.endShape();
  ceiling1.endShape();
  portal.endShape();
  
  return new PShape[]{laby, ceiling0,ceiling1,portal};
}

void decouvrir(int x, int y) {
  int size = LAB_SIZE.get(NUM_LAB);
  
  // Vérification des limites
  if(x < 0 || x >= size || y < 0 || y >= size) return;
  
  // Marquer la cellule actuelle et les voisines accessibles
  for(int dx = -1; dx <= 1; dx++) {
    for(int dy = -1; dy <= 1; dy++) {
      int nx = x + dx;
      int ny = y + dy;
      if(nx >= 0 && nx < size && ny >= 0 && ny < size) {
          zones_decouvertes.get(NUM_LAB)[ny][nx] = true;
      }
    }
  }
}


void mape(int NUM_LAB){
  noLights();
  camera(width/2.0, height/2.0, (height/2.0) / tan(PI*30.0 / 180.0), width/2.0, height/2.0, 0, 0, 1, 0);
  perspective();
  // la mape
  stroke(0);
  for (int j=0; j<LAB_SIZE.get(NUM_LAB); j++) {
    for (int i=0; i<LAB_SIZE.get(NUM_LAB); i++) {
      if (ARRAY_labyrinthes.get(NUM_LAB)[j][i]=='#' && zones_decouvertes.get(NUM_LAB)[j][i]) {
        push();
        fill(i*25, j*25, 255-i*10+j*10);
        translate(50+i*wallW/8, 50+j*wallH/8, 50);
        box(wallW/10, wallH/10, 5);
        pop();
      }
    }
  }
  // la boule du joueur et de la momie
  pushMatrix();
  fill(0, 255, 0);
  noStroke();
  translate(50+posX*wallW/8, 50+posY*wallH/8, 50);
  sphere(3);
  popMatrix();
  if(NUM_LAB != 0 && NUM_LAB != 1){
    pushMatrix();
    fill(255, 0, 0);
    noStroke();
    translate(50+posX_momie*wallW/8, 50+posY_momie*wallH/8, 50);
    sphere(3);
    popMatrix();
  }
}

void draw_Lab_in(int NUM_LAB){
  noStroke();
  /*
  // Pour les sphères de lumiere dans le laby
    for (int j=0; j<LAB_SIZE.get(NUM_LAB); j++) {
      for (int i=0; i<LAB_SIZE.get(NUM_LAB); i++) {
        pushMatrix();
        translate(i*wallW, j*wallH, 0);
        if (ARRAY_labyrinthes.get(NUM_LAB)[j][i]=='#') {
          beginShape(QUADS);
          if (ARRAY_sides.get(NUM_LAB)[j][i][3]==1) {
            pushMatrix();
            translate(0, -wallH/2, 40);
            if (i==posX || j==posY) {
              fill(i*25, j*25, 255-i*10+j*10);
              sphere(5);              
              spotLight(i*25, j*25, 255-i*10+j*10, 0, -15, 15, 0, 0, -1, PI/4, 1);
            } else {
              fill(128);
              sphere(15);
            }
            popMatrix();
          }
  
          if (ARRAY_sides.get(NUM_LAB)[j][i][0]==1) {
            pushMatrix();
            translate(0, wallH/2, 40);
            if (i==posX || j==posY) {
              fill(i*25, j*25, 255-i*10+j*10);
              sphere(5);              
              spotLight(i*25, j*25, 255-i*10+j*10, 0, -15, 15, 0, 0, -1, PI/4, 1);
            } else {
              fill(128);
              sphere(15);
            }
            popMatrix();
          }
           
           if (ARRAY_sides.get(NUM_LAB)[j][i][1]==1) {
            pushMatrix();
            translate(-wallW/2, 0, 40);
            if (i==posX || j==posY) {
              fill(i*25, j*25, 255-i*10+j*10);
              sphere(5);              
              spotLight(i*25, j*25, 255-i*10+j*10, 0, -15, 15, 0, 0, -1, PI/4, 1);
            } else {
              fill(128);
              sphere(15);
            }
            popMatrix();
          }
           
          if (ARRAY_sides.get(NUM_LAB)[j][i][2]==1) {
            pushMatrix();
            translate(0, wallH/2, 40);
            if (i==posX || j==posY) {
              fill(i*25, j*25, 255-i*10+j*10);
              sphere(5);              
              spotLight(i*25, j*25, 255-i*10+j*10, 0, -15, 15, 0, 0, -1, PI/4, 1);
            } else {
              fill(128);
              sphere(15);
            }
            popMatrix();
          }
        } 
        popMatrix();
      }
    }
    */
    shape(Labys.get(NUM_LAB), 0, 0);
    shape(Portals.get(NUM_LAB), 0, 0);
    if (inLab)
      shape(Ceilings0.get(NUM_LAB), 0, 0);
    else
      shape(Ceilings1.get(NUM_LAB), 0, 0);
}

void LAB_initialise(){
  // Creation des PShape des labyrinthes
  Labys = new ArrayList<PShape>();
  Ceilings0 = new ArrayList<PShape>();
  Ceilings1 = new ArrayList<PShape>();
  LAB_SIZE = new ArrayList<Integer>();
  Portals = new ArrayList<PShape>();
  
  ARRAY_labyrinthes = new ArrayList<char[][]>();
  ARRAY_sides = new ArrayList<char[][][]>();
  zones_decouvertes = new ArrayList<boolean[][]>();
  
  wallW = width/(NB_LAB+5);
  wallH = height/(NB_LAB+5);
  
  // Ajout de tous les labyrtinthes et les ceilings à la liste

  for(int i = 0; i < (NB_LAB*2); i+=2){
    int SIZE;
    SIZE = i+5;
    LAB_SIZE.add(SIZE);
    
    // Création labyrinthe et ajout dans les Array correspondant
    Object[] temp1 = create_lab();
    char[][] labyrinthe = (char[][]) temp1[0];
    if(i%4==0){labyrinthe[0][1]= '#';} else{labyrinthe[SIZE-2][SIZE-1] = '#';} //on enlève l'entrée ou la sortie sur 1 lab sur 2
    char[][][] sides = (char[][][]) temp1[1];
    ARRAY_labyrinthes.add(labyrinthe);
    ARRAY_sides.add(sides);
    
    // faire le tableau qui va faire en sorte de n'afficher la mape que lorsque on la découvre
    boolean[][] tab = new boolean[SIZE][SIZE];
    for(int i1 = 0; i1< SIZE; i1++){
      for(int j = 0; j< SIZE; j++){
        
      }
    }
    if(i%4==0){
      tab[1][1] = true;
      tab[0][0] = true;
      tab[1][0] = true;
      tab[0][1] = true;
      tab[2][2] = true;
      tab[2][1] = true;
      tab[1][2] = true;
      tab[2][0] = true;
      tab[0][2] = true;
    }else{
      tab[SIZE-2][SIZE-2] = true;
      tab[SIZE-3][SIZE-3] = true;
      tab[SIZE-3][SIZE-2] = true;
      tab[SIZE-2][SIZE-3] = true;
      tab[SIZE-1][SIZE-1] = true;
      tab[SIZE-1][SIZE-2] = true;
      tab[SIZE-2][SIZE-1] = true;
      tab[SIZE-1][SIZE-3] = true;
      tab[SIZE-3][SIZE-1] = true;
    }
    zones_decouvertes.add(tab);
    
    // Création PShapes de ce labyrinthe et ajout dans les Array correspondant
    PShape[] temp = construit_lab((i/2));
    
    PShape laby = temp[0];
    PShape ceiling0 = temp[1];
    PShape ceiling1 = temp[2];
    PShape portal = temp[3];
    
    Labys.add(laby);
    Ceilings0.add(ceiling0);
    Ceilings1.add(ceiling1);
    Portals.add(portal);
    NUM_LAB ++;
  }
  NUM_LAB = 0;
}
