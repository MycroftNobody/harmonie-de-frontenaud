#!/bin/bash
cd "$(dirname "$0")"

echo "=========================================="
echo "   MISE A JOUR DU SITE HARMONIE"
echo "=========================================="
echo ""
read -p "Nom de la modification : " message

if [ -z "$message" ]; then
  message="Mise à jour du site"
fi

echo ""
echo "Envoi vers GitHub en cours..."
git add .
git commit -m "$message"
git push origin main

echo ""
echo "=========================================="
echo "   TERMINE ! Le site a ete mis a jour."
echo "=========================================="
read -p "Appuyez sur Entree pour fermer..."
