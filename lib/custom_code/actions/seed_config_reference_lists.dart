// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/actions/index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart' hide RepeatMode;
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

const String kMainConfigDocId = 'ILSJrepZWwOH8KUWXxQ3';

List<ReferenceItemStructStruct> defaultFarmTypes() => [
      ReferenceItemStructStruct(
          id: 'vegetable_farm', en: 'Vegetable Farm', fr: 'Exploitation maraîchère'),
      ReferenceItemStructStruct(
          id: 'fruit_farm', en: 'Fruit Farm', fr: 'Exploitation fruitière'),
      ReferenceItemStructStruct(
          id: 'livestock_farm', en: 'Livestock Farm', fr: "Exploitation d'élevage"),
      ReferenceItemStructStruct(
          id: 'dairy_farm', en: 'Dairy Farm', fr: 'Exploitation laitière'),
      ReferenceItemStructStruct(
          id: 'poultry_farm', en: 'Poultry Farm', fr: 'Exploitation avicole'),
      ReferenceItemStructStruct(
          id: 'beekeeping_farm', en: 'Beekeeping Farm', fr: 'Exploitation apicole'),
      ReferenceItemStructStruct(
          id: 'vineyard', en: 'Vineyard', fr: 'Exploitation viticole'),
      ReferenceItemStructStruct(
          id: 'grain_farm', en: 'Grain Farm', fr: 'Exploitation céréalière'),
      ReferenceItemStructStruct(
          id: 'horticultural_farm', en: 'Horticultural Farm', fr: 'Exploitation horticole'),
      ReferenceItemStructStruct(
          id: 'aquaculture_farm', en: 'Aquaculture Farm', fr: 'Exploitation aquacole'),
      ReferenceItemStructStruct(
          id: 'fish_farm', en: 'Fish Farm', fr: 'Exploitation piscicole'),
      ReferenceItemStructStruct(
          id: 'olive_farm', en: 'Olive Farm', fr: 'Exploitation oléicole'),
      ReferenceItemStructStruct(
          id: 'mushroom_farm', en: 'Mushroom Farm', fr: 'Exploitation de champignons'),
      ReferenceItemStructStruct(
          id: 'aromatic_medicinal_plant_farm',
          en: 'Aromatic & Medicinal Plant Farm',
          fr: 'Exploitation de plantes aromatiques et médicinales'),
      ReferenceItemStructStruct(
          id: 'mixed_farm', en: 'Mixed Farm', fr: 'Exploitation mixte'),
      ReferenceItemStructStruct(
          id: 'artisan_food_producer',
          en: 'Artisan Food Producer',
          fr: 'Artisan et transformateur alimentaire'),
      ReferenceItemStructStruct(id: 'other', en: 'Other', fr: 'Autre'),
    ];

