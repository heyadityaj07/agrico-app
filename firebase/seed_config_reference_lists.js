/**
 * One-time seed script to populate `config/ILSJrepZWwOH8KUWXxQ3`
 * with farm_types (17), farm_specialties (47), and farm_practices (40).
 *
 * Usage:
 *   set GOOGLE_APPLICATION_CREDENTIALS=path\to\serviceAccountKey.json
 *   node firebase/seed_config_reference_lists.js
 */
const admin = require("firebase-admin");

admin.initializeApp({
  credential: admin.credential.applicationDefault(),
  projectId: "agricoo-b9c46",
});

const db = admin.firestore();
const CONFIG_DOC_ID = "ILSJrepZWwOH8KUWXxQ3";

const farm_types = [
  { id: "vegetable_farm", en: "Vegetable Farm", fr: "Exploitation maraîchère" },
  { id: "fruit_farm", en: "Fruit Farm", fr: "Exploitation fruitière" },
  { id: "livestock_farm", en: "Livestock Farm", fr: "Exploitation d'élevage" },
  { id: "dairy_farm", en: "Dairy Farm", fr: "Exploitation laitière" },
  { id: "poultry_farm", en: "Poultry Farm", fr: "Exploitation avicole" },
  { id: "beekeeping_farm", en: "Beekeeping Farm", fr: "Exploitation apicole" },
  { id: "vineyard", en: "Vineyard", fr: "Exploitation viticole" },
  { id: "grain_farm", en: "Grain Farm", fr: "Exploitation céréalière" },
  { id: "horticultural_farm", en: "Horticultural Farm", fr: "Exploitation horticole" },
  { id: "aquaculture_farm", en: "Aquaculture Farm", fr: "Exploitation aquacole" },
  { id: "fish_farm", en: "Fish Farm", fr: "Exploitation piscicole" },
  { id: "olive_farm", en: "Olive Farm", fr: "Exploitation oléicole" },
  { id: "mushroom_farm", en: "Mushroom Farm", fr: "Exploitation de champignons" },
  {
    id: "aromatic_medicinal_plant_farm",
    en: "Aromatic & Medicinal Plant Farm",
    fr: "Exploitation de plantes aromatiques et médicinales",
  },
  { id: "mixed_farm", en: "Mixed Farm", fr: "Exploitation mixte" },
  { id: "artisan_food_producer", en: "Artisan Food Producer", fr: "Artisan et transformateur alimentaire" },
  { id: "other", en: "Other", fr: "Autre" },
];

