class VolumeEnglobant{
  Vecteur3D center;
  float range;
  
  VolumeEnglobant(CorpsRigide corps){
    this.center = corps.GeometricalCenter;
    if(corps.Longueur > corps.Largeur){
      if(corps.Longueur > corps.Hauteur){
        this.range = corps.Longueur;
      }
      else{
        this.range = corps.Hauteur;
      }
    }
    else if(corps.Largeur > corps.Hauteur){
      this.range = corps.Largeur;
    }
    else{
      this.range = corps.Hauteur;
    }
  }
  
  boolean DetectCollision(VolumeEnglobant other){
    if(other.center.GetSubstract(center).Norme() < range+other.range) return (true);
    else return(false);
  }
}
