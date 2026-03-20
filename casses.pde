ArrayList<Case> CASES = new ArrayList<Case>();
float CaseSize = 500; // Taille de la case
int distance_Vue = 3; // Nombre de Cases que le joueur voit
float noiseScale = 0.15;
float heightScale = 75;

// Classe sol 
class Case {
  PShape Sol;
  int CaseX, CaseY;
  float tailleCase;
  
  Case(int x, int y, float t) {
    CaseX = x;
    CaseY = y;
    tailleCase = t;
    generateSol();
  }
  
  void generateSol() {
    int cols = 20; // Résolution par tuile
    float step = tailleCase/cols;
    float[][] heights = new float[cols+1][cols+1];
    
    // Génération du bruit avec offset global
    for (int i = 0; i <= cols; i++) {
      for (int j = 0; j <= cols; j++) {
        float x = (CaseX * cols + i) * noiseScale;
        float y = (CaseY * cols + j) * noiseScale;
        heights[i][j] = noise(x, y) * heightScale;
      }
    }
    
    Sol = createShape();
    Sol.beginShape(QUADS);
    Sol.fill(210, 180, 100);
    Sol.noStroke();
    
    for (int x = 0; x < cols; x++) {
      for (int y = 0; y < cols; y++) {
        float x1 = x * step;
        float y1 = y * step;
        float x2 = (x+1) * step;
        float y2 = (y+1) * step;
        
        Sol.vertex(x1, y1, -heights[x][y]);
        Sol.vertex(x2, y1, -heights[x+1][y]);
        Sol.vertex(x2, y2, -heights[x+1][y+1]);
        Sol.vertex(x1, y2, -heights[x][y+1]);
      }
    }
    Sol.endShape();
  }
  
  void display() {
    pushMatrix();
    translate(CaseX * tailleCase - tailleCase/2, CaseY * tailleCase - tailleCase/2, -15);
    shape(Sol);
    popMatrix();
  }
}


void updateCases() {
  // Calculer la tuile actuelle du joueur
  int CaseX_joueur = floor((posX * wallW)/CaseSize);
  int CaseY_joueur = floor((posY * wallH)/CaseSize);
  
  // Générer les tuiles nécessaires
  for (int x = -distance_Vue; x <= distance_Vue; x++) {
    for (int y = -distance_Vue; y <= distance_Vue; y++) {
      int tx = CaseX_joueur + x;
      int ty = CaseY_joueur + y;
      
      if (!est_Case(tx, ty)) {
        CASES.add(new Case(tx, ty, CaseSize));
      }
    }
  }
  
  // Supprimer les tuiles que l'on ne voit pas
  for (int i = CASES.size()-1; i >= 0; i--) {
    Case t = CASES.get(i);
    if (abs(t.CaseX - CaseX_joueur) > distance_Vue || 
        abs(t.CaseY - CaseY_joueur) > distance_Vue) {
      CASES.remove(i);
    }
  }
}


boolean est_Case(int x, int y) {
  for (Case c : CASES) {
    if (c.CaseX == x && c.CaseY == y) return true;
  }
  return false;
}

void dessinerDesert1() {
  updateCases();
  
  //Activer le shader
  if(Shades){
    shader(sableShader);
    sableShader.set("time", millis()/1000.0);
  }
  for (Case c: CASES) {
    c.display();
  }
  //Desactiver le shader
  resetShader();
}
