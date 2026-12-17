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
        while True:
          print(f"    1. À faire ")
          print(f"    2. En cours ")
          print(f"    3. Terminée ")
          statut = input("Entrez le statut : ")
          if statut == "1":
              statut = "À faire"
              break
          elif statut == "2":
              statut = "En cours"
              break
          elif statut == "3":
              statut = "Terminée"
              break
          else:
              print("Option invalide.")
              continue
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
        print("Tache ajoutée avec succès !")
        break
def Menu():
    print("=========================================")
    print("        Gestionnaire de Tâches           ")
    print("=========================================")
    print("1. Ajouter une tâche")
    print("2. Afficher les tâches")
    print("3. Rechercher une tâche")
    print("4. Modifier une tâche")
    print("5. Metre à jour le statut d'une tâche")
    print("6. Supprimer une tâche")
    print("7. Afficher un résumé des tâches")
    print("8. Quitter")
    print("=========================================")
def afficher_taches(tache):
   print("____Listes des taches___")
   if not tache:
      print("Aucune taches enregistrer")
   else:
      for taches in tache:
         print("-----------------------------")
         print("Identifiant :", taches["identifiant"])
         print("Titre :", taches["titre"])
         print("Description :", taches["Description"])
         print("Responsable :", taches["responsable"])
         print("Priorité :", taches["priorite"])
         print("Date limite :", taches["date_fin"])
         print("Statut :", taches["statut"])

def Rechercher():
    mot_cle = input("Entrez un mot-clé à rechercher : ").strip().lower()

    if not mot_cle:
        print("Veuillez entrer un mot-clé.")
        return

    resultat = []

    for taches in tache:
        if (mot_cle in taches["titre"].lower() or
            mot_cle in taches["Description"].lower()):
            resultat.append(taches)

    if len(resultat) == 0:
        print("Aucune tâche trouvée.")
    else:
        print("\n===== RÉSULTAT DE LA RECHERCHE =====")
        for taches in resultat:
            print("-----------------------------")
            print("Identifiant :", taches["identifiant"])
            print("Titre :", taches["titre"])
            print("Description :", taches["Description"])
            print("Responsable :", taches["responsable"])
            print("Priorité :", taches["priorite"])
            print("Date limite :", taches["date_fin"])
            print("Statut :", taches["statut"])
        print("-----------------------------")

def Modifier():
    identifiant = input("Entrez l'identifiant de la tâche à modifier : ").strip()

    for taches in tache:
        if taches["identifiant"] == identifiant:

            print("\n===== MODIFICATION DE LA TÂCHE =====")
            print("Laissez vide si vous souhaitez conserver l'information actuelle.")

            titre = input("Nouveau titre (" + taches["titre"] + ") : ")
            if titre.strip():
                taches["titre"] = titre

            description = input("Nouvelle description (" + taches["Description"] + ") : ")
            if description.strip():
                taches["Description"] = description

            responsable = input("Nouveau responsable (" + taches["responsable"] + ") : ")
            if responsable.strip():
                taches["responsable"] = responsable

            while True:
                print("\nPriorité actuelle :", taches["priorite"])
                print("a. Faible")
                print("b. Moyenne")
                print("c. Élevée")
                priorite = input("Nouvelle priorité (Entrée pour conserver) : ").lower().strip()

                if priorite == "":
                    break
                elif priorite == "a":
                    taches["priorite"] = "faible"
                    break
                elif priorite == "b":
                    taches["priorite"] = "moyenne"
                    break
                elif priorite == "c":
                    taches["priorite"] = "élevée"
                    break
                else:
                    print("Option invalide. Réessayez.")

            while True:
                date_fin = input("Nouvelle date limite (YYYY-MM-DD, Entrée pour conserver) : ").strip()

                if date_fin == "":
                    break

                try:
                    taches["date_fin"] = datetime.datetime.strptime(date_fin, "%Y-%m-%d").date()
                    break
                except ValueError:
                    print("Date invalide. Utilisez le format YYYY-MM-DD.")

            while True:
                print("\nStatut actuel :", taches["statut"])
                print("   1. À faire")
                print("   2. En cours")
                print("3. Terminée")
                statut = input("Nouveau statut (Entrée pour conserver) : ").strip()

                if statut == "":
                    break
                elif statut == "1":
                    taches["statut"] = "À faire"
                    break
                elif statut == "2":
                    taches["statut"] = "En cours"
                    break
                elif statut == "3":
                    taches["statut"] = "Terminée"
                    break
                else:
                    print("Option invalide. Réessayez.")

            print("\nLa tâche a été modifiée avec succès !")
            return

    print("Aucune tâche trouvée avec cet identifiant.")

