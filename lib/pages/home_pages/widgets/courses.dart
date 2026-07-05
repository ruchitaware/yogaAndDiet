import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:yoga_and_diet/models/yoga_api.dart';
import 'package:yoga_and_diet/pages/home_pages/widgets/courses_page.dart';
import 'package:yoga_and_diet/pages/library_pages/meditation_pages/start_page.dart';
import 'package:yoga_and_diet/utils/colors.dart';

class Courses extends StatefulWidget {
  const Courses({super.key});

  @override
  State<Courses> createState() => _CoursesState();
}

class _CoursesState extends State<Courses> {
  List<dynamic> _pose = [];
  bool isLoading = true;

  Future<void> getPoses() async {
    _pose = await ApiService.getCategory();
    isLoading = false;
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: getPoses(),
      builder: (context, snapshot) => Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
            child: Row(
              children: [
                const Text(
                  'Courses',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w600,
                    color: secondaryColor,
                  ),
                ),
                Expanded(child: Container()),
                IconButton(
                  onPressed: () {
                    Navigator.push(context,
                        MaterialPageRoute(builder: (context) => CoursesPage()));
                  },
                  icon: Icon(Icons.arrow_forward_ios),
                  iconSize: 15,
                  color: primaryColor2,
                ),
              ],
            ),
          ),
          CarouselSlider(
            options: CarouselOptions(
              height: MediaQuery.of(context).size.height * 0.25,
              aspectRatio: 16 / 9,
              viewportFraction: 0.8,
              initialPage: 0,
              enableInfiniteScroll: true,
              reverse: false,
              autoPlay: true,
              autoPlayInterval: Duration(seconds: 4),
              autoPlayAnimationDuration: Duration(milliseconds: 800),
              autoPlayCurve: Curves.fastOutSlowIn,
              enlargeCenterPage: true,
              enlargeFactor: 0.4,
              scrollDirection: Axis.horizontal,
            ),
            items: List.generate(
              _pose.length,
              (index) {
                return Center(
                  child: CourseContainer(
                    path: "assets/images/meditation.png",
                    name: _pose[index]['category_name'],
                    yogaKey: _pose[index]["id"].toString(),
                    desc: _pose[index]["category_description"],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class CourseContainer extends StatelessWidget {
  final String path, name, yogaKey, desc;
  const CourseContainer(
      {super.key,
      required this.path,
      required this.name,
      required this.yogaKey,
      required this.desc});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 5),
      child: InkWell(
        onTap: (){
        Navigator.push(context, MaterialPageRoute(builder: (context) => Startup(yogaKey: yogaKey, name: name, desc: desc)));
        },
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            image: DecorationImage(
                image: AssetImage(path), fit: BoxFit.contain, scale: 10),
            boxShadow: [
              BoxShadow(
                  blurRadius: 4,
                  color: Colors.black.withOpacity(0.5),
                  spreadRadius: 0,
                  offset: const Offset(3, 3))
            ],
            color: primaryColor,
          ),
          alignment: Alignment.bottomCenter,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(name),
          ),
        ),
      ),
    );
  }
}
