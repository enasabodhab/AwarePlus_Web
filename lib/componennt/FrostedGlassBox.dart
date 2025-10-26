import 'dart:ui';

import 'package:flutter/material.dart';
import 'dart:io';
class FrostedGlassBox extends StatelessWidget {
  FrostedGlassBox({
    required this.theWidth,
    required this.theHeight,
    required this.thechild
  });
  final theWidth;
  final theHeight;
  final thechild;
  @override
  Widget build(BuildContext context) {
    return ClipRRect(
        borderRadius: BorderRadius.circular(19),
        child: Container(
          width: theWidth,
          height: theHeight,
          color: Colors.transparent,
          child: Stack(
            children: [
              BackdropFilter(filter: ImageFilter.blur(
                  sigmaX:4.0,
                  sigmaY: 4.0),
                child: Container(),),
              Container(decoration: BoxDecoration(
                // borderRadius: BorderRadius.circular(30),
                  border: Border.all(
                      color:Colors.white.withOpacity(0.13) ),
                  gradient:  LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Colors.white.withOpacity(0.15),
                        Colors.white.withOpacity(0.05),
                      ]
                  )
              ),),
              Center(child:thechild,)
            ],
          ),

        ));
  }
}
