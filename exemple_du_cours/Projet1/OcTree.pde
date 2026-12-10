class OcTree{
  boolean isFeuille; //si true, l'octree est une feuille et ses enfants seront NULL
  ArrayList<CorpsRigide> ElementsInside;
  ArrayList<OcTree> enfants; //Ne pas utiliser si est une feuille
  Vecteur3D LimitMinus;
  Vecteur3D LimitPlus;
  int profondeur;
  
  OcTree(ArrayList<CorpsRigide> Contenu, Vecteur3D LimitMinus, Vecteur3D LimitPlus, int profondeur){
    isFeuille = true;
    ElementsInside = Contenu;
    enfants = new ArrayList<OcTree>();
    this.LimitMinus = LimitMinus;
    this.LimitPlus = LimitPlus;
    this.profondeur = profondeur;
    if(Contenu.size() > 2 && profondeur < 5) Divide();
  }
  
  void Divide(){
    isFeuille = false;
    ArrayList<CorpsRigide> ElemInsidePart;
    Vecteur3D NewLimitPlus;
    Vecteur3D NewLimitMinus;
    Vecteur3D milieu = LimitMinus.GetAdd(LimitPlus).GetDivide(2);
    
    //cube bas-gauche-proche
    ElemInsidePart = new ArrayList<CorpsRigide>();
    NewLimitMinus = new Vecteur3D(LimitMinus.x, LimitMinus.y, LimitMinus.z);
    NewLimitPlus = new Vecteur3D(milieu.x, milieu.y, milieu.z);
    for(int i = 0; i<ElementsInside.size(); i++){
      if(isCorpsInside(NewLimitMinus, NewLimitPlus, ElementsInside.get(i))){
        ElemInsidePart.add(ElementsInside.get(i));
      }
    }
    enfants.add(new OcTree(ElemInsidePart,NewLimitMinus,NewLimitPlus,profondeur+1));
    
    //cube bas-gauche-loin
    ElemInsidePart = new ArrayList<CorpsRigide>();
    NewLimitMinus = new Vecteur3D(LimitMinus.x, LimitMinus.y, milieu.z);
    NewLimitPlus = new Vecteur3D(milieu.x, milieu.y, LimitPlus.z);
    for(int i = 0; i<ElementsInside.size(); i++){
      if(isCorpsInside(NewLimitMinus, NewLimitPlus, ElementsInside.get(i))){
        ElemInsidePart.add(ElementsInside.get(i));
      }
    }
    enfants.add(new OcTree(ElemInsidePart,NewLimitMinus,NewLimitPlus,profondeur+1));
    
    //cube bas-droite-proche
    ElemInsidePart = new ArrayList<CorpsRigide>();
    NewLimitMinus = new Vecteur3D(milieu.x, LimitMinus.y, LimitMinus.z);
    NewLimitPlus = new Vecteur3D(LimitPlus.x, milieu.y, milieu.z);
    for(int i = 0; i<ElementsInside.size(); i++){
      if(isCorpsInside(NewLimitMinus, NewLimitPlus, ElementsInside.get(i))){
        ElemInsidePart.add(ElementsInside.get(i));
      }
    }
    enfants.add(new OcTree(ElemInsidePart,NewLimitMinus,NewLimitPlus,profondeur+1));
    
    //cube bas-droite-loin
    ElemInsidePart = new ArrayList<CorpsRigide>();
    NewLimitMinus = new Vecteur3D(milieu.x, LimitMinus.y, milieu.z);
    NewLimitPlus = new Vecteur3D(LimitPlus.x, milieu.y, LimitPlus.z);
    for(int i = 0; i<ElementsInside.size(); i++){
      if(isCorpsInside(NewLimitMinus, NewLimitPlus, ElementsInside.get(i))){
        ElemInsidePart.add(ElementsInside.get(i));
      }
    }
    enfants.add(new OcTree(ElemInsidePart,NewLimitMinus,NewLimitPlus,profondeur+1));
    
    //cube haut-gauche-proche
    ElemInsidePart = new ArrayList<CorpsRigide>();
    NewLimitMinus = new Vecteur3D(LimitMinus.x, milieu.y, LimitMinus.z);
    NewLimitPlus = new Vecteur3D(milieu.x, LimitPlus.y, milieu.z);
    for(int i = 0; i<ElementsInside.size(); i++){
      if(isCorpsInside(NewLimitMinus, NewLimitPlus, ElementsInside.get(i))){
        ElemInsidePart.add(ElementsInside.get(i));
      }
    }
    enfants.add(new OcTree(ElemInsidePart,NewLimitMinus,NewLimitPlus,profondeur+1));
    
    //cube haut-gauche-loin
    ElemInsidePart = new ArrayList<CorpsRigide>();
    NewLimitMinus = new Vecteur3D(LimitMinus.x, milieu.y, milieu.z);
    NewLimitPlus = new Vecteur3D(milieu.x, LimitPlus.y, LimitPlus.z);
    for(int i = 0; i<ElementsInside.size(); i++){
      if(isCorpsInside(NewLimitMinus, NewLimitPlus, ElementsInside.get(i))){
        ElemInsidePart.add(ElementsInside.get(i));
      }
    }
    enfants.add(new OcTree(ElemInsidePart,NewLimitMinus,NewLimitPlus,profondeur+1));
    
    //cube haut-droite-près
    ElemInsidePart = new ArrayList<CorpsRigide>();
    NewLimitMinus = new Vecteur3D(milieu.x, milieu.y, LimitMinus.z);
    NewLimitPlus = new Vecteur3D(LimitPlus.x, LimitPlus.y, milieu.z);
    for(int i = 0; i<ElementsInside.size(); i++){
      if(isCorpsInside(NewLimitMinus, NewLimitPlus, ElementsInside.get(i))){
        ElemInsidePart.add(ElementsInside.get(i));
      }
    }
    enfants.add(new OcTree(ElemInsidePart,NewLimitMinus,NewLimitPlus,profondeur+1));
    
    //cube haut-droite-loin
    ElemInsidePart = new ArrayList<CorpsRigide>();
    NewLimitMinus = new Vecteur3D(milieu.x, milieu.y, milieu.z);
    NewLimitPlus = new Vecteur3D(LimitPlus.x, LimitPlus.y, LimitPlus.z);
    for(int i = 0; i<ElementsInside.size(); i++){
      if(isCorpsInside(NewLimitMinus, NewLimitPlus, ElementsInside.get(i))){
        ElemInsidePart.add(ElementsInside.get(i));
      }
    }
    enfants.add(new OcTree(ElemInsidePart,NewLimitMinus,NewLimitPlus,profondeur+1));
  }
  
  void AddElement(CorpsRigide corps)
  {
    if(isCorpsInside(LimitMinus,LimitPlus,corps))
    {
      ElementsInside.add(corps);
      if(!isFeuille)
      {
        for(int i = 0; i<8; i++)
        {
          enfants.get(i).AddElement(corps);
        }
      }
      else
      {
        if(ElementsInside.size() > 2 && profondeur < 5) Divide();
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
        for(int i = 0; i<8; i++)
        {
          enfants.get(i).RemoveElement(corps);
          if(enfants.get(i).ElementsInside.size() > 0) shouldTrim = false;
        }
        if(shouldTrim) isFeuille = true;
      }
    }
  }
  
  void DetectCollision(ArrayList<CorpsRigide[]> paires)
  {
    if(isFeuille)
    {
      for(int i = 0; i<ElementsInside.size(); i++)
      {
        for(int j = i+1; j<ElementsInside.size(); j++)
        {
          CorpsRigide a = ElementsInside.get(i);
          CorpsRigide b = ElementsInside.get(j);
          if(a.volume.DetectCollision(b.volume) && !dejaPresente(paires, a, b))
          {
            paires.add(new CorpsRigide[]{a, b});
          }
        }
      }
    }
    else
    {
      for(int i = 0; i<8; i++)
      {
        enfants.get(i).DetectCollision(paires);
      }
    }
  }
  
  boolean dejaPresente(ArrayList<CorpsRigide[]> paires, CorpsRigide a, CorpsRigide b)
  {
    for(CorpsRigide[] p : paires)
    {
      if((p[0] == a && p[1] == b) || (p[0] == b && p[1] == a)) return true;
    }
    return false;
  }
  
  boolean isCorpsInside(Vecteur3D LimitMinus, Vecteur3D LimitPlus, CorpsRigide corps){
    Vecteur3D c = corps.volume.Centre();
    float dx = max(LimitMinus.x - c.x, 0, c.x - LimitPlus.x);
    float dy = max(LimitMinus.y - c.y, 0, c.y - LimitPlus.y);
    float dz = max(LimitMinus.z - c.z, 0, c.z - LimitPlus.z);
    return dx*dx + dy*dy + dz*dz <= corps.volume.range * corps.volume.range;
  }
  
  void Display()
  {
    if(!isFeuille)
    {
      for(int i = 0; i<8; i++) enfants.get(i).Display();
      return;
    }
    if(ElementsInside.size() == 0) return;
    Vecteur3D milieu = LimitMinus.GetAdd(LimitPlus).GetDivide(2);
    pushMatrix();
    translate(milieu.x, milieu.y, milieu.z);
    noFill();
    stroke(0, 0, 220);
    strokeWeight(1);
    box(LimitPlus.x - LimitMinus.x, LimitPlus.y - LimitMinus.y, LimitPlus.z - LimitMinus.z);
    popMatrix();
  }
    
}