List<ReferenceItemStructStruct> defaultFarmSpecialties() => [
      // Plant Products – Produits végétaux
      ReferenceItemStructStruct(id: 'fruits', en: 'Fruits', fr: 'Fruits'),
      ReferenceItemStructStruct(id: 'vegetables', en: 'Vegetables', fr: 'Légumes'),
      ReferenceItemStructStruct(id: 'grains', en: 'Grains', fr: 'Céréales'),
      ReferenceItemStructStruct(id: 'legumes', en: 'Legumes', fr: 'Légumineuses'),
      ReferenceItemStructStruct(id: 'mushrooms', en: 'Mushrooms', fr: 'Champignons'),
      ReferenceItemStructStruct(
          id: 'culinary_herbs', en: 'Culinary Herbs', fr: 'Herbes aromatiques'),
      ReferenceItemStructStruct(
          id: 'aromatic_medicinal_plants',
          en: 'Aromatic & Medicinal Plants',
          fr: 'Plantes aromatiques et médicinales'),
      ReferenceItemStructStruct(
          id: 'flowers_plants', en: 'Flowers & Plants', fr: 'Fleurs et plantes'),
      ReferenceItemStructStruct(id: 'nuts', en: 'Nuts', fr: 'Fruits à coque'),
      ReferenceItemStructStruct(
          id: 'edible_seeds', en: 'Edible Seeds', fr: 'Graines alimentaires'),
      // Animal Products – Produits d'origine animale
      ReferenceItemStructStruct(id: 'beef', en: 'Beef', fr: 'Viande bovine'),
      ReferenceItemStructStruct(id: 'pork', en: 'Pork', fr: 'Viande porcine'),
      ReferenceItemStructStruct(
          id: 'lamb_mutton', en: 'Lamb & Mutton', fr: 'Viande ovine'),
      ReferenceItemStructStruct(
          id: 'goat_meat', en: 'Goat Meat', fr: 'Viande caprine'),
      ReferenceItemStructStruct(id: 'poultry', en: 'Poultry', fr: 'Volailles'),
      ReferenceItemStructStruct(id: 'rabbit_meat', en: 'Rabbit Meat', fr: 'Lapin'),
      ReferenceItemStructStruct(
          id: 'other_meats', en: 'Other Meats', fr: 'Autres viandes'),
      ReferenceItemStructStruct(id: 'eggs', en: 'Eggs', fr: 'Œufs'),
      ReferenceItemStructStruct(id: 'milk', en: 'Milk', fr: 'Lait'),
      ReferenceItemStructStruct(id: 'cheese', en: 'Cheese', fr: 'Fromages'),
      ReferenceItemStructStruct(
          id: 'butter_cream', en: 'Butter & Cream', fr: 'Beurre et crème'),
      ReferenceItemStructStruct(
          id: 'yogurt_dairy',
          en: 'Yogurt & Other Dairy Products',
          fr: 'Yaourts et autres produits laitiers'),
      ReferenceItemStructStruct(
          id: 'honey_bee_products',
          en: 'Honey & Bee Products',
          fr: 'Miel et produits de la ruche'),
      ReferenceItemStructStruct(id: 'fish', en: 'Fish', fr: 'Poissons'),
      ReferenceItemStructStruct(
          id: 'shellfish', en: 'Shellfish', fr: 'Crustacés et mollusques'),
      // Grocery & Processed Foods – Épicerie et produits transformés
      ReferenceItemStructStruct(
          id: 'jams_jellies_compotes',
          en: 'Jams, Jellies & Compotes',
          fr: 'Confitures, gelées et compotes'),
      ReferenceItemStructStruct(
          id: 'preserves_canned_foods',
          en: 'Preserves & Canned Foods',
          fr: 'Conserves et bocaux'),
      ReferenceItemStructStruct(
          id: 'charcuterie_cured_meats',
          en: 'Charcuterie & Cured Meats',
          fr: 'Charcuterie'),
      ReferenceItemStructStruct(
          id: 'terrines_pates', en: 'Terrines & Pâtés', fr: 'Terrines et pâtés'),
      ReferenceItemStructStruct(
          id: 'bread_bakery',
          en: 'Bread & Bakery Products',
          fr: 'Pains et produits de boulangerie'),
      ReferenceItemStructStruct(
          id: 'cookies_pastries',
          en: 'Cookies & Pastries',
          fr: 'Biscuits et pâtisseries'),
      ReferenceItemStructStruct(
          id: 'flour_semolina', en: 'Flour & Semolina', fr: 'Farines et semoules'),
      ReferenceItemStructStruct(id: 'pasta', en: 'Pasta', fr: 'Pâtes alimentaires'),
      ReferenceItemStructStruct(
          id: 'edible_oils', en: 'Edible Oils', fr: 'Huiles alimentaires'),
      ReferenceItemStructStruct(id: 'vinegars', en: 'Vinegars', fr: 'Vinaigres'),
      ReferenceItemStructStruct(
          id: 'sauces_condiments',
          en: 'Sauces & Condiments',
          fr: 'Sauces et condiments'),
      ReferenceItemStructStruct(
          id: 'fruit_vegetable_juices',
          en: 'Fruit & Vegetable Juices',
          fr: 'Jus de fruits et légumes'),
      ReferenceItemStructStruct(
          id: 'non_alcoholic_beverages',
          en: 'Non-Alcoholic Beverages',
          fr: 'Boissons sans alcool'),
      ReferenceItemStructStruct(id: 'syrups', en: 'Syrups', fr: 'Sirops'),
      ReferenceItemStructStruct(
          id: 'teas_herbal_infusions',
          en: 'Teas & Herbal Infusions',
          fr: 'Thés, tisanes et infusions'),
      ReferenceItemStructStruct(
          id: 'spices_seasonings',
          en: 'Spices & Seasonings',
          fr: 'Épices et assaisonnements'),
      ReferenceItemStructStruct(
          id: 'chocolates_confectionery',
          en: 'Chocolates & Confectionery',
          fr: 'Chocolats et confiseries'),
      ReferenceItemStructStruct(
          id: 'dried_fruits_vegetables',
          en: 'Dried Fruits & Vegetables',
          fr: 'Fruits et légumes séchés'),
      ReferenceItemStructStruct(
          id: 'non_alcoholic_fermented',
          en: 'Non-Alcoholic Fermented Products',
          fr: 'Produits fermentés non alcoolisés'),
      ReferenceItemStructStruct(
          id: 'frozen_products', en: 'Frozen Products', fr: 'Produits surgelés'),
      ReferenceItemStructStruct(
          id: 'prepared_meals', en: 'Prepared Meals', fr: 'Plats préparés'),
      ReferenceItemStructStruct(
          id: 'other_permitted_products',
          en: 'Other Permitted Products',
          fr: 'Autres produits autorisés'),
    ];

