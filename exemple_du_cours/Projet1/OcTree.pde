class OcTree{
  boolean isFeuille; //si true, l'octree est une feuille et ses enfants seront NULL
  ArrayList<CorpsRigide> ElementsInside;
  ArrayList<OcTree> enfants; //Ne pas utiliser si est une feuille
  Vecteur3D LimitMinus;
  Vecteur3D LimitPlus;
  
  OcTree(ArrayList<CorpsRigide> Contenu, Vecteur3D LimitMinus, Vecteur3D LimitPlus){
    isFeuille = true;
    ElementsInside = Contenu;
    enfants = new ArrayList<OcTree>();
    this.LimitMinus = LimitMinus;
    this.LimitPlus = LimitPlus;
    if(Contenu.size() > 2) Divide();
  }
  
  void Divide(){
    isFeuille = false;
    ArrayList<CorpsRigide> ElemInsidePart;
    Vecteur3D NewLimitPlus;
    Vecteur3D NewLimitMinus;
    
    //cube bas-gauche-proche
    ElemInsidePart = new ArrayList<CorpsRigide>();
    NewLimitPlus = new Vecteur3D(LimitPlus.x/2,LimitPlus.y/2,LimitPlus.z/2);
    for(int i = 0; i<ElementsInside.size(); i++){
      if(isCorpsInside(LimitMinus, NewLimitPlus, ElementsInside.get(i))){
        ElemInsidePart.add(ElementsInside.get(i));
      }
    }
    enfants.add(new OcTree(ElemInsidePart,LimitMinus,NewLimitPlus));
    if(ElemInsidePart.size() > 2) enfants.get(0).Divide();
    
    //cube bas-gauche-loin
    ElemInsidePart = new ArrayList<CorpsRigide>();
    NewLimitMinus = new Vecteur3D(0,0,LimitMinus.z/2);
    NewLimitPlus = new Vecteur3D(LimitPlus.x/2,LimitPlus.y/2,LimitPlus.z);
    for(int i = 0; i<ElementsInside.size(); i++){
      if(isCorpsInside(LimitMinus, NewLimitPlus, ElementsInside.get(i))){
        ElemInsidePart.add(ElementsInside.get(i));
      }
    }
    enfants.add(new OcTree(ElemInsidePart,NewLimitMinus,NewLimitPlus));
    if(ElemInsidePart.size() > 2) enfants.get(1).Divide();
    
    //cube bas-droite-proche
    ElemInsidePart = new ArrayList<CorpsRigide>();
    NewLimitMinus = new Vecteur3D(LimitMinus.x/2,0,0);
    NewLimitPlus = new Vecteur3D(LimitPlus.x,LimitPlus.y/2,LimitPlus.z/2);
    for(int i = 0; i<ElementsInside.size(); i++){
      if(isCorpsInside(LimitMinus, NewLimitPlus, ElementsInside.get(i))){
        ElemInsidePart.add(ElementsInside.get(i));
      }
    }
    enfants.add(new OcTree(ElemInsidePart,NewLimitMinus,NewLimitPlus));
    if(ElemInsidePart.size() > 2) enfants.get(2).Divide();
    
    //cube bas-droite-loin
    ElemInsidePart = new ArrayList<CorpsRigide>();
    NewLimitMinus = new Vecteur3D(LimitMinus.x/2,0,LimitMinus.z/2);
    NewLimitPlus = new Vecteur3D(LimitPlus.x,LimitPlus.y/2,LimitPlus.z);
    for(int i = 0; i<ElementsInside.size(); i++){
      if(isCorpsInside(LimitMinus, NewLimitPlus, ElementsInside.get(i))){
        ElemInsidePart.add(ElementsInside.get(i));
      }
    }
    enfants.add(new OcTree(ElemInsidePart,NewLimitMinus,NewLimitPlus));
    if(ElemInsidePart.size() > 2) enfants.get(3).Divide();
    
    //cube haut-gauche-proche
    ElemInsidePart = new ArrayList<CorpsRigide>();
    NewLimitMinus = new Vecteur3D(0,LimitMinus.y/2,0);
    NewLimitPlus = new Vecteur3D(LimitPlus.x/2,LimitPlus.y,LimitPlus.z/2);
    for(int i = 0; i<ElementsInside.size(); i++){
      if(isCorpsInside(LimitMinus, NewLimitPlus, ElementsInside.get(i))){
        ElemInsidePart.add(ElementsInside.get(i));
      }
    }
    enfants.add(new OcTree(ElemInsidePart,NewLimitMinus,NewLimitPlus));
    if(ElemInsidePart.size() > 2) enfants.get(4).Divide();
    
    //cube haut-gauche-loin
    ElemInsidePart = new ArrayList<CorpsRigide>();
    NewLimitMinus = new Vecteur3D(0,LimitMinus.y/2,LimitMinus.z/2);
    NewLimitPlus = new Vecteur3D(LimitPlus.x/2,LimitPlus.y,LimitPlus.z);
    for(int i = 0; i<ElementsInside.size(); i++){
      if(isCorpsInside(LimitMinus, NewLimitPlus, ElementsInside.get(i))){
        ElemInsidePart.add(ElementsInside.get(i));
      }
    }
    enfants.add(new OcTree(ElemInsidePart,NewLimitMinus,NewLimitPlus));
    if(ElemInsidePart.size() > 2) enfants.get(5).Divide();
    
    //cube haut-droite-près
    ElemInsidePart = new ArrayList<CorpsRigide>();
    NewLimitMinus = new Vecteur3D(LimitMinus.x/2,LimitMinus.y/2,0);
    NewLimitPlus = new Vecteur3D(LimitPlus.x,LimitPlus.y,LimitPlus.z/2);
    for(int i = 0; i<ElementsInside.size(); i++){
      if(isCorpsInside(LimitMinus, NewLimitPlus, ElementsInside.get(i))){
        ElemInsidePart.add(ElementsInside.get(i));
      }
    }
    enfants.add(new OcTree(ElemInsidePart,NewLimitMinus,NewLimitPlus));
    if(ElemInsidePart.size() > 2) enfants.get(6).Divide();
    
    //cube haut-droite-loin
    ElemInsidePart = new ArrayList<CorpsRigide>();
    NewLimitMinus = new Vecteur3D(LimitMinus.x/2,LimitMinus.y/2,LimitMinus.z/2);
    NewLimitPlus = new Vecteur3D(LimitPlus.x,LimitPlus.y,LimitPlus.z);
    for(int i = 0; i<ElementsInside.size(); i++){
      if(isCorpsInside(LimitMinus, NewLimitPlus, ElementsInside.get(i))){
        ElemInsidePart.add(ElementsInside.get(i));
      }
    }
    enfants.add(new OcTree(ElemInsidePart,NewLimitMinus,NewLimitPlus));
    if(ElemInsidePart.size() > 2) enfants.get(7).Divide();
  }
  
  void AddElement(CorpsRigide corps)
  {
    if(isCorpsInside(LimitMinus,LimitPlus,corps))
    {
      ElementsInside.add(corps);
      if(!isFeuille)
      {
        for(int i = 0; i<9; i++)
        {
          enfants.get(i).AddElement(corps);
        }
      }
      else
      {
        if(ElementsInside.size() > 2) Divide();
      }
    }
  }
  
  void RemoveElement(CorpsRigide corps)
  {
    boolean shouldTrim = true;
    if(isCorpsInside(LimitMinus,LimitPlus,corps))
    {
      ElementsInside.remove(corps);
      if(!isFeuille)
      {
        for(int i = 0; i<9; i++)
        {
          enfants.get(i).RemoveElement(corps);
          if(enfants.get(i).ElementsInside.size() > 0) shouldTrim = false;
        }
        if(shouldTrim) isFeuille = true;
      }
    }
  }
  
  void DetectCollision()
  {
    if(isFeuille)
    {
      if(ElementsInside.get(0).volume.DetectCollision(ElementsInside.get(1).volume))
      {
        //jsp quoi faire si y a collision
      }
    }
    else
    {
      for(int i = 0; i<8; i++)
      {
        enfants.get(i).DetectCollision();
      }
    }
  }
  
  boolean isCorpsInside(Vecteur3D LimitMinus, Vecteur3D LimitPlus, CorpsRigide corps){
    if(corps.GeometricalCenter.x > LimitMinus.x && corps.GeometricalCenter.y > LimitMinus.y && corps.GeometricalCenter.z > LimitMinus.z){
      if(corps.GeometricalCenter.x < LimitPlus.x && corps.GeometricalCenter.y < LimitPlus.y && corps.GeometricalCenter.z < LimitPlus.z){
        return(true);
      }
    }
    return(false);
  }
    
}