def MettreÀJour():
    print("Liste des taches:")
    for taches in tache:
        print(F"Identifiant: {taches['identifiant']}, Titre: {taches['titre']}, Statut: {taches['statut']}, Responsable: {taches['responsable']}, Priorité: {taches['priorite']}, Date limite: {taches['date_fin']}")

    identifiant : str
    identifiant = input("Entrez l'identifiant : ").strip()

    if not (identifiant and identifiant.isdigit()):
        print("Identifiant invalide.")
        return

    if any(taches["identifiant"] == identifiant for taches in tache):
        for taches in tache:
            if taches["identifiant"] == identifiant:   
                while True:
                    print("\nStatut actuel :", taches["statut"])
                    print("   a. À faire")
                    print("   b. En cours")
                    print("   c. Terminée")
                    statut = input("Veuillez entrez le statut de la tache (a = 'À faire', b = 'En cours', c = 'Terminée') : ")

                    if statut.lower() == "a":
                        taches["statut"] = "À faire"
                        break
                    elif statut.lower() == "b":
                        taches["statut"] = "En cours"          
                        break         
                    elif statut.lower() == "c":
                        taches["statut"] = "Terminée"
                        break
                    else:
                        print("Option invalide, veuillez réessayez.")

                print("Tache modifiée avec succès.")
    else:
        print("Aucune tâche trouvée avec cet identifiant.")

def SupprimerTache():
    print("Liste des taches:")
    while True:
     for taches in tache:
        print(F"Identifiant: {taches['identifiant']}, Titre: {taches['titre']}, Statut: {taches['statut']}, Responsable: {taches['responsable']},priorité: {taches['priorite']}, Date limite: {taches['date_fin']}")
        
     identifiant : str
     identifiant = input("Entrez l'identifiant : ").strip()
        
     if not (identifiant and identifiant.isdigit()):
        print("Identifiant invalide.")
        continue
     if any(taches["identifiant"] == identifiant for taches in tache):
        for taches in tache:
            if taches["identifiant"] == identifiant: 
                tache.remove(taches)
                print("Tache supprimée avec succès")
                return
                break
     else:
        print("Aucune tâche trouvée avec cet identifiant.")  
def afficher_resume():
    total_taches = len(tache)
    taches_a_faire = 0
    taches_en_cours = 0
    taches_terminees = 0
    for t in tache:
        if t["statut"] == "À faire":
            taches_a_faire += 1
        elif t["statut"] == "En cours":
            taches_en_cours += 1
        elif t["statut"] == "Terminée":
            taches_terminees += 1

    print("\n===== RÉSUMÉ DES TÂCHES =====")
    print(f"Total des tâches : {total_taches}")
    print(f"Tâches à faire : {taches_a_faire}")
    print(f"Tâches en cours : {taches_en_cours}")
    print(f"Tâches terminées : {taches_terminees}")
while True:
    Menu()
    choix = input("Choisissez une option : ")
    if choix == "1":
        Ajouter()
    elif choix == "2":
        afficher_taches(tache)
    elif choix == "3":
        Rechercher()
    elif choix == "4":
        Modifier()
    elif choix == "5":
        MettreÀJour()
    elif choix == "6":
        SupprimerTache()
    elif choix == "7":
        afficher_resume()
    elif choix == "8":
        print("Au revoir !")
        break
