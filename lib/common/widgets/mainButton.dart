import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class MainButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String title;
  final double ?  height;
  final double ?  width;
  final double ? fontSize;
  final FontWeight ? fontWeight;

  const MainButton({
    required this.onPressed,
    required this.title,
    this.height,
    this .width,
    this .fontSize,
    this.fontWeight,
    super.key

  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(onPressed: onPressed,
        style: ElevatedButton.styleFrom(minimumSize: Size(width ?? 325, height ?? 80)),
        child: Text(title,style: TextStyle(color: Colors.white,fontSize : fontSize ?? 21,fontWeight: fontWeight ?? FontWeight.bold),));
  }
}
