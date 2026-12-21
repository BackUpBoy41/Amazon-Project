# Amazon Project

## Présentation du projet

Ce projet consiste à rendre progressivement fonctionnelle une version simplifiée du site Amazon à partir de templates HTML et CSS, en utilisant JavaScript puis React.

Il a également pour objectif de documenter mon apprentissage du développement web à travers l'historique des commits et les modifications apportées au projet.

Le projet est basé sur le tutoriel de 22 heures **JavaScript Tutorial Full Course — Beginner to Pro** de SuperSimpleDev.

[Tutoriel YouTube](https://www.youtube.com/watch?v=EerdGm-ehJQ&t=39544s)

La chaîne propose également des tutoriels consacrés à React dans d'autres vidéos.

l'évolution du projet peut-être trackés à travers l'évolution progressive du README à chaque commit. 

adresse du site : https://amazon-project-javascript-vanilla.vercel.app/amazon.html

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

### Cinquième commit — Génération dynamique du panier et sauvegarde des données

**Modifications apportées :**

- Modification de `checkout.html` :
  - Suppression du contenu HTML statique présentant les produits du panier.
  - Préparation de la page pour générer dynamiquement le récapitulatif de commande.
- Développement de `scripts/checkout.js` :
  - Parcours des produits du panier avec `forEach()`.
  - Recherche des informations complètes de chaque produit dans le tableau `products` à partir de son identifiant.
  - Construction dynamique du HTML des articles à l'aide des *template literals*.
  - Affichage des images, noms, prix et quantités des produits.
  - Ajout de classes CSS dynamiques permettant d'identifier individuellement les éléments du panier.
  - Ajout de la classe `js-delete-link` et de l'attribut `data-product-id` aux boutons « Delete » pour identifier le produit à supprimer.
- Modification de `data/cart.js` :
  - Initialisation du panier à partir des données enregistrées dans `localStorage`.
  - Définition d'un panier initial lorsque aucune sauvegarde n'existe.
  - Création de la fonction `saveToStorage()` pour enregistrer le panier avec `JSON.stringify()`.
  - Sauvegarde automatique du panier après l'ajout d'un produit.
  - Ajout de la fonction `removeFromCart(productId)` pour supprimer un produit du panier.
  - Mise à jour du tableau `cart` et sauvegarde des modifications après une suppression.
- Création de `scripts/utils/money.js` :
  - Développement de la fonction `formatCurrency(priceCents)`.
  - Conversion des prix exprimés en centimes vers un affichage en dollars avec deux décimales.
  - Exportation de la fonction pour la réutiliser dans plusieurs fichiers JavaScript.
- Modification de `scripts/amazon.js` :
  - Importation de `formatCurrency()`.
  - Remplacement du calcul des prix directement dans le HTML par l'appel à cette fonction utilitaire.


### Sixième commit — Gestion des quantités et des options de livraison

**Modifications apportées :**

- Développement de la fonctionnalité de modification des quantités dans `scripts/checkout.js` :
  - Ajout des boutons « Update » et « Save » pour modifier la quantité d'un produit directement depuis le panier.
  - Utilisation de `addEventListener()` pour gérer les interactions avec ces boutons.
  - Utilisation de `classList.add()` et `classList.remove()` pour basculer entre l'affichage et la modification de la quantité.
  - Récupération de la nouvelle quantité à partir d'un champ `<input>`.
  - Création et utilisation de la fonction `updateQuantity(productId, newQuantity)` dans `data/cart.js`.
  - Mise à jour de la quantité affichée et du nombre total d'articles dans le panier.
- Finalisation de la suppression des produits depuis la page de commande :
  - Utilisation de `removeFromCart(productId)` pour supprimer un produit des données du panier.
  - Suppression de son élément HTML avec `.remove()`.
  - Actualisation du nombre total d'articles.
- Création du fichier `data/deliveryOptions.js` :
  - Définition d'un tableau `deliveryOptions` contenant trois options de livraison.
  - Association de chaque option à un identifiant `id`, un délai `deliveryDays` et un prix `priceCents`.
- Introduction de la bibliothèque externe `dayjs` :
  - Importation de la bibliothèque depuis une URL.
  - Utilisation de `dayjs().add()` pour calculer les dates de livraison.
  - Utilisation de `.format()` pour afficher les dates dans un format lisible.
- Création de la fonction `deliveryOptionsHTML(matchingProduct, cartItem)` :
  - Génération dynamique des options de livraison pour chaque produit.
  - Affichage des dates et des frais de livraison.
  - Affichage de la mention « FREE » pour les livraisons gratuites.
  - Utilisation de boutons radio regroupés par produit grâce à l'attribut `name`.
  - Utilisation d'une condition ternaire pour appliquer l'attribut `checked` à l'option de livraison sélectionnée.
- Association des produits du panier à leurs options de livraison :
  - Récupération de `cartItem.deliveryOptionId`.
  - Recherche de l'option correspondante dans `deliveryOptions`.
  - Calcul et affichage de la date de livraison propre à chaque produit.

### Septième commit — Préparation du récapitulatif de paiement

**Modifications apportées :**

- Mise en place de la structure HTML du récapitulatif de paiement dans `checkout.html`.
- Organisation du récapitulatif en plusieurs sections :
  - **Items** : nombre total d'articles et montant des produits.
  - **Shipping & handling** : frais de livraison.
  - **Total before tax** : montant total avant taxes.
  - **Estimated tax (10%)** : estimation des taxes.
  - **Order total** : montant final de la commande.
- Utilisation des classes CSS `payment-summary-row` et `payment-summary-money` pour organiser l'affichage des montants.
- Ajout des classes `subtotal-row` et `total-row` pour distinguer les sous-totaux et le montant final.
- Présence du bouton « Place your order » destiné à la validation de la commande.

### Huitième commit — Modularisation du checkout et introduction aux tests unitaires

**Modifications apportées :**

- Création du module checkoutHeader.js pour générer dynamiquement l'en-tête de la page de paiement.
- Intégration du calcul de la quantité totale d'articles dans cet en-tête.
- Réorganisation de checkout.js pour coordonner les fonctions de rendu des différentes sections.
- Création d'un dossier tests/ pour accueillir les tests unitaires.
- Création de moneyTest.js afin de vérifier le fonctionnement de formatCurrency() à l'aide d'assertions simples.   
- Découverte de Jasmine et préparation de son intégration pour automatiser les tests.

### Neuvième commit — Programmation orientée objet et automatisation des tests

**Modifications apportées :**

- Refactorisation de data/products.js :
  - Création de la classe Product et de son constructeur.
  - Création de la classe Clothing, héritant de Product avec extends et super().
  - Déplacement du formatage des prix et de la génération du chemin des images d'évaluation dans les méthodes getPrice() et getStartUrl().
  - Redéfinition de extraInfoHTML() dans Clothing pour afficher un lien vers le guide des tailles.
  - Utilisation de map() pour transformer les données du catalogue en instances de Product ou de Clothing.
- Expérimentation d'une architecture orientée objet dans data/cart-oop.js :
  - Création de la classe Cart, regroupant les données et les méthodes de gestion du panier.
  - Utilisation de this pour accéder aux propriétés et méthodes d'une instance.
  - Introduction de l'encapsulation avec la propriété privée #localStorageKey et la méthode privée #loadFromStorage().
  - Paramétrage de la clé de stockage local par le constructeur.
- Refactorisation du panier existant dans data/cart.js :
  - Extraction et exportation de loadFromStorage() pour permettre la réinitialisation des données, notamment lors des tests.
  - Limitation de l'accès à saveToStorage() au module.
  - Renommage de updateQuantity() en updateCartItemQuantity().
  - Réutilisation de calculateCartQuantity() dans scripts/amazon.js pour centraliser le calcul du nombre d'articles.
- Intégration de Jasmine 5.1.1 et configuration de tests/tests.html pour exécuter les tests dans le navigateur.
  - moneyTests.js : trois tests portant sur la conversion monétaire, la valeur nulle et l'arrondi.
  - cartTests.js : deux tests portant sur l'ajout d'un produit existant et d'un nouveau produit au panier.
  - orderSummaryTests.js : un test portant sur le rendu des articles et la quantité affichée.
  - Utilisation de describe(), it() et expect() pour structurer les suites et leurs assertions.
  - Utilisation de spyOn() et and.callFake() pour simuler les interactions avec localStorage.
  - Vérification du nombre d'appels à localStorage.setItem() avec toHaveBeenCalledTimes().
  - Ajout de classes HTML facilitant la sélection des éléments du panier lors des tests du DOM.

  ### Dixième commit — Programmation asynchrone et finalisation du parcours utilisateur

**Modifications apportées :**

- Introduction des requêtes HTTP vers une API externe :
  - Utilisation de XMLHttpRequest.
  - Utilisation de Fetch et des Promises.
  - Utilisation de async/await pour coordonner le chargement des données.
  - Génération du catalogue après récupération des produits.

- Finalisation du processus de commande :
  - Création du module data/orderStorage.js.
  - Transformation du contenu du panier en commande.
  - Génération d'un identifiant unique avec crypto.randomUUID().
  - Conservation des informations relatives aux produits,
    aux quantités, au montant et aux dates de livraison.
  - Persistance des commandes dans le localStorage.
  - Réinitialisation du panier après validation.

- Développement de scripts/orders.js :
  - Récupération des commandes enregistrées.
  - Génération dynamique de leur affichage.
  - Réutilisation des templates HTML existants.

**Évolution du projet :**

Cette dernière étape introduit la communication avec une API
externe et la programmation asynchrone. Elle permet également
de finaliser le parcours utilisateur entre le catalogue,
le panier et l'historique des commandes.

## État final du projet

Le projet constitue une démonstration fonctionnelle des
principales mécaniques d'une application e-commerce en
JavaScript Vanilla :

- Chargement dynamique d'un catalogue de produits.
- Gestion du panier et des quantités.
- Sélection des options de livraison.
- Calcul des frais et du montant total.
- Simulation de la validation des commandes.
- Persistance locale du panier et des commandes.

## Lancement du projet

Ouvrir javascript-amazon-project/amazon.html à l'aide
d'un serveur HTTP local, par exemple Live Server.

## Limites de la démonstration

Le catalogue dépend d'une API pédagogique externe fournie
par SuperSimpleDev. Son temps de réponse peut occasionner
un délai de chargement de plusieurs secondes. 

Les commandes sont simulées et conservées dans le navigateur.
Aucun paiement réel ni suivi logistique n'est effectué.

La barre de recherche et le bouton « Buy it again » de la page
des commandes ne sont pas fonctionnels.

Les tests présents sont à titre de découverte et ne constituent
pas une véritable couverture de tests.

## Source

**SuperSimpleDev — JavaScript Tutorial Full Course (Beginner to Pro)**

https://www.youtube.com/watch?v=EerdGm-ehJQ&t=39544s