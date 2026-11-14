import 'package:WinWin/core/themes/app_colors.dart';
import 'package:flutter/material.dart';

class AppConsts {
  // padding
  static const pagepadding = EdgeInsets.symmetric(horizontal: 20);
  static const padd_marg_small = EdgeInsets.all(5);
  static const padd_marg = EdgeInsets.all(15);
  static const padd_button = EdgeInsets.symmetric(horizontal: 15, vertical: 5);
  static const padd_small_button = EdgeInsets.symmetric(
    horizontal: 10,
    vertical: 5,
  );

  // border
  static final border_prim = Border.all(width: 2, color: AppColors.prim1);
  static final border_prim_half = Border.all(
    width: 2,
    color: AppColors.prim1.withValues(alpha: 0.3),
  );
  static final border_second = Border.all(
    width: 2,
    color: AppColors.hover2.withAlpha(100),
  );
  static final border_accent = Border.all(width: 2, color: AppColors.accent);
  static final border_red = Border.all(width: 2, color: AppColors.red);
  // border raduis
  static final raduis_small = BorderRadius.circular(8);
  static final raduis_medium = BorderRadius.circular(12);
  static final raduis_big = BorderRadius.circular(30);

  // duration
  static const Duration duration = Duration(milliseconds: 300);

  // delay
  static const int fadeinDelay = 300;

  // elevation

  // boxshadow
  static const whiteshadow = [
    BoxShadow(
      color: Color.fromARGB(50, 255, 255, 255),
      blurRadius: 10,
      spreadRadius: 2,
      offset: Offset(0, 0),
    ),
  ];
  static const blackshadow = [
    BoxShadow(
      color: Colors.black26,
      blurRadius: 10,
      spreadRadius: 0,
      offset: Offset(0, 0),
    ),
  ];
  static const blackshadow_half = [
    BoxShadow(
      color: Colors.black12,
      blurRadius: 10,
      spreadRadius: 0,
      offset: Offset(0, 0),
    ),
  ];
  static const prim1shadow = [
    BoxShadow(
      color: AppColors.prim1,
      blurRadius: 5,
      spreadRadius: 1,
      offset: Offset(0, 0),
    ),
  ];
  static List<BoxShadow>? prim1shadow_half = [
    BoxShadow(
      color: AppColors.prim1.withValues(alpha: 0.1),
      blurRadius: 5,
      spreadRadius: 1,
      offset: const Offset(0, 0),
    ),
  ];
  static const secondshadow = [
    BoxShadow(
      color: Color.fromARGB(130, 20, 165, 136),
      blurRadius: 10,
      spreadRadius: 0,
      offset: Offset(0, 0),
    ),
  ];
  static const redshadow = [
    BoxShadow(
      color: Color.fromARGB(100, 255, 58, 110),
      blurRadius: 10,
      spreadRadius: 0,
      offset: Offset(0, 0),
    ),
  ];

  // border radius
  static final raduis_product_item = BorderRadius.circular(24);

  // product item dimensions
  static const product_item_width = 180.0;
  static const product_item_height = 300.0;

  // product item shadows
  static final product_item_shadow = [
    BoxShadow(
      color: Colors.black.withValues(alpha: 0.1),
      blurRadius: 8,
      offset: const Offset(0, 2),
    ),
  ];

  // product item padding
  static const product_item_padding = EdgeInsets.fromLTRB(12, 10, 12, 10);

  // product item spacing
  static const product_item_spacing = 6.0;

  // product item icon sizes
  static const product_item_icon_size = 20.0;
  static const product_item_date_icon_size = 14.0;

  // gradients

  static const gradient_second = LinearGradient(
    begin: Alignment.bottomCenter,
    end: Alignment.topCenter,
    colors: [
      Color.fromARGB(111, 20, 165, 136),
      // Color.fromARGB(255, 255, 255, 255),
      AppColors.light_bg,
    ],
    stops: [0.0, 0.4],
  );
}
