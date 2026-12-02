#import "@preview/touying:0.8.1": *
#import "@local/ceanema:0.3.0": *

#let slide-image(path) = image(path, width: 100%, height: 100%, fit: "cover")

#show: ceanema.with(
  config-info(
    authors: (
      (
        name: "CEA SACLAY",
        email: "nathalie.guillaume@cea.fr",
        affiliations: ("91191 Gif-sur-Yvette Cedex, France",),
        photo: slide-image("cover.svg"),
        cv: (
          "Lorem ipsum dolor sit amet, consectetuer adipiscing elit.",
          "Maecenas porttitor congue massa.",
        ),
      ),
    ),
    title: [Lorem ipsum dolor sit amet, consectetuer],
    subtitle: [Lorem ipsum dolor sit amet],
    short-title: [Lorem ipsum],
    conference: [Exemple de pied de page (A modifier dans l'onglet "Insertion"/"En-tête/Pied")],
    date: datetime(year: 2022, month: 10, day: 28),
    // Place images or text next to the CEA logo on the title and closing slides.
    extra-logos: none,
  ),
  lang: "fr",
)

// Diapositive de titre (pptx slide 1)
#title-slide()

// Titre image (pptx slide 2)
#title-slide(cover-image: slide-image("cover.svg"))

// Sommaire et Sommaire light (pptx slides 5-6)
#outline-slide(variant: "red")
#outline-slide(variant: "light")

// Titres de section (pptx slides 7-10)
= Lorem ipsum dolor sit amet
= Lorem ipsum dolor sit amet
= Lorem ipsum dolor sit amet
= Lorem ipsum dolor sit amet

// Titre et contenu (pptx slide 11)
== Lorem ipsum dolor

- Lorem ipsum dolor sit amet, consectetuer adipiscing elit. Maecenas porttitor congue massa. Lorem ipsum dolor sit amet,
  - Lorem ipsum dolor sit amet, consectetuer adipiscing elit. Maecenas porttitor congue massa.
    - Lorem ipsum dolor sit amet, consectetuer adipiscing elit. Maecenas porttitor congue massa.
      - Lorem ipsum dolor sit amet, consectetuer adipiscing elit. Maecenas porttitor congue massa.
        - Lorem ipsum dolor sit amet, consectetuer adipiscing elit. Maecenas porttitor congue massa.

// Comparaison (pptx slide 13)
== Lorem ipsum dolor

#grid(
  columns: (1fr, 1fr),
  column-gutter: 2em,
  [
    === Exemple de sur-titre

    - Lorem ipsum dolor sit amet, consectetuer adipiscing elit. Maecenas porttitor congue massa. Lorem ipsum dolor sit amet,
      - Lorem ipsum dolor sit amet, consectetuer adipiscing elit. Maecenas porttitor congue massa.
        - Lorem ipsum dolor sit amet, consectetuer adipiscing elit. Maecenas porttitor congue massa.
          - Lorem ipsum dolor sit amet, consectetuer adipiscing elit. Maecenas porttitor congue massa.
  ],
  [
    === Exemple de sur-titre

    - Lorem ipsum dolor sit amet, consectetuer adipiscing elit. Maecenas porttitor congue massa. Lorem ipsum dolor sit amet,
      - Lorem ipsum dolor sit amet, consectetuer adipiscing elit. Maecenas porttitor congue massa.
        - Lorem ipsum dolor sit amet, consectetuer adipiscing elit. Maecenas porttitor congue massa.
          - Lorem ipsum dolor sit amet, consectetuer adipiscing elit. Maecenas porttitor congue massa.
  ],
)

// Contenu + visuel (pptx slide 14)
#slide(title: [Lorem ipsum dolor], cover-image: slide-image("cover.svg"), image-position: "right")[
  - Lorem ipsum dolor sit amet, consectetuer adipiscing elit. Maecenas porttitor congue massa. Lorem ipsum dolor sit amet,
    - Lorem ipsum dolor sit amet, consectetuer adipiscing elit. Maecenas porttitor congue massa.
      - Lorem ipsum dolor sit amet, consectetuer adipiscing elit. Maecenas porttitor congue massa.
        - Lorem ipsum dolor sit amet, consectetuer adipiscing elit. Maecenas porttitor congue massa.
]