const farm_specialties = [
  { id: "fruits", en: "Fruits", fr: "Fruits" },
  { id: "vegetables", en: "Vegetables", fr: "Légumes" },
  { id: "grains", en: "Grains", fr: "Céréales" },
  { id: "legumes", en: "Legumes", fr: "Légumineuses" },
  { id: "mushrooms", en: "Mushrooms", fr: "Champignons" },
  { id: "culinary_herbs", en: "Culinary Herbs", fr: "Herbes aromatiques" },
  {
    id: "aromatic_medicinal_plants",
    en: "Aromatic & Medicinal Plants",
    fr: "Plantes aromatiques et médicinales",
  },
  { id: "flowers_plants", en: "Flowers & Plants", fr: "Fleurs et plantes" },
  { id: "nuts", en: "Nuts", fr: "Fruits à coque" },
  { id: "edible_seeds", en: "Edible Seeds", fr: "Graines alimentaires" },
  { id: "beef", en: "Beef", fr: "Viande bovine" },
  { id: "pork", en: "Pork", fr: "Viande porcine" },
  { id: "lamb_mutton", en: "Lamb & Mutton", fr: "Viande ovine" },
  { id: "goat_meat", en: "Goat Meat", fr: "Viande caprine" },
  { id: "poultry", en: "Poultry", fr: "Volailles" },
  { id: "rabbit_meat", en: "Rabbit Meat", fr: "Lapin" },
  { id: "other_meats", en: "Other Meats", fr: "Autres viandes" },
  { id: "eggs", en: "Eggs", fr: "Œufs" },
  { id: "milk", en: "Milk", fr: "Lait" },
  { id: "cheese", en: "Cheese", fr: "Fromages" },
  { id: "butter_cream", en: "Butter & Cream", fr: "Beurre et crème" },
  { id: "yogurt_dairy", en: "Yogurt & Other Dairy Products", fr: "Yaourts et autres produits laitiers" },
  { id: "honey_bee_products", en: "Honey & Bee Products", fr: "Miel et produits de la ruche" },
  { id: "fish", en: "Fish", fr: "Poissons" },
  { id: "shellfish", en: "Shellfish", fr: "Crustacés et mollusques" },
  { id: "jams_jellies_compotes", en: "Jams, Jellies & Compotes", fr: "Confitures, gelées et compotes" },
  { id: "preserves_canned_foods", en: "Preserves & Canned Foods", fr: "Conserves et bocaux" },
  { id: "charcuterie_cured_meats", en: "Charcuterie & Cured Meats", fr: "Charcuterie" },
  { id: "terrines_pates", en: "Terrines & Pâtés", fr: "Terrines et pâtés" },
  { id: "bread_bakery", en: "Bread & Bakery Products", fr: "Pains et produits de boulangerie" },
  { id: "cookies_pastries", en: "Cookies & Pastries", fr: "Biscuits et pâtisseries" },
  { id: "flour_semolina", en: "Flour & Semolina", fr: "Farines et semoules" },
  { id: "pasta", en: "Pasta", fr: "Pâtes alimentaires" },
  { id: "edible_oils", en: "Edible Oils", fr: "Huiles alimentaires" },
  { id: "vinegars", en: "Vinegars", fr: "Vinaigres" },
  { id: "sauces_condiments", en: "Sauces & Condiments", fr: "Sauces et condiments" },
  { id: "fruit_vegetable_juices", en: "Fruit & Vegetable Juices", fr: "Jus de fruits et légumes" },
  { id: "non_alcoholic_beverages", en: "Non-Alcoholic Beverages", fr: "Boissons sans alcool" },
  { id: "syrups", en: "Syrups", fr: "Sirops" },
  { id: "teas_herbal_infusions", en: "Teas & Herbal Infusions", fr: "Thés, tisanes et infusions" },
  { id: "spices_seasonings", en: "Spices & Seasonings", fr: "Épices et assaisonnements" },
  { id: "chocolates_confectionery", en: "Chocolates & Confectionery", fr: "Chocolats et confiseries" },
  { id: "dried_fruits_vegetables", en: "Dried Fruits & Vegetables", fr: "Fruits et légumes séchés" },
  {
    id: "non_alcoholic_fermented",
    en: "Non-Alcoholic Fermented Products",
    fr: "Produits fermentés non alcoolisés",
  },
  { id: "frozen_products", en: "Frozen Products", fr: "Produits surgelés" },
  { id: "prepared_meals", en: "Prepared Meals", fr: "Plats préparés" },
  { id: "other_permitted_products", en: "Other Permitted Products", fr: "Autres produits autorisés" },
];

