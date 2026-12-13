//Ok je vais essayer d'organiser ce giga mess

//Objets de la scène
ArrayList<CorpsRigide> bullets;
Particule target;
Particule player;
Plan sol;
UI ui;
Level level;

//Manager
ContactManager contactManager;


//Configuration du jeu
int bulletType = 0;
float damping = 0.99;
int essaisMax = 10;
float vxCible, vyCible; // vitesse de la cible (px/s)
float gravity = 9.8;


//Variables de fonctionnement
float dt; // duree de la frame
int timeLastFrame; //temps actuel
boolean gameOver = false;
boolean aNettoyer = true;
boolean afficherFrame = false;
int score = 0;
int essais = essaisMax;
int currentLevel = 1;


color[] couleurs = {
  color(255, 220, 0),
  color(220, 0, 0),
  color(0, 170, 0),
  color(0)
};

float rayonType() {
  return 2*bulletType + 5;
}
 



void setup() {
  lancerTests();
  size(1280, 720, P3D);
  noStroke();
  timeLastFrame = millis();
  background(102);

  
  CreateSceneObject();
  ResetLevelSystem();

  ui = new UI(this);
  ui.setupUI();
}

void mousePressed() {
  if (ui.cp5.isMouseOver() || gameOver) return;
  if (mouseButton == LEFT && essais > 0){
    float coefVitesse = 150 * (4-bulletType);// coef arbitraire * scale
    Vecteur3D v0 = new Vecteur3D(mouseX,mouseY,0);
    v0.Substract(player.Position);
    v0.Normalised();
    v0.Multiply(coefVitesse);
    Vecteur3D pos0 = new Vecteur3D(player.Position.x,player.Position.y,player.Position.z);
    float masse = 10.0;
    Vecteur3D force = new Vecteur3D(0,gravity,0);
    force.Multiply(masse);
    CorpsRigide corps = new CorpsRigide(pos0,30.,15.,15.,masse,bulletType, v0);
    for(int i = 0; i<10; i++){
      corps.ElemDeMasse.get(i).rayon = rayonType();
      corps.ElemDeMasse.get(i).couleur = couleurs[bulletType];
    }
    bullets.add(corps);
    essais--;
  }
  else if (mouseButton == RIGHT && essais == essaisMax){
    bulletType = (bulletType+1) % 3;
    player.rayon = rayonType();
    player.couleur = couleurs[bulletType];
    background(102);
  }
}

void keyPressed() {
  if (key == ' ') {
    afficherFrame = !afficherFrame;  
  }
  if ((key == 'r' || key == 'R')) {
    score = 0;
    essais = essaisMax;
    gameOver = false;
    bullets.clear();
    ResetLevelSystem();
    aNettoyer = true;
  }
}

void nouvelleCible() {
  // la cible apparaît sur la position de tir du level
  Vecteur3D pos = new Vecteur3D(level.targetPosition.x, level.targetPosition.y, 0);
  target = new Particule(1.0, pos, new Vecteur3D(0, 0, 0));

  target.rayon = max(8, 20 - score/300);
  target.couleur = color(127, 0, 0);

  if (level.isMoving) {
    float vitesse = 40 + score * 0.1;
    float angle = random(TWO_PI);
    vxCible = cos(angle) * vitesse;
    vyCible = sin(angle) * vitesse;
  } else {
    vxCible = 0;
    vyCible = 0;
  }
}

void cibleTouchee() {
  currentLevel++;
  score += 100;
  essais = essaisMax;
  bullets.clear();
  CreateLevel();
  aNettoyer = true;
}

void afficherHUD() {
  
  fill(102);
  rect(width-270, 10, 260, 85);
  fill(255);
  textSize(16);
  text("Score : " + score, width-260, 35);
  text("Essais restants : " + essais, width-260, 60);


  if(afficherFrame){
    text("Durée frame : " + nf(dt * 1000, 0, 1) + " ms", width-260, 85);
  }
  if (gameOver) {
    textSize(48);
    textAlign(CENTER);
    text("GAME OVER", width/2, height/2 - 60);
    textSize(20);
    text("Score : " + score + "  -  R pour rejouer", width/2, height/2 + 60);
    textAlign(LEFT);
  }
  
  
  textSize(40);
  text("Gravity Scale : " + gravityValue, width*0.4, 60);
}

