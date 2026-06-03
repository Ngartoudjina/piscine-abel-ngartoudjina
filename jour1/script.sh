#!/bin/bash

# 1. Verifier si python est installer sur mon ordinateur
echo ">> Verification de l'installation de python"
if command -v python3 > /dev/null;then
	echo "[OK] $(python3 --version)"
else
	echo "[ERREUR] python n'est pas installé sur cet ordinateur"
	exit 1
fi

# 2. Creer le dossier ama_piscine s'il n'existe pas

echo ">>Creation du dossier ama_piscine"
if [ -d ama_piscine ];then
	echo "[AVERTISSEMENT] ama_piscine existe deja, on continue."
else
	mkdir ama_piscine
fi

cd ama_piscine

# 3. Creer les sous dossiers et fichiers
echo ">> Creation des dossiers et fichiers"

mkdir -p jour1 jour2 jour3

touch jour1/donnees.csv jour1/script.sh jour1/rapport.md jour1/notes.txt

# 4. Ecrire dans notes.txt
echo ">>Ecriture dans notes.txt"
echo "AMA - Piscine Cohorte 2 - Jour 1" > jour1/notes.txt
echo "Etudiant : Abel" >> jour1/notes.txt
echo "Date : $(date +%d/%m/%Y)" >> jour1/notes.txt
echo "Statut : En cours" >> jour1/notes.txt

# 5. Inspection de notes.txt (premiere ligne, derniere ligne, nombre de ligne et une petite recherche)
echo ">> Inspection de notes.txt"
echo "Premiere ligne : $(head -n 1 jour1/notes.txt)"
echo "Derniere ligne : $(tail -n 1 jour1/notes.txt)"
echo "Nombre de ligne : $(wc -l < jour1/notes.txt)"

echo "Rechercher le mot Statut"
grep "Statut" jour1/notes.txt

# 6. Copier, renommer, deplacer et supprimer
echo ">>Copie, renommage, deplacement, suppression..."
cp jour1/notes.txt jour2/
cp jour1/notes.txt jour3/

mv jour1/donnees.csv jour1/resultats_jour1.csv
mv jour1/rapport.md jour2/
rm jour1/script.sh

ls -l jour1/ jour2/ jour3/

# 7. Rechercher des fichiers dans l'arborescence
echo "recherche des fichiers .txt et 'notes'"
find . -name "*.txt"
find . -name "*notes*"

# 8. Liste des librairies dans un fichier
echo ">>Generation de librairies.txt"
pip list > jour1/librairies.txt 2>/dev/null

# 9. Verifier numpy, scipy, sympy
echo ">>Verification des librairies"

for lib in numpy scipy sympy;do
	if python3 -c "import $lib" 2>/dev/null;then
		echo "[OK] $lib"
	else
		echo "[MANQUANTE] $lib"
	fi
done

# 10. Recapitulatif final
echo "Recapitulatif : "
ls -R
echo "---notes.txt---"
cat jour1/notes.txt

