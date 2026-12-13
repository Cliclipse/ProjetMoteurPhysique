class ContactManager{
  float restitution = 0.4;
  
  //Renvoie la liste des coins qui ont dépassé le plan
  ContactData BoxPlanContact(CorpsRigide box, Plan plan) {
    ArrayList<Contact> contacts = new ArrayList<Contact>();
    for (int i = 1; i <= 8; i++) {
      Vecteur3D Q = box.ElemDeMasse.get(i).Position;
      float d = plan.distance(Q);
      if (d < 0) {
        Vecteur3D R = Q.GetSubstract(plan.vecteurNormal.GetMultiply(d)); // R = Q - d*n
        contacts.add(new Contact(box, null, R, plan.vecteurNormal, -d));
      }
    }
    ContactData contactData = new ContactData(contacts);
    return contactData;
  }
  
  /*ContactData BoxBoxContact(CorpsRigide box1, CorpsRigide box2) {
    ArrayList<Contact> contacts = new ArrayList<Contact>();
    ArrayList<Plan> plans = box2.GetPlans();
    boolean collision = true;
    for (Plan plan : plans ){
      for (int i = 1; i <= 8; i++) {
        Vecteur3D Q = box1.ElemDeMasse.get(i).Position;
        float d = plan.distance(Q);
        if (d < 0) {
          collision = true;
          Vecteur3D R = Q.GetSubstract(plan.vecteurNormal.GetMultiply(d)); // R = Q - d*n
          contacts.add(new Contact(box1, null, R, plan.vecteurNormal, -d));
        }
        collision = collision || (d<0);
      }
    }
    if(collision){
      ContactData contactData = new ContactData(contacts);
      return contactData;
    }
    return null;
  }*/
  ContactData BoxBoxContact(CorpsRigide box1, CorpsRigide box2) {
    ArrayList<Contact> contacts = new ArrayList<Contact>();
    ArrayList<Plan> plans = box2.GetPlans();

    Plan face = plans.get(0);
    for (Plan plan : plans) {
      if (plan.distance(box1.GeometricalCenter) > face.distance(box1.GeometricalCenter)) face = plan;
    }
    for (int i = 1; i <= 8; i++) {
      Vecteur3D Q = box1.ElemDeMasse.get(i).Position;
      boolean dedans = true;
      for (Plan plan : plans) {
        if (plan.distance(Q) > 1) dedans = false;
      }
      float d = face.distance(Q);
      if (dedans && d < 0) {
        Vecteur3D R = Q.GetSubstract(face.vecteurNormal.GetMultiply(d)); // R = Q - d*n
        contacts.add(new Contact(box1, box2, R, face.vecteurNormal, -d));
      }
    }
    return new ContactData(contacts);
  }

   void Resoudre(ContactData data, float dt) {
    if (data.contactPoints.size() == 0) return;
    Vecteur3D pointMoyen = new Vecteur3D(0, 0, 0);
    float penetrationMax = 0;
    for (Contact c : data.contactPoints) {
      pointMoyen.Add(c.point);
      penetrationMax = max(penetrationMax, c.penetration);
    }
    //point moyen, ca tournait en faisant point par point
    pointMoyen.Divide(data.contactPoints.size());
    Contact c = data.contactPoints.get(0);
    Impulsion(new Contact(c.a, c.b, pointMoyen, c.normale, penetrationMax), dt);
    float invB = 0;
    if (c.b != null) invB = c.b.inverseMasse;
    float total = c.a.inverseMasse + invB;
    c.a.Deplacer(c.normale.GetMultiply(penetrationMax * c.a.inverseMasse / total));
    if (c.b != null) c.b.Deplacer(c.normale.GetMultiply(-penetrationMax * invB / total));
  }
  
  void Impulsion(Contact c, float dt) {
    Vecteur3D n = c.normale;
    Vecteur3D v = c.a.ElemDeMasse.get(9).Vitesse;
    Vecteur3D r = c.point.GetSubstract(c.a.gravityCenter);
    Vecteur3D vPoint = v.GetAdd(c.a.omega.ProdVectoriel(r)); // vitesse du point d'impact : v + ω x r
    Vecteur3D rb = null;
    if (c.b != null) {
      rb = c.point.GetSubstract(c.b.gravityCenter);
      vPoint.Substract(c.b.ElemDeMasse.get(9).Vitesse.GetAdd(c.b.omega.ProdVectoriel(rb))); // vitesse relative a - b
    }
    float vn = vPoint.ProdScalaire(n);
    if (vn >= 0) return;

    float e = restitution;
    if (-vn < 9.81 * rapportPixelMetre * dt * 2) e = 0; // contact au repos
    
    //rotation
    Matrix3 Jinv = c.a.JinvMonde();
    float rota = Jinv.Mv(r.ProdVectoriel(n)).ProdVectoriel(r).ProdScalaire(n);
    float somme = c.a.inverseMasse + rota;
    if (c.b != null) {
      somme += c.b.inverseMasse + c.b.JinvMonde().Mv(rb.ProdVectoriel(n)).ProdVectoriel(rb).ProdScalaire(n);
    }
    float K = -(1 + e) * vn / somme;
     v.Add(n.GetMultiply(K * c.a.inverseMasse));
    c.a.omega.Add(Jinv.Mv(r.ProdVectoriel(n.GetMultiply(K))));
    if (c.b != null) {
      c.b.ElemDeMasse.get(9).Vitesse.Add(n.GetMultiply(-K * c.b.inverseMasse));
      c.b.omega.Add(c.b.JinvMonde().Mv(rb.ProdVectoriel(n.GetMultiply(-K))));
    }

    if (c.b == null) {
      Vecteur3D vt = v.GetSubstract(n.GetMultiply(v.ProdScalaire(n))); // vitesse parallèle au sol
      v.Substract(vt.GetMultiply(0.1)); // frottement simple
      c.a.omega.Multiply(0.9); // rotation
    }
  }
}
