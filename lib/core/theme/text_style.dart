import 'package:flutter/material.dart';

abstract class Fonts {
  static String get satoshi => "Satoshi";
  static String get bricolageGrotesque => "BricolageGrotesque";
}
class BricolageGrotesque {
  static TextStyle get regular =>  TextStyle(
      fontFamily:  Fonts.bricolageGrotesque, fontWeight: FontWeight.w400);
  static TextStyle get light =>  TextStyle(
      fontFamily: Fonts.bricolageGrotesque, fontWeight: FontWeight.w300);
  static TextStyle get medium => TextStyle(
      fontFamily: Fonts.bricolageGrotesque, fontWeight: FontWeight.w500);
  static TextStyle get semiBold => TextStyle(
      fontFamily: Fonts.bricolageGrotesque, fontWeight: FontWeight.w600);
  static TextStyle get bold => TextStyle(
      fontFamily: Fonts.bricolageGrotesque, fontWeight: FontWeight.w700);
}

class Satoshi {
  static TextStyle get regular =>  TextStyle(
      fontFamily: Fonts.satoshi, fontWeight: FontWeight.w400);
  static TextStyle get medium => TextStyle(
      fontFamily: Fonts.satoshi, fontWeight: FontWeight.w500);
  static TextStyle get semiBold => TextStyle(
      fontFamily: Fonts.satoshi, fontWeight: FontWeight.w600);
  static TextStyle get bold => TextStyle(
      fontFamily: Fonts.satoshi, fontWeight: FontWeight.w700);

}