// Visuel + contenu (pptx slide 15)
#slide(title: [Lorem ipsum dolor], cover-image: slide-image("cover.svg"), image-position: "left")[
  - Lorem ipsum dolor sit amet, consectetuer adipiscing elit. Maecenas porttitor congue massa. Lorem ipsum dolor sit amet,
    - Lorem ipsum dolor sit amet, consectetuer adipiscing elit. Maecenas porttitor congue massa.
      - Lorem ipsum dolor sit amet, consectetuer adipiscing elit. Maecenas porttitor congue massa.
        - Lorem ipsum dolor sit amet, consectetuer adipiscing elit. Maecenas porttitor congue massa.
]

// Visuel haut + contenu (pptx slide 16)
#slide(title: [Lorem ipsum dolor], cover-image: slide-image("cover.svg"), image-position: "top")[
  - Lorem ipsum dolor sit amet, consectetuer adipiscing elit. Maecenas porttitor congue massa. Lorem ipsum dolor sit amet,
    - Lorem ipsum dolor sit amet, consectetuer adipiscing elit. Maecenas porttitor congue massa.
      - Lorem ipsum dolor sit amet, consectetuer adipiscing elit. Maecenas porttitor congue massa.
        - Lorem ipsum dolor sit amet, consectetuer adipiscing elit. Maecenas porttitor congue massa.
]

// Visuel bas + contenu (pptx slide 17)
#slide(title: [Lorem ipsum dolor], cover-image: slide-image("cover.svg"), image-position: "bottom")[
  - Lorem ipsum dolor sit amet, consectetuer adipiscing elit. Maecenas porttitor congue massa. Lorem ipsum dolor sit amet,
    - Lorem ipsum dolor sit amet, consectetuer adipiscing elit. Maecenas porttitor congue massa.
      - Lorem ipsum dolor sit amet, consectetuer adipiscing elit. Maecenas porttitor congue massa.
        - Lorem ipsum dolor sit amet, consectetuer adipiscing elit. Maecenas porttitor congue massa.
]

// Intervenants (pptx slide 18)
#speakers-slide()

// Intervenant / CV (pptx slide 19)
#speakers-slide(mode: "detailed")

// Contact (pptx slide 31)
== Contact

- Prénom NOM (premier niveau)
  - Prenom.nom\@cea.fr (deuxième niveau)
  - 06 00 00 00 00 (deuxième niveau)

// Recommandations d'utilisation (pptx slide 32)
= Recommandations d'utilisation

// Titre et contenu (pptx slide 33, sans l'image)
== Police et couleurs du modèle

POLICES DU MODÈLE

Le thème utilise Poppins pour le texte, Geist Mono pour le code et Libertinus Math pour les mathématiques. Modifiez-les dans le show rule : `#show: ceanema.with(text-font: "…", code-font: "…", math-font: "…")`.

COULEURS DU MODÈLE

Utilisez les constantes CEA exportées par le paquet (`cea-red`, `cea-blue`, `color-palette`, etc.) ou `config-colors` pour surcharger localement le thème. Évitez les couleurs codées en dur dans les slides.

// Titre et contenu (pptx slide 34, sans l'image)
== Les dispositions du modèle

En Typst, la disposition se choisit directement dans le document, pas dans un menu. Utilisez les constructeurs du thème : `title-slide()`, `outline-slide()`, `slide()`, `speakers-slide()`, `speaker-slide()` et `end-slide()`.

Pour une slide avec visuel, passez `cover-image` et `image-position` à `slide()`. Pour une mise en page en colonnes, utilisez `grid()` ou `columns()`. Chaque constructeur accepte aussi un dictionnaire `config` pour adapter localement la page.

// Titre et contenu avec niveaux (pptx slide 35, sans l'image)
== Les niveaux de texte

La hiérarchie des titres suit la syntaxe Typst : `=` pour une section, `==` pour une slide et `===` pour un sur-titre. L'imbrication des listes se fait par l'indentation, sans commande dédiée :

EXEMPLES :

- Premier niveau
  - Deuxième niveau
    - Troisième niveau
      - Quatrième niveau
        - Cinquième niveau

À noter que les titres de section et de slide ne possèdent qu'un seul niveau de texte.

// Bibliothèque (pptx slide 39)
= Bibliothèque

// FIN Gris (pptx slide 28)
#end-slide(thanks: [Merci], questions: [], variant: "gray")

// FIN (pptx slide 29)
#end-slide(thanks: [Merci], questions: [])
