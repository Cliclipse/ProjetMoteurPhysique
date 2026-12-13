class Vecteur3D {
  float x, y, z;
  
  Vecteur3D(float tx , float ty , float tz){ // coordonnées mises e float
    x = tx;
    y = ty;
    z = tz;
  }
  
   Vecteur3D(){ // coordonnées mises e float
    x = 0;
    y = 0;
    z = 0;
  }
  
  // addition de vecteurs
  void Add(Vecteur3D vector) {
    x += vector.x;
    y += vector.y;
    z += vector.z;
  }
  
  
  // Soustraction de vecteurs
  void Substract(Vecteur3D vector) {
    x -= vector.x;
    y -= vector.y;
    z -= vector.z;
  }
  
  // Multiplication avec un coef
  void Multiply(float coef) {
    x *= coef;
    y *= coef;
    z *= coef;
  }
  
  // Division avec un coef
  void Divide(float coef) {
    x /= coef;
    y /= coef;
    z /= coef;
  }
  
  //Produit Scalaire
  float ProdScalaire(Vecteur3D vector){
    float result = this.x * vector.x + this.y * vector.y + this.z * vector.z;
    return result;
  }
  
   //Produit Vectoriel
  Vecteur3D ProdVectoriel(Vecteur3D vector){
    Vecteur3D result = new Vecteur3D(0,0,0);
    result.x = this.y * vector.z - vector.y * this.z;
    result.y = this.z * vector.x - vector.z * this.x;
    result.z = this.x * vector.y - vector.x * this.y;
    return result;
  }
  
  //Norme
  float NormeCarre(){
    float result = this.x * this.x + this.y * this.y + this.z * this.z;
    return result; 
  }
  
  float Norme(){
    return(sqrt(this.NormeCarre()));
  }

  void Normalised(){
    if (this.Norme() != 0){
      this.Divide(this.Norme());
    }
  }
  
  boolean Egal(Vecteur3D v){
    return (abs(this.x - v.x) < 0.0001 && abs(this.y - v.y) < 0.0001 && abs(this.z - v.z) < 0.001);
  }
  
  Vecteur3D GetAdd(Vecteur3D vector) {
    float x = this.x + vector.x;
    float y = this.y + vector.y;
    float z = this.z + vector.z;
    return new Vecteur3D(x , y , z);
  }   
  
    Vecteur3D GetSubstract(Vecteur3D vector) {
    float x = this.x - vector.x;
    float y = this.y - vector.y;
    float z = this.z - vector.z;
    return new Vecteur3D(x , y , z);
  }   
  
  Vecteur3D GetMultiply(float vector) {
    float x = this.x * vector;
    float y = this.y * vector;
    float z = this.z * vector;
    return new Vecteur3D(x , y , z);
  }   
  
    Vecteur3D GetDivide(float vector) {
    float x = this.x / vector;
    float y = this.y / vector;
    float z = this.z / vector;
    return new Vecteur3D(x , y , z);
  }   
  
  void Reset(){
    this.x = 0;
    this.y = 0;
    this.z = 0;
  }
  
  Quaternion GetRotationQuaternion(float theta)
  {
    Vecteur3D n = new Vecteur3D(x,y,z);
    n.Normalised();
    float arg = theta/2; 
    float new_r = cos(arg);
    float new_i = n.x * sin(arg);
    float new_j = n.y * sin(arg);
    float new_k = n.z * sin(arg);
    return new Quaternion(new_r, new_i, new_j, new_k);
  }
}