void dessinerSol(){
  pushMatrix();
  translate(width/2, height, -100);
  noStroke();
  fill(color(60,255,60));
  box(1000000, 10, 1000000);
  popMatrix();
}

void draw() {
  float angle = radians(20);
  float zCam = height  ;
  float cx = width/2, cy = height/2; 
  camera(cx, cy - zCam*sin(angle), zCam*cos(angle), cx, cy, 0, 0, 1, 0);  
  background(102);
  //dessinerSol();
  if (aNettoyer) {
    aNettoyer = false;
  }
  dt = (millis() - timeLastFrame)*0.001; // millisecondes en sec
  timeLastFrame = millis();

  // mouvement et le bounce de la target sur le bord de la fenêtre
  target.Position.x += vxCible * dt;
  target.Position.y += vyCible * dt;
  if (target.Position.x < target.rayon)         { target.Position.x = target.rayon;          vxCible =  abs(vxCible); }
  if (target.Position.x > width - target.rayon)  { target.Position.x = width - target.rayon;  vxCible = -abs(vxCible); }
  if (target.Position.y < target.rayon)         { target.Position.y = target.rayon;          vyCible =  abs(vyCible); }
  if (target.Position.y > height - target.rayon) { target.Position.y = height - target.rayon; vyCible = -abs(vyCible); }

  level.Display();

  player.display();
  target.display();

  for (int i = bullets.size()-1; i>=0; i--){ 
    CorpsRigide c = bullets.get(i);
    c.Update(dt);
    ContactData data = contactManager.BoxPlanContact(c, sol);
    contactManager.Resoudre(data, dt);
    c.Display();
    for(int j = 0; j<10; j++){
      Particule p = c.ElemDeMasse.get(j);
      if (p.touche(target)) {
        cibleTouchee();
        break;
      }
      if (aNettoyer || 0 > p.Position.x || p.Position.x > width /*|| 0 > p.Position.y*/ || p.Position.y > height + 200) {
        bullets.remove(i);
        break;
      }
   }
   if(aNettoyer){
     break;
   }
  }
  
  
  
  OcTree arbre = new OcTree(Fusion(bullets , level.obstacles), new Vecteur3D(0, 0, -500), new Vecteur3D(width, height, 1200), 0);
  ArrayList<CorpsRigide[]> paires = new ArrayList<CorpsRigide[]>();
  arbre.DetectCollision(paires);
  
  for (CorpsRigide[] p : paires) {
    contactManager.Resoudre(contactManager.BoxBoxContact(p[0], p[1]), dt);
    contactManager.Resoudre(contactManager.BoxBoxContact(p[1], p[0]), dt);
  }
  arbre.Display();
  
  if (essais <= 0 && bullets.size() <= 0) {
    gameOver = true;
    aNettoyer = true;
  }
  
  camera();
  hint(DISABLE_DEPTH_TEST);
  afficherHUD();
  hint(ENABLE_DEPTH_TEST);
}







  void ResetLevelSystem(){
      currentLevel = 1;
      CreateLevel();
  }


 //creation des objets de la scene
void CreateSceneObject(){
   bullets = new ArrayList<CorpsRigide>();

  
  //Vecteur3D vecteurNul = new Vecteur3D(0 , 0, 0 );
  //CorpsRigide ground = new CorpsRigide(vecteurNul,30,15,15,0, 0 , vecteurNul);
  sol = new Plan(new Vecteur3D(0, height, 0), new Vecteur3D(0, -1, 0));
  contactManager = new ContactManager();
}

//Crea de qui est lié au level
void CreateLevel(){
     level = new Level(currentLevel);
  
    print("creation du level\n");
    player = new Particule(10.0, level.shootingPosition, new Vecteur3D(0,0,0));  
    player.rayon = rayonType();
    player.couleur = couleurs[bulletType];
    
    
    nouvelleCible();
}

ArrayList<CorpsRigide> Fusion(ArrayList<CorpsRigide> a, ArrayList<CorpsRigide> b) {
  ArrayList<CorpsRigide> res = new ArrayList<CorpsRigide>(a);  // copie des références de a
  res.addAll(b);                                               // ajoute les références de b
  return res;
}
