import 'package:flutter/material.dart';

class CustomTextfield extends StatelessWidget {
  const CustomTextfield({super.key, required this.hintText});

  final String hintText;

  @override
  Widget build(BuildContext context) {
    return Container(
     // color:  Colors.grey[300],
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15)
       // , color:  Colors.grey[300],
      ),
      height: 50,
      width: 320,
      child: TextField(
        decoration: InputDecoration(
          prefixIcon: Icon(Icons.search, color: Colors.grey),
          hintText: hintText,
          hintStyle: const TextStyle(
            color: Colors.grey
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide.none
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide.none,
          ),
          filled: true,
          fillColor: Colors.grey[200],
        ),
        style: const TextStyle(color: Colors.black87),
      ),
    );
  }
}