# Amazon Project

## Présentation du projet

Ce projet consiste à rendre progressivement fonctionnelle une version simplifiée du site Amazon à partir de templates HTML et CSS, en utilisant JavaScript puis React.

Il a également pour objectif de documenter mon apprentissage du développement web à travers l'historique des commits et les modifications apportées au projet.

Le projet est basé sur le tutoriel de 22 heures **JavaScript Tutorial Full Course — Beginner to Pro** de SuperSimpleDev.

[Tutoriel YouTube](https://www.youtube.com/watch?v=EerdGm-ehJQ&t=39544s)

La chaîne propose également des tutoriels consacrés à React dans d'autres vidéos.

l'évolution du projet peut-être trackés à travers l'évolution progressive du README à chaque commit. 

---

## Préambule — Connaissances préalables au projet Amazon

Avant de commencer la partie du tutoriel consacrée au projet Amazon, les notions déjà étudié sont les suivantes :

### HTML et CSS
- Structure et utilisation du HTML.
- Mise en forme avec CSS.

### Fondamentaux JavaScript
- Variables : `const` et `let`.
- Types de données fondamentaux.
- Booléens et instructions conditionnelles (`if`, `else`).
- Fonctions.
- Objets et propriétés.

### Tableaux et boucles
- Tableaux (`Array`).
- Boucles `for`.
- Méthode `forEach()`.

### Fonctions avancées
- Fonctions fléchées (*arrow functions*) : `() => {}`.

### Manipulation du DOM
- Manipulation simple des éléments HTML avec JavaScript.

---

## Historique du développement

### Commit initial — Mise en place du projet

**État du projet :**

- Version simplifiée d'Amazon contenant trois articles.
- Présence d'un template de barre de navigation et des éléments visuels des produits.
- Interface construite à partir de HTML et CSS.
- Aucune fonctionnalité opérationnelle à ce stade.
- Installation de l'extension Live Server dans Visual Studio Code pour visualiser les modifications du site en temps réel.

### Deuxième commit — Génération dynamique des produits

**Modifications apportées :**

- Création d'un tableau `products` contenant trois objets représentant les articles.
- Définition des propriétés de chaque produit :
  - `image` : chemin vers l'image.
  - `name` : nom du produit.
  - `rating.stars` : note moyenne.
  - `rating.count` : nombre d'évaluations.
  - `priceCents` : prix exprimé en centimes.
- Utilisation de `forEach()` pour parcourir le tableau.
- Construction du HTML des produits à partir d'une chaîne de caractères `productsHTML`.
- Utilisation des *template literals* et de `${}` pour intégrer les propriétés des objets dans le HTML.
- Calcul du nom du fichier d'image correspondant à la note du produit à partir de `product.rating.stars * 10`.
- Conversion des prix en centimes vers un affichage en dollars avec deux décimales grâce à `toFixed(2)`.
- Utilisation de `document.querySelector()` pour sélectionner le conteneur `.js-products-grid`.
- Utilisation de `innerHTML` pour insérer le HTML généré dans la page.
- Ajout de la classe `js-products-grid` dans le fichier HTML.

### Troisième commit — Séparation des données et préparation du panier

**Modifications apportées** :

Création du fichier data/products.js pour stocker les données des produits indépendamment du code d'affichage.

Remplacement du tableau initial de trois produits par un catalogue plus complet.

Ajout de nouvelles propriétés aux objets products :

id : identifiant unique de chaque produit.

keywords : tableau de mots-clés associés au produit.

type : catégorie spécifique de certains produits.

sizeChartLink : chemin vers le guide des tailles pour certains vêtements.

Création du fichier data/cart.js pour gérer les données du panier.

Initialisation d'un tableau vide cart destiné à contenir les produits ajoutés au panier.

Ajout des fichiers data/cart.js et data/products.js dans le HTML à l'aide de balises <script>.

Chargement des fichiers de données avant scripts/amazon.js afin de rendre leurs variables accessibles au script principal.

Ajout de la classe js-add-to-cart aux boutons « Add to Cart » pour permettre leur sélection en JavaScript.

Ajout de l'attribut personnalisé data-product-id="${product.id}" aux boutons pour associer chaque bouton à l'identifiant du produit correspondant.

Introduction des attributs HTML data-* pour stocker des informations exploitables ultérieurement en JavaScript.

**Évolution du projet :**

Les données des produits sont désormais séparées de la logique d'affichage et regroupées dans un fichier JavaScript dédié. Le catalogue a été enrichi avec de nouveaux produits récupérés depuis le tutoriels avec des identifiants uniques. Une première structure de panier a été créée, et les boutons « Add to Cart » sont désormais associés à leurs produits respectifs, préparant ainsi l'implémentation de l'ajout au panier.


## Source

**SuperSimpleDev — JavaScript Tutorial Full Course (Beginner to Pro)**

https://www.youtube.com/watch?v=EerdGm-ehJQ&t=39544s