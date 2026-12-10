import 'package:flutter/material.dart';

abstract final class AppFonts{
  static final String family = 'Poppins';

  static final TextStyle bold = TextStyle(
    fontFamily: family,
    fontWeight: FontWeight.w700
  );

  static final TextStyle light = TextStyle(
    fontFamily: family,
    fontWeight: FontWeight.w300
  );

  static final TextStyle medium = TextStyle(
    fontFamily: family,
    fontWeight: FontWeight.w500
  );

  static final TextStyle regular = TextStyle(
    fontFamily: family,
    fontWeight: FontWeight.w400
  );

  static final TextStyle semiBold = TextStyle(
    fontFamily: family,
    fontWeight: FontWeight.w600
  );

  static final TextStyle thin = TextStyle(
    fontFamily: family,
    fontWeight: FontWeight.w100
  );

}