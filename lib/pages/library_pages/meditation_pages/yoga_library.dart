import 'package:flutter/material.dart';
import 'package:yoga_and_diet/models/yoga_api.dart';
import 'package:yoga_and_diet/pages/library_pages/meditation_pages/pose_info.dart';

class YogaLibrary extends StatefulWidget {
  const YogaLibrary({super.key});

  @override
  State<YogaLibrary> createState() => _YogaLibraryState();
}

class _YogaLibraryState extends State<YogaLibrary> {
  // List<Pose> _pose = [];
  List<dynamic> _pose = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    getPose();
  }

  Future<void> getPose() async {
    _pose = await ApiService.getPose();
    // print(_pose);
    setState(() {
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _isLoading == true
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : Container(
              padding: const EdgeInsets.all(20),
              child: ListView.separated(
                physics: const AlwaysScrollableScrollPhysics(),
                separatorBuilder: (context, index) => const Divider(
                  thickness: 2,
                ),
                itemBuilder: (context, index) => ListTile(
                  title: Text(_pose[index]['english_name']),
                  leading: CircleAvatar(
                    child: Image.network(_pose[index]['url_png']),
                  ),
                  onTap: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context) => PosePage(index: index, pose: _pose,)));
                  },
                ),
                itemCount: _pose.length,
              ),
            ),
    );
  }
}
