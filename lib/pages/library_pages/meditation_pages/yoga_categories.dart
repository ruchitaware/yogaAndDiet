
class Categories {
  int id;
  String categoryName;
  String categoryDescription;
  List<Pose> poses;

  Categories({
    required this.id,
    required this.categoryName,
    required this.categoryDescription,
    required this.poses,
  });

  factory Categories.fromJson(Map<String, dynamic> json) {
    return Categories(
      id: json["id"],
      categoryName: json["categoryName"],
      categoryDescription: json["categoryDescription"],
      poses: json["poses"],
    );
  }

  factory Categories.fromMap(Map<String, dynamic> json) {
    return Categories(
        id: json["id"],
        categoryName: json["categoryName"],
        categoryDescription: json["categoryDescription"],
        poses: json["poses"]);
  }
}

class Pose {
  int id;
  String categoryName;
  String englishName;
  String sanskritNameAdapted;
  String sanskritName;
  String translationName;
  String poseDescription;
  String poseBenefits;
  String urlSvg;
  String urlPng;
  String urlSvgAlt;

  Pose({
    required this.id,
    required this.categoryName,
    required this.englishName,
    required this.sanskritNameAdapted,
    required this.sanskritName,
    required this.translationName,
    required this.poseDescription,
    required this.poseBenefits,
    required this.urlSvg,
    required this.urlPng,
    required this.urlSvgAlt,
  });

  factory Pose.fromJson(Map<String, dynamic> json) {
    return Pose(
      id: json["id"],
      categoryName: json["category_name"],
      englishName: json["english_name"],
      sanskritNameAdapted: json["sanskrit_name_adapted"],
      sanskritName: json["sanskrit_name"],
      translationName: json["translation_name"],
      poseDescription: json["pose_description"],
      poseBenefits: json["pose_benefits"],
      urlSvg: json["url_svg"],
      urlPng: json["url_png"],
      urlSvgAlt: json["url_svg_alt"],
    );
  }

  factory Pose.fromMap(Map<String, dynamic> json) {
    return Pose(
      id: json["id"],
      categoryName: json["categoryName"],
      englishName: json["englishName"],
      sanskritNameAdapted: json["sanskritNameAdapted"],
      sanskritName: json["sanskritName"],
      translationName: json["translationName"],
      poseDescription: json["poseDescription"],
      poseBenefits: json["poseBenefits"],
      urlSvg: json["urlSvg"],
      urlPng: json["urlPng"],
      urlSvgAlt: json["urlSvgAlt"],
    );
  }

  static List<Pose> posesFromSnapshot(List snapshot){
    return snapshot.map((data) {
      return Pose.fromJson(data);
    }).toList();
  }

  @override
  String toString(){
    return 'Pose {id: $id, categoryName: $categoryName, englishName: $englishName}';
  }
}


// final List<dynamic> yogaCateories = ApiService().fetchCategories();