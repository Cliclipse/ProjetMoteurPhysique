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
      default :
        createLevel2();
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
     CorpsRigide barrierhaute = new CorpsRigide(poshaute, 30f, 100f, 15f, 0f, 0, new Vecteur3D(0,0,0));
     
     Vecteur3D posbasse= new Vecteur3D(width*0.5 + 150, height*0.7, 0);
     CorpsRigide barrierbasse = new CorpsRigide(posbasse, 30f, 100f, 15f, 0f, 0, new Vecteur3D(0,0,0));

    
     obstacles.add(barrierhaute);
     obstacles.add(barrierbasse);

    }
    
    public void createLevel2(){
     //Point de tir
      shootingPosition = new Vecteur3D(width*0.2, height*0.5, 0);
      
     //Cible
     targetPosition = new Vecteur3D(width*0.9, height*0.45, 0);  //Width et height c'est la taille de la fenêtre
     isMoving = false;

     //Obstacles
     Vecteur3D poshaute = new Vecteur3D(width*0.5 + 150, height*0.3, 0);
     CorpsRigide barrierhaute = new CorpsRigide(poshaute, 30f, 100f, 15f, 0f, 0, new Vecteur3D(0,0,0));
     
     Vecteur3D posbasse= new Vecteur3D(width*0.5 + 150, height*0.7, 0);
     CorpsRigide barrierbasse = new CorpsRigide(posbasse, 30f, 100f, 15f, 0f, 0, new Vecteur3D(0,0,0));

    
     obstacles.add(barrierhaute);
     obstacles.add(barrierbasse);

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
