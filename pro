tache=[]
def Ajouter():
    identifiant = input("Entrez l'identifiant : ")
    titre = input("Entrez le titre : ")
    Description = input("Entrez la description : ")
    responsable = input("Entrez le responsable : ")
    priorite = input("Entrez la priorité : ")
    date_fin = input("Entrez la date de fin (format YYYY-MM-DD) : ")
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

