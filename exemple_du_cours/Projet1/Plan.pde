class Plan {
   Vecteur3D vecteurNormal;  // normale (normalisée)
   Vecteur3D point;  // un point du plan

  Plan(Vecteur3D point, Vecteur3D normale) {
    this.point = new Vecteur3D(point.x, point.y, point.z);
    this.vecteurNormal = new Vecteur3D(normale.x, normale.y, normale.z);
    this.vecteurNormal.Normalised();
}
  float distance(Vecteur3D q) {
  return q.GetSubstract(point).ProdScalaire(vecteurNormal);
}


}
