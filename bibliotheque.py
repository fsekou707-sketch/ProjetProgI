def ajouter_livre(bibliotheque, titre, auteur, annee):
    try:
        if not isinstance(titre, str) or not titre.strip():
            raise ValueError("Le titre et l'auteur sont obligatoires.")
        if not isinstance(auteur, str) or not auteur.strip():
            raise ValueError("Le titre et l'auteur sont obligatoires.")

        try:
            annee = int(annee)
        except (TypeError, ValueError):
            raise ValueError("L'année de publication doit être un entier positif.") from None
        if annee <= 0:
            raise ValueError("L'année de publication doit être un entier positif.")
    except (TypeError, ValueError) as erreur:
        print(f"Erreur : {erreur}")
        return False

    livre = {
        "titre": titre.strip(),
        "auteur": auteur.strip(),
        "annee_publication": annee,
        "disponible": True,
    }
    bibliotheque.append(livre)
    print(f"Le livre « {livre['titre']} » a été ajouté.")
    return True


def _chercher_livre(bibliotheque, titre):
    titre_recherche = titre.strip().casefold()
    for livre in bibliotheque:
        if livre["titre"].casefold() == titre_recherche:
            return livre
    raise LookupError(f"Le titre « {titre} » est introuvable.")


def emprunter_livre(bibliotheque, titre):
    try:
        livre = _chercher_livre(bibliotheque, titre)
    except LookupError as erreur:
        print(f"Erreur : {erreur}")
        return False

    if not livre["disponible"]:
        print(f"Erreur : « {livre['titre']} » n'est pas disponible.")
        return False

    livre["disponible"] = False
    print(f"Emprunt confirmé : « {livre['titre']} ».")
    return True


def retourner_livre(bibliotheque, titre):
    try:
        livre = _chercher_livre(bibliotheque, titre)
        if livre["disponible"]:
            raise ValueError(f"Le retour de « {livre['titre']} » est invalide : le livre n'est pas emprunté.")
    except (LookupError, ValueError) as erreur:
        print(f"Erreur : {erreur}")
        return False

    livre["disponible"] = True
    print(f"Retour confirmé : « {livre['titre']} » est de nouveau disponible.")
    return True


def afficher_livres_disponibles(bibliotheque):
    livres = [livre for livre in bibliotheque if livre["disponible"]]
    try:
        if not livres:
            raise LookupError("Aucun livre n'est disponible.")
    except LookupError as erreur:
        print(f"Erreur : {erreur}")
        return

    print("Livres disponibles :")
    for livre in livres:
        print(f"- {livre['titre']} — {livre['auteur']} ({livre['annee_publication']})")


def afficher_livres_empruntes(bibliotheque):
    livres = [livre for livre in bibliotheque if not livre["disponible"]]
    if not livres:
        print("Il n'y a aucun emprunt en cours.")
        return

    print("Livres empruntés :")
    for livre in livres:
        print(f"- {livre['titre']} — {livre['auteur']} ({livre['annee_publication']})")


def main():
    bibliotheque = []

    while True:
        print("\n===== GESTION DE LA BIBLIOTHÈQUE =====")
        print("1. Ajouter un livre")
        print("2. Emprunter un livre")
        print("3. Retourner un livre")
        print("4. Afficher les livres disponibles")
        print("5. Afficher les livres empruntés")
        print("6. Quitter")
        choix = input("Choisissez une option : ").strip()

        if choix == "1":
            titre = input("Titre : ")
            auteur = input("Auteur : ")
            annee = input("Année de publication : ")
            ajouter_livre(bibliotheque, titre, auteur, annee)
        elif choix == "2":
            emprunter_livre(bibliotheque, input("Titre à emprunter : "))
        elif choix == "3":
            retourner_livre(bibliotheque, input("Titre à retourner : "))
        elif choix == "4":
            afficher_livres_disponibles(bibliotheque)
        elif choix == "5":
            afficher_livres_empruntes(bibliotheque)
        elif choix == "6":
            print("Au revoir !")
            break
        else:
            print("Option invalide.")


if __name__ == "__main__":
    main()
