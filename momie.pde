/******   param creation momie   ******/

int tailleMomie = 84;       // 64 pour le corps + 20 pour la tête
int tailleCorps = 64;
int tailleTete = tailleMomie-tailleCorps;

int detail = 36;       // Résolution angulaire

//param couleur
float baseHue = 50;
float hueRange = 40;
float sat = 60;
float bri = 80;

PShape momie;


/******   param mouvement momie   ******/

int posX_momie;
int posY_momie;

float dir_momie = -HALF_PI;

int bouge = 60;


/******   fonctions création momie   ******/

void init_momie(){
  posX_momie = LAB_SIZE.get(NUM_LAB)-1;
  posY_momie = LAB_SIZE.get(NUM_LAB)-2;
  
  momie = createShape(GROUP);
  
  PShape corps = creerCorps();
  momie.addChild(corps);
  
// Bras gauche
  push();
  PShape brasG = creerBras(true);
  brasG.translate(-30, 70, tailleMomie/4); // Position latérale
  brasG.rotateX(PI/2); // Légère rotation vers l'avant
  momie.addChild(brasG);
  pop();
  
  push();
  // Bras droit (même shape mais mirror)
  PShape brasD = creerBras(false);
  brasD.translate(30, 70, tailleMomie/4);
  brasD.rotateX(PI/2);
  momie.addChild(brasD);
  pop();
  
  //yeux
  push();
  PShape oeilGauche = creerOeil();
  oeilGauche.translate(tailleTete/2, -tailleMomie*2, 50); // Position gauche
  oeilGauche.rotateZ(radians(-tailleTete/2));
  momie.addChild(oeilGauche);

  PShape oeilDroit = creerOeil();
  oeilDroit.translate(-tailleTete/2, -tailleMomie*2, 50);  // Position droite
  oeilDroit.rotateZ(radians(tailleTete/2));
  momie.addChild(oeilDroit);
  pop();
}

PShape creerCorps() {
  PShape corps = createShape();
  corps.beginShape(QUAD_STRIP);
  corps.noStroke();
  
  for (int y = 0; y < tailleMomie; y++) {
  float r = random(TWO_PI);
    float yPos = map(y, 0, tailleMomie, 200, -200);
    float yNext = map(y+1, 0, tailleMomie, 200, -200);
    
    float baseR = getBaseRadius(y);
    float baseRNext = getBaseRadius(y+1);
    
    float noiseR = noise(y * noiseScale) * 15;
    float noiseRNext = noise((y+1) * noiseScale) * 15;
    
    for (int i = 0; i <= detail; i++) {
      float angle = map(i, 0, detail, 0, TWO_PI) + r;
      
      // Couleur qui varie
      float noiseHue = noise(y * 0.2, i * 0.1) * hueRange;
      float noiseShade = noise(y * 0.3, i * 0.2) * 20;
      corps.fill(baseHue + noiseHue, sat, bri - noiseShade);
      
      float x1 = (baseR + noiseR) * cos(angle);
      float z1 = (baseR + noiseR) * sin(angle);
      float x2 = (baseRNext + noiseRNext) * cos(angle);
      float z2 = (baseRNext + noiseRNext) * sin(angle);
      
      corps.vertex(x1, yPos, z1);
      corps.vertex(x2, yNext, z2);
    }
  }
  corps.endShape();
  return corps;
}

PShape creerBras(boolean gauche) {
  PShape bras_total = createShape(GROUP);
  
  PShape bras = createShape();
  bras.beginShape(QUAD_STRIP);
  bras.noStroke();
  
  int brasSteps = 32;         // Longueur du bras
  float longueurBras = 150;   // Taille verticale
  float diametre = 25;        // Diamètre constant
  float legerRetrecissement = 0.96; // Légère conicité
  
  for (int y = 0; y < brasSteps; y++) {
    float r = random(TWO_PI);
    float yPos = map(y, 0, brasSteps, -longueurBras/2, longueurBras/2);
    float yNext = map(y+1, 0, brasSteps, -longueurBras/2, longueurBras/2);
    
    float baseR = diametre * pow(legerRetrecissement, y);
    float baseRNext = diametre * pow(legerRetrecissement, y+1);
    
    float noiseR = noise(y * noiseScale) * 15;
    float noiseRNext = noise((y+1) * noiseScale) * 15;
    
    for (int i = 0; i <= detail; i++) {
      float angle = map(i, 0, detail, 0, TWO_PI) + r;
      
      // Couleur qui varie
      float noiseHue = noise(y * 0.2, i * 0.1) * hueRange;
      float noiseShade = noise(y * 0.3, i * 0.2) * 20;
      bras.fill(baseHue + noiseHue, sat, bri - noiseShade);
      
      float x1 = (baseR + noiseR) * cos(angle);
      float z1 = (baseR + noiseR) * sin(angle);
      float x2 = (baseRNext + noiseRNext) * cos(angle);
      float z2 = (baseRNext + noiseRNext) * sin(angle);
      
      bras.vertex(x1, yPos, z1);
      bras.vertex(x2, yNext, z2);
    }
  }
  bras.endShape();
  
  bras_total.addChild(bras);
  
  PShape main = loadShape("data/main_momie.obj");
  main.resetMatrix();
  if(gauche){
    main.rotateX(HALF_PI);
    main.rotateY(HALF_PI);
    main.rotateZ(PI);
  }else{
    main.rotateX(HALF_PI);
    main.rotateZ(PI);
  }
  main.scale(4);
  if(gauche)
    main.translate(15, 50, 10); // Position au bout du bras
  else
    main.translate(10, 50, -10);
  main.setFill(color(60, 63, 65));
  bras_total.addChild(main);
  
  return bras_total;
}

