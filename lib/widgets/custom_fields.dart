import 'package:flutter/material.dart';

class Fields {
  static customTextFields(TextEditingController controller, String text,
      String hint, IconData iconData, bool toHide) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
      child: TextField(
        controller: controller,
        obscureText: toHide,
        decoration: InputDecoration(
            enabled: true,
            label: Text(text),
            hintText: hint,
            hintStyle: TextStyle(color: Colors.grey[600]),
            suffixIcon: Icon(iconData),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(25),
            )),
      ),
    );
  }

  static customButton(String text, VoidCallback voidCallback) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: SizedBox(
        height: 55,
        width: 330,
        child: ElevatedButton(
            onPressed: voidCallback,
            style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30))),
            child: Text(text, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),)
            ),
      ),
    );
  }

  static customAlertBox(BuildContext context, String text) {
    return showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text(text),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
            actions: [
              TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text("OK"))
            ],
          );
        });
  }
}
