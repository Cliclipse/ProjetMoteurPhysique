class VolumeEnglobant{
  CorpsRigide corps; 
  float range;
  
  VolumeEnglobant(CorpsRigide corps){
    this.corps = corps;
    this.range = sqrt(corps.Longueur*corps.Longueur + corps.Largeur*corps.Largeur + corps.Hauteur*corps.Hauteur) / 2;
  }
  
  Vecteur3D Centre(){
    return corps.GeometricalCenter;
  }
  
  boolean DetectCollision(VolumeEnglobant other){
    if(other.Centre().GetSubstract(Centre()).Norme() < range+other.range) return (true);
    else return(false);
  }
}
