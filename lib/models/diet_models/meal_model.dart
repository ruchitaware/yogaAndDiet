class Meal {
  final int id;
  final String title;
  // final String imgURL;

  Meal({
    required this.id,
    required this.title,
    // required this.imgURL
});


  factory Meal.fromMap(Map<String, dynamic> map) {
    // Future<String> img = DietApiService.instance.fetchRecipe(map['id'].toString());
    // print(img);
    // print("Meals Page " +map['title']);
    // print("Meal(id: ${map['id']}, title: ${map['title']}, imgURL: ${'https://spoonacular.com/recipeImages/' + map['image'].toString()})");
    //Meal object
    return Meal(
      id: map['id'],
      title: map['title'],
      // imgURL: 'https://spoonacular.com/recipeImages/' + map['sourceUrl'],      
    );
  }
}