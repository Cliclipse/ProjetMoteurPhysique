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
    if(Contenu.size() > 2) Devide();
  }
  
  void Devide(){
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
    if(ElemInsidePart.size() > 2) enfants.get(0).Devide();
    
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
    if(ElemInsidePart.size() > 2) enfants.get(1).Devide();
    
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
    if(ElemInsidePart.size() > 2) enfants.get(2).Devide();
    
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
    if(ElemInsidePart.size() > 2) enfants.get(3).Devide();
    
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
    if(ElemInsidePart.size() > 2) enfants.get(4).Devide();
    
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
    if(ElemInsidePart.size() > 2) enfants.get(5).Devide();
    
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
    if(ElemInsidePart.size() > 2) enfants.get(6).Devide();
    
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
    if(ElemInsidePart.size() > 2) enfants.get(7).Devide();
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