const farm_practices = [
  { id: "certified_organic_farming", en: "Certified Organic Farming", fr: "Agriculture biologique certifiée" },
  { id: "transitioning_to_organic", en: "Transitioning to Organic", fr: "En conversion biologique" },
  { id: "conventional_farming", en: "Conventional Farming", fr: "Agriculture conventionnelle" },
  { id: "integrated_farming", en: "Integrated Farming", fr: "Agriculture raisonnée" },
  { id: "regenerative_agriculture", en: "Regenerative Agriculture", fr: "Agriculture régénératrice" },
  { id: "conservation_agriculture", en: "Conservation Agriculture", fr: "Agriculture de conservation des sols" },
  { id: "agroecology", en: "Agroecology", fr: "Agroécologie" },
  { id: "agroforestry", en: "Agroforestry", fr: "Agroforesterie" },
  { id: "permaculture", en: "Permaculture", fr: "Permaculture" },
  { id: "biodynamic_farming", en: "Biodynamic Farming", fr: "Biodynamie" },
  { id: "precision_agriculture", en: "Precision Agriculture", fr: "Agriculture de précision" },
  { id: "grown_without_pesticides", en: "Grown Without Pesticides", fr: "Sans utilisation de pesticides" },
  {
    id: "grown_without_synthetic_pesticides",
    en: "Grown Without Synthetic Pesticides",
    fr: "Sans pesticides de synthèse",
  },
  {
    id: "grown_without_synthetic_herbicides",
    en: "Grown Without Synthetic Herbicides",
    fr: "Sans herbicides de synthèse",
  },
  {
    id: "grown_without_synthetic_insecticides",
    en: "Grown Without Synthetic Insecticides",
    fr: "Sans insecticides de synthèse",
  },
  {
    id: "grown_without_synthetic_fungicides",
    en: "Grown Without Synthetic Fungicides",
    fr: "Sans fongicides de synthèse",
  },
  {
    id: "grown_without_synthetic_fertilizers",
    en: "Grown Without Synthetic Fertilizers",
    fr: "Sans engrais de synthèse",
  },
  { id: "biological_pest_control", en: "Biological Pest Control", fr: "Lutte biologique" },
  {
    id: "integrated_pest_management",
    en: "Integrated Pest Management",
    fr: "Lutte intégrée contre les ravageurs",
  },
  {
    id: "use_of_organic_fertilizers",
    en: "Use of Organic Fertilizers",
    fr: "Utilisation de fertilisants organiques",
  },
  { id: "non_gmo_crops", en: "Non-GMO Crops", fr: "Culture sans OGM" },
  { id: "open_field_farming", en: "Open-Field Farming", fr: "Culture en plein champ" },
  { id: "greenhouse_farming", en: "Greenhouse Farming", fr: "Culture sous serre" },
  { id: "hydroponics", en: "Hydroponics", fr: "Hydroponie" },
  { id: "aquaponics", en: "Aquaponics", fr: "Aquaponie" },
  { id: "crop_rotation", en: "Crop Rotation", fr: "Rotation des cultures" },
  { id: "no_till_farming", en: "No-Till Farming", fr: "Agriculture sans labour" },
  { id: "cover_cropping", en: "Cover Cropping", fr: "Cultures de couverture" },
  { id: "drip_irrigation", en: "Drip Irrigation", fr: "Irrigation goutte à goutte" },
  { id: "composting", en: "Composting", fr: "Compostage" },
  { id: "biodiversity_conservation", en: "Biodiversity Conservation", fr: "Préservation de la biodiversité" },
  { id: "free_range_farming", en: "Free-Range Farming", fr: "Élevage en plein air" },
  { id: "pasture_based_farming", en: "Pasture-Based Farming", fr: "Élevage au pâturage" },
  { id: "grass_fed_livestock", en: "Grass-Fed Livestock", fr: "Élevage nourri à l'herbe" },
  {
    id: "100_grass_fed_livestock",
    en: "100% Grass-Fed Livestock",
    fr: "Élevage exclusivement nourri à l'herbe",
  },
  { id: "non_gmo_animal_feed", en: "Non-GMO Animal Feed", fr: "Alimentation animale sans OGM" },
  {
    id: "raised_without_antibiotics",
    en: "Raised Without Antibiotics",
    fr: "Élevage sans utilisation d'antibiotiques",
  },
  {
    id: "no_routine_antibiotic_use",
    en: "No Routine Antibiotic Use",
    fr: "Sans utilisation systématique d'antibiotiques",
  },
  {
    id: "raised_without_added_growth_hormones",
    en: "Raised Without Added Growth Hormones",
    fr: "Sans hormones de croissance ajoutées",
  },
  { id: "other", en: "Other", fr: "Autre" },
];

async function run() {
  await db
    .collection("config")
    .doc(CONFIG_DOC_ID)
    .set({ farm_types, farm_specialties, farm_practices }, { merge: true });
  console.log(
    `Seeded config/${CONFIG_DOC_ID}: ${farm_types.length} farm_types, ${farm_specialties.length} farm_specialties, ${farm_practices.length} farm_practices.`
  );
}

run()
  .then(() => process.exit(0))
  .catch((err) => {
    console.error(err);
    process.exit(1);
  });
