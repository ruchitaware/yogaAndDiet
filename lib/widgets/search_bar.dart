import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:yoga_and_diet/utils/colors.dart';

class SearchBarPage extends StatelessWidget {
  const SearchBarPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        children: [
          Container(
            margin: EdgeInsets.symmetric(horizontal: 5, vertical: 10),
            width: MediaQuery.of(context).size.width * 0.75,
            height: MediaQuery.of(context).size.height * 0.068,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
                border: Border.all(color: secondaryColor)),
            child: const SearchBar(
              autoFocus: false,
              hintText: "Search your courses here",
              surfaceTintColor: MaterialStatePropertyAll(primaryColor),
              leading: Icon(CupertinoIcons.search),
            ),
          ),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.transparent,
              elevation: 0,
            ),
            child: Image.asset("assets/icons/filter.png", width: 30,),
          ),
        ],
      ),
    );
  }
}
