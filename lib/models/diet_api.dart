// import 'package:yoga_and_diet/models/yoga_api.dart';

// class DietApiService{
//   final String baseUrl = "api.spoonacular.com";
//   static const String API_KEY = "78e670e5c9b842c390eee090b3287ac2";
// }
// class MyClass {
//   static var mymap = {
//     "vegetarian": true,
//     "vegan": true,
//     "glutenFree": true,
//     "dairyFree": true,
//     "veryHealthy": false,
//     "cheap": false,
//     "veryPopular": false,
//     "sustainable": false,
//     "lowFodmap": false,
//     "weightWatcherSmartPoints": 1,
//     "gaps": "no",
//     "preparationMinutes": -1,
//     "cookingMinutes": -1,
//     "aggregateLikes": 1,
//     "healthScore": 13,
//     "creditsText": "Foodista.com – The Cooking Encyclopedia Everyone Can Edit",
//     "license": "CC BY 3.0",
//     "sourceName": "Foodista",
//     "pricePerServing": 29.45,
//     "extendedIngredients": [
//       {
//         "id": 9040,
//         "aisle": "Produce",
//         "image": "bananas.jpg",
//         "consistency": "SOLID",
//         "name": "bananas",
//         "nameClean": "banana",
//         "original": "2 bananas, frozen, cut in chunks",
//         "originalName": "bananas, frozen, cut in chunks",
//         "amount": 2,
//         "unit": "",
//         "meta": ["frozen", "cut in chunks"],
//         "measures": {
//           "us": {"amount": 2, "unitShort": "", "unitLong": ""},
//           "metric": {"amount": 2, "unitShort": "", "unitLong": ""}
//         }
//       },
//       {
//         "id": 9206,
//         "aisle": "Beverages",
//         "image": "orange-juice.jpg",
//         "consistency": "LIQUID",
//         "name": "orange juice",
//         "nameClean": "orange juice",
//         "original":
//             "1/2 cup orange juice, fresh preferred but bottled will work too. (I suggest starting with 1/4 cup orange juice and adding the rest slowly according to preference )",
//         "originalName":
//             "orange juice, fresh preferred but bottled will work too. (I suggest starting with 1/4 cup orange juice and adding the rest slowly according to preference )",
//         "amount": 0.5,
//         "unit": "cup",
//         "meta": [
//           "fresh",
//           "with 1/4 cup orange juice and adding the rest slowly according to preference )"
//         ],
//         "measures": {
//           "us": {"amount": 0.5, "unitShort": "cups", "unitLong": "cups"},
//           "metric": {
//             "amount": 124,
//             "unitShort": "ml",
//             "unitLong": "milliliters"
//           }
//         }
//       },
//       {
//         "id": 1032006,
//         "aisle": "Spices and Seasonings",
//         "image": "cardamom-ground.jpg",
//         "consistency": "SOLID",
//         "name": "cardamom powder",
//         "nameClean": "cardamom powder",
//         "original":
//             "Pinch of cardamom powder (Cardamom powder is very strong so add only a pinch)",
//         "originalName":
//             "Pinch of cardamom powder (Cardamom powder is very strong so add only a pinch)",
//         "amount": 1,
//         "unit": "pinch",
//         "meta": ["(Cardamom powder is very strong so add only a pinch)"],
//         "measures": {
//           "us": {"amount": 1, "unitShort": "pinch", "unitLong": "pinch"},
//           "metric": {"amount": 1, "unitShort": "pinch", "unitLong": "pinch"}
//         }
//       }
//     ],
//     "id": 650485,
//     "title": "Luscious Orange Cardamom Smoothie",
//     "readyInMinutes": 45,
//     "servings": 2,
//     "sourceUrl":
//         "https://www.foodista.com/recipe/ZKLKH6FG/luscious-orange-cardamom-smoothie",
//     "image": "https://img.spoonacular.com/recipes/650485-556x370.jpg",
//     "imageType": "jpg",
//     "taste": {
//       "sweetness": 100,
//       "saltiness": 2.31,
//       "sourness": 44.64,
//       "bitterness": 27.9,
//       "savoriness": 11.91,
//       "fattiness": 41.6,
//       "spiciness": 0
//     },
//     "summary":
//         "Luscious Orange Cardamom Smoothie takes approximately \u003Cb\u003E45 minutes\u003C/b\u003E from beginning to end. One serving contains \u003Cb\u003E133 calories\u003C/b\u003E, \u003Cb\u003E2g of protein\u003C/b\u003E, and \u003Cb\u003E1g of fat\u003C/b\u003E. This recipe serves 2 and costs 29 cents per serving. 1 person were impressed by this recipe. Head to the store and pick up bananas, orange juice, cardamom powder, and a few other things to make it today. It works well as a very budget friendly breakfast. It is brought to you by Foodista. It is a good option if you're following a \u003Cb\u003Egluten free, dairy free, paleolithic, and lacto ovo vegetarian\u003C/b\u003E diet. Overall, this recipe earns a \u003Cb\u003Esolid spoonacular score of 62%\u003C/b\u003E. If you like this recipe, you might also like recipes such as \u003Ca href=\"https://spoonacular.com/recipes/lite-n-luscious-smoothie-495654\"\u003ELite 'n Luscious Smoothie\u003C/a\u003E, \u003Ca href=\"https://spoonacular.com/recipes/daring-bakers-challenge-vanilla-bean-blood-orange-panna-cotta-with-orange-allspice-caramel-sauce-and-orange-cardamom-hazelnut-dark-chocolate-florentines-gluten-free-51204\"\u003EDaring Bakers’ Challenge: Vanilla Bean & Blood Orange Panna Cotta with Orange Allspice Caramel Sauce and Orange Cardamom Hazelnut Dark Chocolate Florentines (gluten free)\u003C/a\u003E, and \u003Ca href=\"https://spoonacular.com/recipes/luscious-orange-panna-cotta-218687\"\u003ELuscious Orange Panna Cotta\u003C/a\u003E.",
//     "cuisines": [],
//     "dishTypes": ["morning meal", "brunch", "beverage", "breakfast", "drink"],
//     "diets": [
//       "gluten free",
//       "dairy free",
//       "paleolithic",
//       "lacto ovo vegetarian",
//       "primal",
//       "vegan"
//     ],
//     "occasions": [],
//     "winePairing": {"pairedWines": [], "pairingText": "", "productMatches": []},
//     "instructions":
//         "Blend all the three ingredients together until smooth and frothy. If sweetener needed, while blending add dates, honey, maple syrup, almond butter or sugar as per taste.",
//     "analyzedInstructions": [
//       {
//         "name": "",
//         "steps": [
//           {
//             "number": 1,
//             "step":
//                 "Blend all the three ingredients together until smooth and frothy. If sweetener needed, while blending add dates, honey, maple syrup, almond butter or sugar as per taste.",
//             "ingredients": [
//               {
//                 "id": 12195,
//                 "name": "almond butter",
//                 "localizedName": "almond butter",
//                 "image":
//                     "https://spoonacular.com/cdn/ingredients_100x100/almond-butter.jpg"
//               },
//               {
//                 "id": 19911,
//                 "name": "maple syrup",
//                 "localizedName": "maple syrup",
//                 "image":
//                     "https://spoonacular.com/cdn/ingredients_100x100/maple-syrup.png"
//               },
//               {
//                 "id": 0,
//                 "name": "sweetener",
//                 "localizedName": "sweetener",
//                 "image": ""
//               },
//               {
//                 "id": 9087,
//                 "name": "dates",
//                 "localizedName": "dates",
//                 "image":
//                     "https://spoonacular.com/cdn/ingredients_100x100/dates.jpg"
//               },
//               {
//                 "id": 19296,
//                 "name": "honey",
//                 "localizedName": "honey",
//                 "image":
//                     "https://spoonacular.com/cdn/ingredients_100x100/honey.png"
//               },
//               {
//                 "id": 19335,
//                 "name": "sugar",
//                 "localizedName": "sugar",
//                 "image":
//                     "https://spoonacular.com/cdn/ingredients_100x100/sugar-in-bowl.png"
//               }
//             ],
//             "equipment": []
//           }
//         ]
//       }
//     ],
//     "originalId": null,
//     "spoonacularScore": 65.0140609741211,
//     "spoonacularSourceUrl":
//         "https://spoonacular.com/luscious-orange-cardamom-smoothie-650485"
//   };

//   static func() {
//     var i = mymap['image'];
//     print(i);
//   }
// }
