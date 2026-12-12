class ContactManager{
  
  
  //Renvoie la liste des coins qui ont dépassé le plan
  ContactData BoxPlanContact(CorpsRigide box, Plan plan) {
    ArrayList<Particule> contacts = new ArrayList<Particule>();
    for (int i = 1; i <= 8; i++) {
      float d = plan.distance(box.ElemDeMasse.get(i).Position);
      if (d < 0) contacts.add(box.ElemDeMasse.get(i));
    }
    ContactData contactData = new ContactData(contacts);
    return contactData;
  }
}
