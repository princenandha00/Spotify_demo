import 'package:flutter/material.dart';
import 'package:spotify_app/core/configs/themes/app_colors.dart';

class AppTheme {

  static ThemeData lightTheme = ThemeData(
    primaryColor: AppColors.primary,
    scaffoldBackgroundColor: AppColors.lightBackground,
    brightness: Brightness.light,
    fontFamily: 'Satoshi',
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.transparent,
      contentPadding:  EdgeInsets.all(30),
      hintStyle:  TextStyle(
        fontSize: 16,
        color: Color(0xFF383838).withOpacity(0.60),
        fontWeight: FontWeight.w500,
      ),
      border: OutlineInputBorder(
        borderRadius:BorderRadius.circular(30),
        borderSide:  BorderSide(
            color: Colors.black.withOpacity(0.20),
          width: 1
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius:BorderRadius.circular(30),
        borderSide:  BorderSide(
            color: Colors.black.withOpacity(0.20),
            width: 1
        ),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        textStyle: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,),
          shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30)
      )
      )
    )
  );


  static ThemeData darkTheme = ThemeData(
      primaryColor: AppColors.primary,
      scaffoldBackgroundColor: AppColors.darkBackground,
      brightness: Brightness.dark,
      fontFamily: 'Satoshi',
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.transparent,
        contentPadding:  EdgeInsets.all(30),
        hintStyle: TextStyle(
          color: Color(0xFFA7A7A7).withOpacity(0.6),
          fontWeight: FontWeight.w500,
        ),
        border: OutlineInputBorder(
          borderRadius:BorderRadius.circular(30),
          borderSide: BorderSide(
              color: Colors.white.withOpacity(0.14),
              width: 1
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius:BorderRadius.circular(30),
          borderSide:  BorderSide(
              color: Colors.white.withOpacity(0.14),
              width: 1
          ),
        ),
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              textStyle: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30)
              )
          )
      )
  );

}