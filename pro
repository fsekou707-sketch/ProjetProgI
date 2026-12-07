import datetime
tache=[]
def Ajouter():
    while True:
        identifiant = input("Entrez l'identifiant : ").strip()
        if not identifiant:
            print("L'identifiant ne peut pas etre vide.")
            continue
        if any(taches["identifiant"] == identifiant for taches in tache):
            print("Cet identifiant existe deja.")
            continue
        if not identifiant.isdigit():
            print("L'identifiant doit etre un nombre.")
            continue
        titre = input("Entrez le titre : ")
        Description = input("Entrez la description : ")
        responsable = input("Entrez le responsable : ")
        while True:
           print(f"    a.faible ")
           print(f"    b.moyenne ")
           print(f"    c.elevée ")
           priorite = input("Entrez la priorité : ").lower()
           if priorite == "a":
               priorite = "faible"
               break
           elif priorite == "b":
               priorite = "moyenne"
               break
           elif priorite == "c":
               priorite = "elevée"
               break
           else:
               print("Option invalide.")
               continue  
           break 
        while True:
          date_fin = input("Entrez la date de fin (format YYYY-MM-DD) : ")
          try:
              date_fin = datetime.datetime.strptime(date_fin, "%Y-%m-%d").date()
              break
          except ValueError:
              print("Format de date invalide. Veuillez entrer la date au format YYYY-MM-DD.")
              continue
        statut = input("Entrez le statut : ")
        taches={
          "identifiant": identifiant,
          "titre": titre,
          "Description": Description,
          "responsable": responsable,
          "priorite": priorite,
          "date_fin": date_fin,
          "statut": statut
         }
        tache.append(taches)
        break
    print(tache)
def Menu():
    print("1. Ajouter une tâche")
    print("2. Afficher les tâches")
    print("3.Rechercher une tâche")
    print("4. Modifier une tâche")
    print("5. Metre à jour le statut d'une tâche")
    print("6. Supprimer une tâche")
    print("7. Afficher un résumé des tâches")
    print("8. Quitter")
    choix = input("Choisissez une option : ")
    if choix == "1":
     while True:
      Ajouter()
      break
Menu()
def afficher_taches(tache):
   print("____Listes des taches___")
   if len(tache)==0:
      print("Aucune taches enregistrer")
   else:
      for cle,valeur in tache.items():
         print(cle,":",valeur)   


