class Contact{
  CorpsRigide a;
  CorpsRigide b; //null pour un plan (sol)
  Vecteur3D point; // point d'impact R = Q - t*n
  Vecteur3D normale; // normale du contact, dirigée vers a
  float penetration; // interpénétration t

  Contact(CorpsRigide a, CorpsRigide b, Vecteur3D point, Vecteur3D normale, float penetration){
    this.a = a;
    this.b = b;
    this.point = point;
    this.normale = normale;
    this.penetration = penetration;
  }
}
