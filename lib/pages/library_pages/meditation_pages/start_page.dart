import 'package:flutter/material.dart';
import 'package:yoga_and_diet/models/yoga_api.dart';
import 'package:yoga_and_diet/pages/library_pages/meditation_pages/ready.dart';
import 'package:yoga_and_diet/utils/global_variables.dart';

class Startup extends StatefulWidget {
  final String yogaKey, name, desc;
  const Startup({
    super.key,
    required this.yogaKey,
    required this.name,
    required this.desc,
  });

  @override
  State<Startup> createState() => _StartupState();
}

class _StartupState extends State<Startup> {
  @override
  void initState() {
    super.initState();
    readAllCat();
  }

  late List<dynamic> allCategories;
  List<dynamic> poses = [];
  bool isLoading = true;
  Future readAllCat() async {
    allCategories = await ApiService.getCategory();
    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return isLoading
        ? const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          )
        : Scaffold(
            floatingActionButton: ElevatedButton(
              onPressed: () {
                Navigator.push(
                context, MaterialPageRoute(builder: (context) => rUready(index: int.parse(widget.yogaKey), yogaList: allCategories[int.parse(widget.yogaKey)]["poses"], time: ((allCategories[int.parse(widget.yogaKey)]["poses"].length * 30) / 60).round(),)));
              },
              child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
                  child: const Text(
                    "START",
                    style: TextStyle(fontSize: 20),
                  )),
            ),
            body: CustomScrollView(
              slivers: [
                SliverAppBar(
                  expandedHeight: 300,
                  pinned: true,
                  flexibleSpace: FlexibleSpaceBar(
                    collapseMode: CollapseMode.parallax,
                    title: Text(widget.name),
                    background: catImages[int.parse(widget.yogaKey)],
                  ),
                ),
                SliverToBoxAdapter(
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        Text(
                          " ${widget.desc} ",
                          style: const TextStyle(
                            fontWeight: FontWeight.w500,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 10,),
                        Row(
                          children: [
                            Text(
                              "${((allCategories[int.parse(widget.yogaKey)]["poses"].length * 30) / 60).round()} Mins || ${allCategories[int.parse(widget.yogaKey)]["poses"].length} Workouts",
                              style: const TextStyle(fontWeight: FontWeight.w400),
                            )
                          ],
                        ),
                        // const SizedBox(
                        //   height: 20,
                        // ),
                        ListView.separated(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          separatorBuilder: (context, index) => const Divider(
                            thickness: 2,
                          ),
                          itemBuilder: (context, index) => ListTile(
                            leading: CircleAvatar(
                              radius: 20,
                              // backgroundColor: Colors.amber[100],
                              backgroundImage: NetworkImage(
                                  allCategories[int.parse(widget.yogaKey)]
                                      ["poses"][index]["url_png"]),
                              // child: ,
                            ),
                            title: Text(
                              allCategories[int.parse(widget.yogaKey)]["poses"]
                                  [index]["english_name"],
                              style: TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 18),
                            ),
                            onTap: (){
                              showDialog(
                              context: context,
                              builder: (_) => AlertDialog(
                                title: Text(allCategories[int.parse(widget.yogaKey)]
                                      ["poses"][index]["english_name"]),
                                actionsAlignment: MainAxisAlignment.center,
                                actionsPadding: EdgeInsets.symmetric(vertical: 15 , horizontal: 10),
                                actions: [
                                  ElevatedButton(onPressed: (){
                                    Navigator.pop(context);
                                  }, child: Text("Close"))
                                ],
                                content: Text(allCategories[int.parse(widget.yogaKey)]["poses"][index]["pose_description"] , textAlign: TextAlign.center, style: TextStyle(fontSize: 16 , fontWeight: FontWeight.w400),),
                  
                          ));
                              // Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => ));
                            },
                          ),
                          itemCount: allCategories[int.parse(widget.yogaKey)]
                                  ["poses"]
                              .length,
                        ),
                      ],
                    ),
                  ),
                )
              ],
            ),
          );
  }
}
