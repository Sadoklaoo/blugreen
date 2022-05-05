import 'package:bluegreen_app/src/models/Product.dart';

import '../pages/product_details/product_details_controller.dart';

class StaticData {
  final List<Ingredient> ingrApivita = [
    Ingredient("Aqua/Water", 0),
    Ingredient("Ascorbyl Palmitate", 0),
    Ingredient("Cananga Odorata Flower Oil", 0),
    Ingredient("Citric Acid", 0),
    Ingredient("Coco-Betaine", 0),
    Ingredient("Coco-Glucoside", 0),
    Ingredient("Glyceryl Oleate", 0),
    Ingredient("Hydrogenated Vegetable Glycerides Citrate", 0),
    Ingredient("Hydrolyzed Vegetable Protein", 0),
    Ingredient("Juniperus Communis Fruit Oil", 0),
    Ingredient("Juniperus Virginiana Oil", 0),
    Ingredient("Lecithin", 0),
    Ingredient("Rosmarinus Officinalis (Rosemary) Leaf Oil", 0),
    Ingredient("Sodium Acetate", 0),
    Ingredient("Sodium Chloride", 0),
    Ingredient("Tocopherol", 0),
    Ingredient("Citronellol", 1),
    Ingredient("Citrus Limon (Lemon) Peel Oil", 1),
    Ingredient("Isopropyl Alcohol", 1),
    Ingredient("Limonene", 1),
    Ingredient("Linalool", 1),
    Ingredient("Parfum/Fragrance", 1),
    Ingredient("Sodium Benzoate", 1),
    Ingredient("Polyquaternium-10", 2),
    Ingredient("Sodium Laureth Sulfate", 2),
  ];

  Product apivita = Product(
      "Mousse Onctueuse Nettoyante - Visage et Yeux, FACE CLEANSING",
      0,
      false,
      true,
      20,
      200,
      43,
      [
        Ingredient("Aqua/Water", 0),
        Ingredient("Lauroyl Glutamate de Sodium ", 0),
        Ingredient("Lauryl Glucoside", 0),
        Ingredient("Lauroamphoacétate de Sodium ", 0),
        Ingredient("Extrait de Propolis", 0),
        Ingredient("Extrait de Fleur de Lavandula Angustifolia (Lavande)", 0),
        Ingredient("Extrait de Feuille d'Olea Europaea (Olive) ", 0),
        Ingredient("Extrait de Fruit de Rosa Canina (Rose Sauvage)", 0),
        Ingredient(
            "Extrait de Feuille de Saponaria Officinalis (Saponaire)", 0),
        Ingredient("Extrait d'Écorce de Magnolia Officinalis (Magnolia)", 0),
        Ingredient("Panthénol", 0),
        Ingredient("Glycérine", 0),
        Ingredient("Ethylhexylglycérine", 0),
        Ingredient("Hydroxyacétophénone", 0),
        Ingredient("Tetrasodium Glutamate Diacetate", 0),
        Ingredient("Acide Citrique", 0),

        /// Yellow
        Ingredient("Bétaïne de Cocamidopropyle", 1),
        Ingredient("Distéarate de Glycol", 1),
        Ingredient("Crosspolymère d'Acrylates/C10-30 Acrylate d'Alkyle", 1),
        Ingredient(" Parfum/Fragrance ", 1),
        Ingredient("Limonène ", 1),
        Ingredient("Linalol  ", 1),
        Ingredient("Citronellol  ", 1),
        Ingredient("Hexyl Cinnamaldéhyde ", 1),

        /// Red
        Ingredient("Almond Glycérides PEG-60 ", 2),
        Ingredient(" Methyl Glucose Dioleate PEG-120 ", 2),
      ],
      [
        "Élimine le maquillage et les impuretés grâce aux agents nettoyants doux et au saponaire",
        "Apaise et laisse la peau fraîche, propre et confortable grâce à l'olive, à la lavande et au panthénol",
        "Offre une protection antioxydante grâce à l'extrait de propolis",
        "Revitalise avec son parfum frais et floral",
        "Offre une action anti-pollution renforcée grâce à l'infusion d'églantier",
        "L'eau de cette formule a été remplacée par une infusion de rose sauvage antioxydante."
      ],
      "La Mousse onctueuse nettoyante à base d'olive, de lavande et de propolis nettoie efficacement le visage et les yeux sans provoquer de sécheresse.",
      [
        "Masser doucement sur la peau humide (visage et yeux), puis rincer abondamment.",
        "Pour usage externe uniquement."
      ],
      [
        "Nettoyant",
        "Apaisant",
        "Rafraichissant",
        "Revitalisant",
        "Anti-pollution"
      ],
      "mousse.jpg",
      true,
      " Aqua/Water/Eau, Lauroyl Glutamate de Sodium , Lauryl Glucoside, Lauroamphoacétate de Sodium, Bétaïne de Cocamidopropyle, Almond Glycérides PEG-60, Methyl Glucose Dioleate PEG-120, Distéarate de Glycol, Extrait de Propolis, Extrait de Fleur de Lavandula Angustifolia (Lavande), Extrait de Feuille d'Olea Europaea (Olive), Extrait de Fruit de Rosa Canina (Rose Sauvage), Extrait de Feuille de Saponaria Officinalis (Saponaire), Extrait d'Écorce de Magnolia Officinalis (Magnolia), PanthénolGlycérine, Ethylhexylglycérine, Hydroxyacétophénone, Crosspolymère d'Acrylates/C10-30 Acrylate d'Alkyle, Tetrasodium Glutamate Diacetate, Acide Citrique, Parfum/Fragrance, Limonène, Linalol, Citronellol, Hexyl Cinnamaldéhyde");
}
