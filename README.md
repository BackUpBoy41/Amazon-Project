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

### Quatrième commit — Modularisation du JavaScript et gestion des quantités du panier

**Modifications apportées :**

- Introduction des modules JavaScript ES6 avec `import` et `export`.
- Exportation du tableau `products` depuis `data/products.js`.
- Exportation du tableau `cart` depuis `data/cart.js`.
- Création de la fonction `addToCart(productId, quantity)` dans `data/cart.js` :
  - Recherche d'un produit déjà présent dans le panier.
  - Augmentation de sa quantité si le produit existe déjà.
  - Ajout d'un nouvel objet au panier dans le cas contraire.
- Importation de `products`, `cart` et `addToCart()` dans `scripts/amazon.js`.
- Utilisation de `type="module"` dans les balises `<script>` du fichier HTML pour activer les modules JavaScript.
- Ajout d'une classe dynamique `js-quantity-selector-${product.id}` aux menus déroulants de sélection des quantités.
- Utilisation de `document.querySelector()` pour récupérer le menu déroulant correspondant au produit sélectionné.
- Utilisation de `.value` et `Number()` pour récupérer et convertir la quantité choisie en nombre.
- Appel de `addToCart(productId, quantity)` lors du clic sur le bouton « Add to Cart ».
- Création de la fonction `updateCartQuantity()` :
  - Parcours du tableau `cart` avec `forEach()`.
  - Addition des quantités des produits présents dans le panier.
  - Mise à jour de l'affichage du nombre total d'articles avec `innerHTML`.
- Ajout de la classe `js-cart-quantity` à l'élément HTML affichant le nombre d'articles du panier.

**Évolution du projet :**

Le projet adopte une architecture JavaScript modulaire, permettant de séparer les données des produits, la gestion du panier et la logique d'affichage. L'utilisateur peut désormais sélectionner une quantité pour chaque produit et l'ajouter au panier. Le nombre total d'articles est calculé et affiché dynamiquement dans l'en-tête du site.

## Source

**SuperSimpleDev — JavaScript Tutorial Full Course (Beginner to Pro)**

https://www.youtube.com/watch?v=EerdGm-ehJQ&t=39544s