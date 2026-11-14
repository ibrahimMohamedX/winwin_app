import 'package:WinWin/core/consts/app_assets.dart';
import 'package:flutter/material.dart';

class ProductModel {
  final int id;
  final void Function()? ontap;
  final List<String>? images;
  final String? name;
  final String? description;
  final double? price;
  final String? location;
  final String? date;
  final String? category;
  final bool isfavourite;
  final bool isSold;
  final String? statu;

  ProductModel({
    required this.id,
    this.ontap,
    this.images,
    this.name,
    this.description,
    this.price,
    this.location,
    this.date,
    this.category,
    this.isfavourite = false,
    this.isSold = false,
    this.statu,
  });

  static List<ProductModel> products(BuildContext context) => [
    ProductModel(
      id: 0,
      ontap: () {
        //! go to product details
      },
      images: [
        AppAssets.Pshoes1,
        AppAssets.Pshoes2,
        AppAssets.Pshoes3,
        AppAssets.Pshoes4,
      ],
      name: 'choose',
      description: 'Lorem ipsum dolor sit amet consectetur adipiscing elit',
      price: 17.00,
      location: 'New York',
      date: '12/12/2022',
      category: 'footwear',
      isfavourite: true,
      isSold: false,
      statu: 'new',
    ),
    ProductModel(
      id: 1,
      ontap: () {
        //! go to product details
      },
      images: [
        AppAssets.Pshoes2,
        AppAssets.Pshoes3,
        AppAssets.Pshoes4,
        AppAssets.Pshoes1,
      ],
      name: 'choose',
      description: 'Lorem ipsum dolor sit amet consectetur adipiscing elit',
      price: 17.00,
      location: 'Los Angeles',
      date: '01/05/2023',
      category: 'sportswear',
      isfavourite: false,
      isSold: true,
      statu: 'used',
    ),
    ProductModel(
      id: 2,
      ontap: () {
        //! go to product details
      },
      images: [
        AppAssets.Pshoes3,
        AppAssets.Pshoes4,
        AppAssets.Pshoes1,
        AppAssets.Pshoes2,
      ],
      name: 'choose',
      description: 'Lorem ipsum dolor sit amet consectetur adipiscing elit',
      price: 17.00,
      location: 'Chicago',
      date: '03/10/2023',
      category: 'casual',
      isfavourite: true,
      isSold: true,
      statu: 'new',
    ),
    ProductModel(
      id: 3,
      ontap: () {
        //! go to product details
      },
      images: [
        AppAssets.Pshoes4,
        AppAssets.Pshoes1,
        AppAssets.Pshoes2,
        AppAssets.Pshoes3,
      ],
      name: 'choose',
      description: 'Lorem ipsum dolor sit amet consectetur adipiscing elit',
      price: 17.00,
      location: 'Houston',
      date: '05/20/2023',
      category: 'running',
      isfavourite: false,
      isSold: false,
      statu: 'used',
    ),
    ProductModel(
      id: 4,
      ontap: () {
        //! go to product details
      },
      images: [
        AppAssets.Pshoes1,
        AppAssets.Pshoes2,
        AppAssets.Pshoes3,
        AppAssets.Pshoes4,
      ],
      name: 'choose',
      description: 'Lorem ipsum dolor sit amet consectetur adipiscing elit',
      price: 17.00,
      location: 'Atlanta',
      date: '08/15/2023',
      category: 'sportswear',
      isfavourite: true,
      isSold: false,
      statu: 'used',
    ),
  ];
}
