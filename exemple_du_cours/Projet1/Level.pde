class Level{
    int niveau;
  
  ArrayList<CorpsRigide> obstacles;
  Vecteur3D shootingPosition;
  Vecteur3D targetPosition;
  boolean isMoving;
  int projectileType; //Pour l'instant j'utilise pas
  float gravityScale; // idem ici j'utilise pas
  
  
  
  Level(int niveau){
    obstacles = new ArrayList<CorpsRigide>();
    this.niveau = niveau;
    print("Creation du level ", niveau , "\n");

    switch (this.niveau){
      case(1) : 
        createLevel1();
        break;
      case(2) :
        createLevel2();
        break;
      case(3) :
        createLevel3();
        break;
      case(4) :
        createLevel4();
        break;
      default :
        currentLevel = 1;
        createLevel1();
        break;
    }
  }
    
    
    //CorpsRigide(Vecteur3D CentreGeometrique , float demiLongueur, float demiLargeur, float demiHauteur, float mass, int type, Vecteur3D impulse)


    
    public void createLevel1(){
      
     //Point de tir
      shootingPosition = new Vecteur3D(width*0.5, height*0.5, 0);
      
     //Cible
     targetPosition = new Vecteur3D(width*0.8, height*0.5, 0);  //Width et height c'est la taille de la fenêtre
     isMoving = false;

     //Obstacles
     Vecteur3D poshaute = new Vecteur3D(width*0.5 + 150, height*0.3, 0);
     CorpsRigide barrierhaute = new CorpsRigide(poshaute, 30f, 100f, 15f, 100f, 100, new Vecteur3D(0,0,0), true);
     
     Vecteur3D posbasse= new Vecteur3D(width*0.5 + 150, height*0.7, 0);
     CorpsRigide barrierbasse = new CorpsRigide(posbasse, 30f, 100f, 15f, 100f, 100, new Vecteur3D(0,0,0), true);

    
     obstacles.add(barrierhaute);
     obstacles.add(barrierbasse);
     
     //Autres trucs 
     gravityValue = 9.81;

    }
    
    public void createLevel2(){
     //Point de tir
      shootingPosition = new Vecteur3D(width*0.4, height*0.4, 0);
      
     //Cible
     targetPosition = new Vecteur3D(width*0.65, height*0.65, 0);  //Width et height c'est la taille de la fenêtre
     isMoving = false;

     //Obstacles
     Vecteur3D pos = new Vecteur3D(width*0.5, height * 0.50, 0);
     CorpsRigide barrier = new CorpsRigide(pos, 30f, 150f, 15f, 100f, 0, new Vecteur3D(0,0,0), true);
    
    
     obstacles.add(barrier);
     
     //Autres trucs 
     gravityValue = 25;
    }
    
     public void createLevel3(){
     //Point de tir
      shootingPosition = new Vecteur3D(width*0.4, height*0.4, 0);
      
     //Cible
     targetPosition = new Vecteur3D(width*0.9, height*0.9, 0);  //Width et height c'est la taille de la fenêtre
     isMoving = true;

     //Autres trucs 
     gravityValue = 0.1;
    }
    
    
      public void createLevel4(){
         //Point de tir
        shootingPosition = new Vecteur3D(width*0.1, height*0.4, 0);
      
       //Cible
       targetPosition = new Vecteur3D(width*0.7, height*0.65, 0);  //Width et height c'est la taille de la fenêtre
       isMoving = false;

       //Obstacles
       Vecteur3D pos1 = new Vecteur3D(width*0.85, height * 0.50, 0);
       CorpsRigide barrier1 = new CorpsRigide(pos1, 30f, 150f, 15f, 100f, 0, new Vecteur3D(0,0,0), true, PI/4.5);
       
       Vecteur3D pos2 = new Vecteur3D(width*0.55, height * 0.50, 0);
       CorpsRigide barrier2 = new CorpsRigide(pos2, 30f, 115f, 15f, 100f, 0, new Vecteur3D(0,0,0), true, -PI/4.5);
    
       Vecteur3D pos3 = new Vecteur3D(width*0.55, height * 0.31, 0);
       CorpsRigide barrier3 = new CorpsRigide(pos3, 30f, 130f, 15f, 100f, 0, new Vecteur3D(0,0,0), true, PI/2);
    
       Vecteur3D pos4 = new Vecteur3D(width*0.92, height * 0.16, 0);
       CorpsRigide barrier4 = new CorpsRigide(pos4, 30f, 100f, 15f, 100f, 0, new Vecteur3D(0,0,0), true);
    
    
       obstacles.add(barrier1);
       obstacles.add(barrier2);
       obstacles.add(barrier3);
       obstacles.add(barrier4);


     
       //Autres trucs 
       gravityValue = 7;
    }
    
    
    
    public void resetLevel(){
      obstacles = new ArrayList();
      shootingPosition = new Vecteur3D();
    }
    
    
    public void Display(){
      for (int i = 0 ; i< obstacles.size() ; i++){
        obstacles.get(i).Display();
        }
      }
    
    public void Update(float dt){
      for (int i = 0 ; i< obstacles.size() ; i++){
        obstacles.get(i).Update(dt);
        }
      }
    
  
   
  
}
