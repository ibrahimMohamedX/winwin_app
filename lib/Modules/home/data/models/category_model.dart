import 'package:WinWin/core/consts/app_assets.dart';
import 'package:WinWin/core/routes/app_routes.dart';
import 'package:WinWin/core/routes/navigation_data.dart';
import 'package:flutter/material.dart';

class CategoryModel {
  final int id;
  final void Function()? ontap;
  final List<String> images;
  final String name;
  final int count;

  CategoryModel({
    required this.id,
    this.ontap,
    required this.images,
    required this.name,
    required this.count,
  });

  static List<CategoryModel> categories(BuildContext context) => [
    electronics_categories(context),
    mobiles_categories(context),
    clothies_categories(context),
    watch_categories(context),
    hoodies_categories(context),
  ];

  static CategoryModel electronics_categories(BuildContext context) =>
      CategoryModel(
        id: 1,
        ontap: () {
          //! go to shoes screen
          pushTo(context, AppRoutes.cateforyType, 'Electronics');
        },
        images: [
          AppAssets.Pelectronics1,
          AppAssets.Pelectronics2,
          AppAssets.Pelectronics3,
          AppAssets.Pelectronics4,
        ],
        name: 'Electronics',
        count: 0,
      );
  static CategoryModel mobiles_categories(BuildContext context) =>
      CategoryModel(
        id: 1,
        ontap: () {
          //! go to shoes screen
          pushTo(context, AppRoutes.cateforyType, 'Mobiles');
        },
        images: [
          AppAssets.Pmobiles1,
          AppAssets.Pmobiles2,
          AppAssets.Pmobiles3,
          AppAssets.Pmobiles4,
        ],
        name: 'Mobiles',
        count: 0,
      );
  static CategoryModel shoes_categories(BuildContext context) => CategoryModel(
    id: 1,
    ontap: () {
      //! go to shoes screen
      pushTo(context, AppRoutes.cateforyType, 'shoes');
    },
    images: [
      AppAssets.Pshoes1,
      AppAssets.Pshoes2,
      AppAssets.Pshoes3,
      AppAssets.Pshoes4,
    ],
    name: 'Shoes',
    count: 0,
  );
  static CategoryModel clothies_categories(BuildContext context) =>
      CategoryModel(
        id: 2,
        ontap: () {
          //! go to shoes screen
          pushTo(context, AppRoutes.cateforyType, 'Fashion');
        },
        images: [
          AppAssets.Pclothe1,
          AppAssets.Pclothe2,
          AppAssets.Pclothe3,
          AppAssets.Pclothe4,
        ],
        name: 'Fashion',
        count: 13,
      );
  static CategoryModel watch_categories(BuildContext context) => CategoryModel(
    id: 3,
    ontap: () {
      //! go to Accessories screen
      pushTo(context, AppRoutes.cateforyType, 'Accessories');
    },
    images: [
      AppAssets.Pwatch1,
      AppAssets.Pwatch2,
      AppAssets.Pwatch3,
      AppAssets.Pwatch4,
    ],
    name: 'Accessories',
    count: 1,
  );
  static CategoryModel hoodies_categories(BuildContext context) =>
      CategoryModel(
        id: 4,
        ontap: () {
          //! go to shoes screen
        },
        images: [
          AppAssets.Phoody1,
          AppAssets.Phoody2,
          AppAssets.Phoody3,
          AppAssets.Phoody4,
        ],
        name: 'Hoodies',
        count: 8,
      );
}
