//void empilerPyramide()   // dessine la pyramide depuis l'exterieur
// void sommet(int t)n   // renvoi un PSHape qui représente le sommet de la pyramide

PShape sommetPyramide;

void sommet(int t){
  push();
  sommetPyramide = createShape();
  
  sommetPyramide.beginShape(TRIANGLE_FAN);
  sommetPyramide.texture(textureSommet);
  sommetPyramide.vertex(0, 0, t*2); // sommet

  // base carrée dans le plan Z = -size
  sommetPyramide.vertex(-t, -t, 0);
  sommetPyramide.vertex(t, -t, 0);
  sommetPyramide.vertex(t, t, 0);
  sommetPyramide.vertex(-t, t, 0);
  sommetPyramide.vertex(-t, -t, 0); // fermer la base
  sommetPyramide.endShape();
  pop();
}

void empilerPyramide(){
  int labZ = 0;
  int labX = 0;
  int labY = 0;
  for(int i = NB_LAB-1; i>=0; i--){
    pushMatrix();
    translate(labX, labY, labZ);
    draw_Lab_in(i);
    popMatrix();
    labZ += wallH*3/2;  // quelle valeur mettre ???
    labX += wallW;
    labY += wallW;
  }
  // le sommet de la pyramide
  pushMatrix();
  translate(labX+wallW, labY+wallW, labZ-wallH*3/2);
  shape(sommetPyramide,0,0);
  popMatrix();
}