PShape creerOeil() {
  float taille = 15;
  
  PShape oeil  = createShape(GROUP);
  
  push();
  PShape ojo = createShape(SPHERE, taille);
  ojo.setStroke(false);
  ojo.setFill(color(180,180,180));
  
  oeil.addChild(ojo);
  pop();
  
  push();
  PShape pupila = createShape(SPHERE, taille/3);
  pupila.setStroke(false);
  pupila.setFill(color(255,0,0));
  pupila.translate(0,0,taille*0.8);
  oeil.addChild(pupila);
  pop();

  return oeil;
}

float getBaseRadius(float y) {
  // Profil anatomique amélioré
  if (y < tailleCorps/2) {                 // Bas ventre
    return lerp(30, 60, y/(tailleCorps/2));
  } else if (y < tailleCorps) {          // Torse et cou
    return lerp(60, 30, (y-(tailleCorps/2))/(tailleCorps/2));
  } else {                       // Tête
    float phase = (y - tailleCorps)/tailleTete; // Normalisation sur 20 steps
    
    // Forme de tête avec base élargie et sommet arrondi
    return 30 + 20 * sin(phase * PI); // Variation sinusoïdale entre 15 et 40
  }
}

void placerMomie(){
  pushMatrix();
  translate(posX_momie*wallW,posY_momie*wallW,-10);
  rotateX(-HALF_PI);
  rotateY(dir_momie);
  
  //rotateY(dy+dx);
  scale(0.20);
  shape(momie);
  popMatrix();
}

/******   fonctions déplacement momie   ******/
 
void deplacerMomie() {
  if(bouge == 0){
    ArrayList<int[]> actionsPossibles = new ArrayList<int[]>();

    if (posY_momie == posY && posX_momie == posX){
      mort();
      
    }else if(posY_momie == posY && pasMurEntreX()) {
      //println("a");
      if (posX_momie < posX && posValide(posX_momie + 1, posY_momie)) actionsPossibles.add(new int[]{1, 0});
      else if(posValide(posX_momie-1, posY_momie)) actionsPossibles.add(new int[]{-1, 0});
      
    } else if(posX_momie == posX && pasMurEntreY()){
      //println("b");
      if (posY_momie < posY && posValide(posX_momie, posY_momie+1)) actionsPossibles.add(new int[]{0, 1});
      else if(posValide(posX_momie, posY_momie-1)) actionsPossibles.add(new int[]{0, -1});
     
    }else{
      //(println("c");
      // Vérification des 4 directions possibles
      if(posValide(posX_momie + 1, posY_momie)) 
        actionsPossibles.add(new int[]{1, 0});
      if(posValide(posX_momie - 1, posY_momie)) 
        actionsPossibles.add(new int[]{-1, 0});
      if(posValide(posX_momie, posY_momie + 1)) 
        actionsPossibles.add(new int[]{0, 1});
      if(posValide(posX_momie, posY_momie - 1)) 
        actionsPossibles.add(new int[]{0, -1});
    
    }
    if(!actionsPossibles.isEmpty()) {
      int[] direction = actionsPossibles.get((int)random(actionsPossibles.size()));
      if(direction[0] == 1 && direction[1] == 0){
        dir_momie = HALF_PI;
      }else if(direction[0] == -1 && direction[1] == 0){  // c'est ok
        dir_momie = -HALF_PI;
      }else if(direction[0] == 0 && direction[1] == 1){
        dir_momie = 0;
      } else if(direction[0] == 0 && direction[1] == -1){
        dir_momie = PI;
      }
      
      posX_momie += direction[0];
      posY_momie += direction[1];
    }
         
    bouge = 30;
  }else{
    bouge --;
  }
}

boolean posValide(int X, int Y){
return X >= 0 && X < LAB_SIZE.get(NUM_LAB) &&
         Y >= 0 && Y < LAB_SIZE.get(NUM_LAB) &&
         ARRAY_labyrinthes.get(NUM_LAB)[Y][X] != '#';
}

boolean pasMurEntreX() {
  int xDeb = min(posX, posX_momie);
  int xFin = max(posX, posX_momie);
  for (int x = xDeb+1; x < xFin; x++) {
    if (ARRAY_labyrinthes.get(NUM_LAB)[posY_momie][x] == '#') return false;
  }
  return true;
}

boolean pasMurEntreY() {
  int yDeb = min(posY, posY_momie);
  int yFin = max(posY, posY_momie);
  for (int y = yDeb+1; y < yFin; y++) {
    if (ARRAY_labyrinthes.get(NUM_LAB)[y][posX_momie] == '#') return false;
  }
  return true;
}