List<ReferenceItemStructStruct> defaultFarmPractices() => [
      // Farming Methods – Méthodes agricoles
      ReferenceItemStructStruct(
          id: 'certified_organic_farming',
          en: 'Certified Organic Farming',
          fr: 'Agriculture biologique certifiée'),
      ReferenceItemStructStruct(
          id: 'transitioning_to_organic',
          en: 'Transitioning to Organic',
          fr: 'En conversion biologique'),
      ReferenceItemStructStruct(
          id: 'conventional_farming',
          en: 'Conventional Farming',
          fr: 'Agriculture conventionnelle'),
      ReferenceItemStructStruct(
          id: 'integrated_farming',
          en: 'Integrated Farming',
          fr: 'Agriculture raisonnée'),
      ReferenceItemStructStruct(
          id: 'regenerative_agriculture',
          en: 'Regenerative Agriculture',
          fr: 'Agriculture régénératrice'),
      ReferenceItemStructStruct(
          id: 'conservation_agriculture',
          en: 'Conservation Agriculture',
          fr: 'Agriculture de conservation des sols'),
      ReferenceItemStructStruct(
          id: 'agroecology', en: 'Agroecology', fr: 'Agroécologie'),
      ReferenceItemStructStruct(
          id: 'agroforestry', en: 'Agroforestry', fr: 'Agroforesterie'),
      ReferenceItemStructStruct(
          id: 'permaculture', en: 'Permaculture', fr: 'Permaculture'),
      ReferenceItemStructStruct(
          id: 'biodynamic_farming', en: 'Biodynamic Farming', fr: 'Biodynamie'),
      ReferenceItemStructStruct(
          id: 'precision_agriculture',
          en: 'Precision Agriculture',
          fr: 'Agriculture de précision'),
      // Pesticides & Crop Treatments – Pesticides et traitements
      ReferenceItemStructStruct(
          id: 'grown_without_pesticides',
          en: 'Grown Without Pesticides',
          fr: 'Sans utilisation de pesticides'),
      ReferenceItemStructStruct(
          id: 'grown_without_synthetic_pesticides',
          en: 'Grown Without Synthetic Pesticides',
          fr: 'Sans pesticides de synthèse'),
      ReferenceItemStructStruct(
          id: 'grown_without_synthetic_herbicides',
          en: 'Grown Without Synthetic Herbicides',
          fr: 'Sans herbicides de synthèse'),
      ReferenceItemStructStruct(
          id: 'grown_without_synthetic_insecticides',
          en: 'Grown Without Synthetic Insecticides',
          fr: 'Sans insecticides de synthèse'),
      ReferenceItemStructStruct(
          id: 'grown_without_synthetic_fungicides',
          en: 'Grown Without Synthetic Fungicides',
          fr: 'Sans fongicides de synthèse'),
      ReferenceItemStructStruct(
          id: 'grown_without_synthetic_fertilizers',
          en: 'Grown Without Synthetic Fertilizers',
          fr: 'Sans engrais de synthèse'),
      ReferenceItemStructStruct(
          id: 'biological_pest_control',
          en: 'Biological Pest Control',
          fr: 'Lutte biologique'),
      ReferenceItemStructStruct(
          id: 'integrated_pest_management',
          en: 'Integrated Pest Management',
          fr: 'Lutte intégrée contre les ravageurs'),
      ReferenceItemStructStruct(
          id: 'use_of_organic_fertilizers',
          en: 'Use of Organic Fertilizers',
          fr: 'Utilisation de fertilisants organiques'),
      ReferenceItemStructStruct(
          id: 'non_gmo_crops', en: 'Non-GMO Crops', fr: 'Culture sans OGM'),
      // Growing Techniques – Techniques de culture
      ReferenceItemStructStruct(
          id: 'open_field_farming',
          en: 'Open-Field Farming',
          fr: 'Culture en plein champ'),
      ReferenceItemStructStruct(
          id: 'greenhouse_farming',
          en: 'Greenhouse Farming',
          fr: 'Culture sous serre'),
      ReferenceItemStructStruct(
          id: 'hydroponics', en: 'Hydroponics', fr: 'Hydroponie'),
      ReferenceItemStructStruct(
          id: 'aquaponics', en: 'Aquaponics', fr: 'Aquaponie'),
      ReferenceItemStructStruct(
          id: 'crop_rotation', en: 'Crop Rotation', fr: 'Rotation des cultures'),
      ReferenceItemStructStruct(
          id: 'no_till_farming',
          en: 'No-Till Farming',
          fr: 'Agriculture sans labour'),
      ReferenceItemStructStruct(
          id: 'cover_cropping',
          en: 'Cover Cropping',
          fr: 'Cultures de couverture'),
      ReferenceItemStructStruct(
          id: 'drip_irrigation',
          en: 'Drip Irrigation',
          fr: 'Irrigation goutte à goutte'),
      ReferenceItemStructStruct(
          id: 'composting', en: 'Composting', fr: 'Compostage'),
      ReferenceItemStructStruct(
          id: 'biodiversity_conservation',
          en: 'Biodiversity Conservation',
          fr: 'Préservation de la biodiversité'),
      // Animal Farming Practices – Pratiques d'élevage
      ReferenceItemStructStruct(
          id: 'free_range_farming',
          en: 'Free-Range Farming',
          fr: 'Élevage en plein air'),
      ReferenceItemStructStruct(
          id: 'pasture_based_farming',
          en: 'Pasture-Based Farming',
          fr: 'Élevage au pâturage'),
      ReferenceItemStructStruct(
          id: 'grass_fed_livestock',
          en: 'Grass-Fed Livestock',
          fr: "Élevage nourri à l'herbe"),
      ReferenceItemStructStruct(
          id: '100_grass_fed_livestock',
          en: '100% Grass-Fed Livestock',
          fr: "Élevage exclusivement nourri à l'herbe"),
      ReferenceItemStructStruct(
          id: 'non_gmo_animal_feed',
          en: 'Non-GMO Animal Feed',
          fr: 'Alimentation animale sans OGM'),
      ReferenceItemStructStruct(
          id: 'raised_without_antibiotics',
          en: 'Raised Without Antibiotics',
          fr: "Élevage sans utilisation d'antibiotiques"),
      ReferenceItemStructStruct(
          id: 'no_routine_antibiotic_use',
          en: 'No Routine Antibiotic Use',
          fr: "Sans utilisation systématique d'antibiotiques"),
      ReferenceItemStructStruct(
          id: 'raised_without_added_growth_hormones',
          en: 'Raised Without Added Growth Hormones',
          fr: 'Sans hormones de croissance ajoutées'),
      ReferenceItemStructStruct(id: 'other', en: 'Other', fr: 'Autre'),
    ];

