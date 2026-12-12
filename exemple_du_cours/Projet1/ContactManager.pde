class ContactManager{
  
  
  //Renvoie la liste des coins qui ont dépassé le plan
  ContactData BoxPlanContact(CorpsRigide box, Plan plan) {
    ArrayList<Particule> contacts = new ArrayList<Particule>();
    for (int i = 0; i < 8; i++) {
      float d = plan.distance(box.ElemDeMasse[i]);
      if (d < 0) contacts.add(box.ElemDeMasse[i]);
    }
    ContactData contactData = new ContactData(contacts);
    return contactData;
}
