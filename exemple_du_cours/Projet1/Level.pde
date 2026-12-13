class Level{
  ArrayList<CorpsRigide> obstacles;
  Vecteur3D shootingPosition;
  int niveau;
  
  
  
  Level(int niveau){
    obstacles = new ArrayList<CorpsRigide>();
    this.niveau = niveau;
        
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
      Vecteur3D nul = new Vecteur3D();
      shootingPosition = nul;
      
      CorpsRigide barrier = new CorpsRigide(nul, 0.5f , 0.5f , 0.5f , 0f , 0 , nul); 
      
      obstacles.add(barrier);
    }
    
    public void createLevel2(){
      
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
