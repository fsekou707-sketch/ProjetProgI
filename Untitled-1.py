
bibliothèque = []


def ajouter_un_livre(bibliothèque):
    while True:
        try:
            titre = input("Entrez le titre du livre : ")
            auteur = input("Entrez le nom de l'auteur : ")

            if not titre or not auteur:
                raise ValueError("Tous les champs doivent être remplis.")

        except ValueError as ve:
            print(f"Erreur : {ve}")

        else:
            break

    while True:
        try:
            année = int(input("Entrez l'année de publication : "))

            if année < 0:
                raise ValueError("L'année de publication doit être un nombre positif.")

        except ValueError as ve:
            print(f"Erreur : {ve}")

        else:
            break

    while True:
        try:
            disponible = input("Le livre est-il disponible ? (True/False) : ").lower()

            if disponible == "true":
                disponible = True
            elif disponible == "false":
                disponible = False
            else:
                raise ValueError("La valeur pour la disponibilité doit être 'True' ou 'False'.")

        except ValueError as ve:
            print(f"Erreur : {ve}")

        else:
            break

    livre = {
        "titre": titre,
        "auteur": auteur,
        "année": année,
        "disponible": disponible
    }

    bibliothèque.append(livre)
    print("Livre ajouté avec succès.")


def emprunter_un_livre(bibliothèque):
    try:
        titre = input("Entrez le titre du livre que vous souhaitez emprunter : ").lower()

        for livre in bibliothèque:
            if livre["titre"].lower() == titre:
                if livre["disponible"]:
                    livre["disponible"] = False
                    print(f"Vous avez emprunté '{livre['titre']}' avec succès.")
                else:
                    print(f"Désolé, '{livre['titre']}' n'est pas disponible pour le moment.")
                return

        raise ValueError("Le livre n'existe pas dans la bibliothèque.")

    except ValueError as ve:
        print(f"Erreur : {ve}")


def retourner_un_livre(bibliothèque):
    try:
        titre = input("Entrez le titre du livre que vous souhaitez retourner : ").lower()

        for livre in bibliothèque:
            if livre["titre"].lower() == titre:
                if not livre["disponible"]:
                    livre["disponible"] = True
                    print(f"Vous avez retourné '{livre['titre']}' avec succès.")
                else:
                    print(f"'{livre['titre']}' est déjà disponible dans la bibliothèque.")
                return

        raise ValueError("Le livre n'existe pas dans la bibliothèque.")

    except ValueError as ve:
        print(f"Erreur : {ve}")


def afficher_les_livres(bibliothèque):
    try:
        trouve = False

        for livre in bibliothèque:
            if livre["disponible"]:
                print(f"Titre : {livre['titre']}, Auteur : {livre['auteur']}, Année : {livre['année']}, Disponible : {livre['disponible']}")
                trouve = True

        if not trouve:
            raise ValueError("Aucun livre n'est disponible pour le moment.")

    except ValueError as ve:
        print(f"Erreur : {ve}")


def afficher_les_livres_empruntés(bibliothèque):
    try:
        trouve = False

        for livre in bibliothèque:
            if not livre["disponible"]:
                print(f"Titre : {livre['titre']}, Auteur : {livre['auteur']}, Année : {livre['année']}, Disponible : {livre['disponible']}")
                trouve = True

        if not trouve:
            raise ValueError("Aucun livre n'a été emprunté pour le moment.")

    except ValueError as ve:
        print(f"Erreur : {ve}")


while True:

    print("\nMenu de la bibliothèque :")
    print("1. Ajouter un livre")
    print("2. Emprunter un livre")
    print("3. Retourner un livre")
    print("4. Afficher les livres disponibles")
    print("5. Afficher les livres empruntés")
    print("6. Quitter")

    choix = input("Entrez votre choix (1-6) : ")

    if choix == "1":
        ajouter_un_livre(bibliothèque)

    elif choix == "2":
        emprunter_un_livre(bibliothèque)

    elif choix == "3":
        retourner_un_livre(bibliothèque)

    elif choix == "4":
        afficher_les_livres(bibliothèque)

    elif choix == "5":
        afficher_les_livres_empruntés(bibliothèque)

    elif choix == "6":
        print("Merci d'avoir utilisé la bibliothèque. Au revoir !")
        break

    else:
        print("Choix invalide. Veuillez réessayer.")