Future<bool> seedConfigReferenceLists(BuildContext context) async {
  try {
    final farmTypes = defaultFarmTypes();
    final farmSpecialties = defaultFarmSpecialties();
    final farmPractices = defaultFarmPractices();

    await ConfigRecord.collection.doc(kMainConfigDocId).set(
      {
        'farm_types': farmTypes.map((e) => e.toMap()).toList(),
        'farm_specialties': farmSpecialties.map((e) => e.toMap()).toList(),
        'farm_practices': farmPractices.map((e) => e.toMap()).toList(),
      },
      SetOptions(merge: true),
    );

    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Seeded config/$kMainConfigDocId: ${farmTypes.length} farm_types, ${farmSpecialties.length} farm_specialties, ${farmPractices.length} farm_practices.',
            style: TextStyle(color: FlutterFlowTheme.of(context).alternate),
          ),
          backgroundColor: FlutterFlowTheme.of(context).primarytheme,
          duration: Duration(milliseconds: 4000),
        ),
      );
    }
    return true;
  } catch (e) {
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Failed to seed config: $e',
            style: TextStyle(color: FlutterFlowTheme.of(context).alternate),
          ),
          backgroundColor: FlutterFlowTheme.of(context).orange,
          duration: Duration(milliseconds: 4000),
        ),
      );
    }
    return false;
  }
}
