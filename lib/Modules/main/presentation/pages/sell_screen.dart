import 'dart:io';
import 'package:WinWin/Modules/main/domain/entity/image_entitie.dart';
import 'package:WinWin/Modules/main/domain/entity/option_entitie.dart';
import 'package:WinWin/Modules/main/presentation/cubit/createProduct/create_product_cubit.dart';
import 'package:WinWin/Modules/main/presentation/cubit/createProduct/create_product_state.dart';
import 'package:WinWin/core/consts/app_const.dart';
import 'package:WinWin/core/services/cache/cache_helper.dart';
import 'package:WinWin/core/shared/widgets/components/main_appbar.dart';
import 'package:WinWin/core/shared/widgets/components/main_button.dart';
import 'package:WinWin/core/shared/widgets/components/main_dropdown.dart';
import 'package:WinWin/core/shared/widgets/components/main_textfiled.dart';
import 'package:WinWin/core/themes/app_colors.dart';
import 'package:WinWin/core/themes/app_responsive.dart';
import 'package:WinWin/core/themes/app_textstyle.dart';
import 'package:WinWin/core/utils/toast_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

class SellScreen extends StatefulWidget {
  const SellScreen({super.key});

  @override
  State<SellScreen> createState() => _SellScreenState();
}

class _SellScreenState extends State<SellScreen> {
  //* options
  final GlobalKey<FormState> _optionformKey = GlobalKey<FormState>();
  final TextEditingController _optiontitleController = TextEditingController();
  final TextEditingController _optionvalueController = TextEditingController();
  //* basic info
  final GlobalKey<FormState> _basicformKey = GlobalKey<FormState>();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _categoryController = TextEditingController();
  final TextEditingController _conditionController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  @override
  void dispose() {
    _optiontitleController.dispose();
    _optionvalueController.dispose();
    _titleController.dispose();
    _categoryController.dispose();
    _conditionController.dispose();
    _priceController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // final userCache = CacheHelper.getCachedUserModel();
    final createProductCubit = context.read<CreateProductCubit>();
    return Scaffold(
      appBar: const MainAppBar(title: 'Post a New Item'),
      body: BlocBuilder<CreateProductCubit, CreateProductState>(
        builder: (context, state) {
          if (state.status == ProductStatus.loading ||
              createProductCubit.isCreateProductLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state.status == ProductStatus.success &&
              createProductCubit.isCreateProductLoading == false) {
            _titleController.clear();
            _categoryController.clear();
            _conditionController.clear();
            _priceController.clear();
            _descriptionController.clear();
            _optiontitleController.clear();
            _optionvalueController.clear();
            createProductCubit.clearCubit();
          }
          return Stack(
            children: [
              Form(
                key: _basicformKey,
                child: CustomScrollView(
                  slivers: [
                    SliverPadding(
                      padding: AppConsts.pagepadding,
                      sliver: SliverList(
                        delegate: SliverChildListDelegate([
                          Card(
                            elevation: 4,
                            margin: AppConsts.padd_marg_small,
                            child: Padding(
                              padding: AppConsts.padd_marg_small,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  //* Title
                                  MainTextField(
                                    controller: _titleController,
                                    islabelexist: true,
                                    labelText: 'Product Title',
                                    hintText: 'Title',
                                  ),
                                  const SizedBox(height: 16),
                                  //* Category
                                  MainDropdown(
                                    menuheight: 300,
                                    controller: _categoryController,
                                    islabelexist: true,
                                    labelText: 'Category',
                                    isRequired: true,
                                    requiredMark: true,
                                    hintText:
                                        _categoryController.text.isNotEmpty
                                        ? _categoryController.text
                                        : 'Select Category',
                                    dropdownMenuEntries: const [
                                      DropdownMenuEntry(
                                        value: 'Mobiles',
                                        label: 'Mobiles',
                                      ),
                                      DropdownMenuEntry(
                                        value: 'Electronics',
                                        label: 'Electronics',
                                      ),
                                      DropdownMenuEntry(
                                        value: 'Fashion',
                                        label: 'Fashion',
                                      ),
                                      DropdownMenuEntry(
                                        value: 'Home & Furniture',
                                        label: 'Home & Furniture',
                                      ),
                                      DropdownMenuEntry(
                                        value: 'Vehicles',
                                        label: 'Vehicles',
                                      ),
                                      DropdownMenuEntry(
                                        value: 'Gaming',
                                        label: 'Gaming',
                                      ),
                                      DropdownMenuEntry(
                                        value: 'Books',
                                        label: 'Books',
                                      ),
                                      DropdownMenuEntry(
                                        value: 'Kids',
                                        label: 'Kids',
                                      ),
                                      DropdownMenuEntry(
                                        value: 'Accessories',
                                        label: 'Accessories',
                                      ),
                                      DropdownMenuEntry(
                                        value: 'Audio',
                                        label: 'Audio',
                                      ),
                                      DropdownMenuEntry(
                                        value: 'Jobs',
                                        label: 'Jobs',
                                      ),
                                      DropdownMenuEntry(
                                        value: 'Serivces',
                                        label: 'Serivces',
                                      ),
                                    ],
                                    onSelected: (value) =>
                                        _categoryController.text = value,
                                  ),
                                  const SizedBox(height: 16),
                                  //* State
                                  MainDropdown(
                                    menuheight: 300,
                                    controller: _conditionController,
                                    islabelexist: true,
                                    labelText: 'Product State',
                                    isRequired: true,
                                    requiredMark: true,
                                    hintText:
                                        _conditionController.text.isNotEmpty
                                        ? _conditionController.text
                                        : 'Select State',
                                    dropdownMenuEntries: const [
                                      DropdownMenuEntry(
                                        value: 'New',
                                        label: 'New',
                                      ),
                                      DropdownMenuEntry(
                                        value: 'Like New',
                                        label: 'Like New',
                                      ),
                                      DropdownMenuEntry(
                                        value: 'Fair',
                                        label: 'Fair',
                                      ),
                                      DropdownMenuEntry(
                                        value: 'Good',
                                        label: 'Good',
                                      ),
                                      DropdownMenuEntry(
                                        value: 'Old',
                                        label: 'Old',
                                      ),
                                    ],
                                    onSelected: (value) =>
                                        _conditionController.text = value,
                                  ),
                                  const SizedBox(height: 16),
                                  //* Price
                                  MainTextField(
                                    controller: _priceController,
                                    width: 0.4,
                                    islabelexist: true,
                                    labelText: 'Price (EGP)',
                                    hintText: '0.0',
                                    isRequired: true,
                                    requiredMark: true,
                                    keyboardType: TextInputType.number,
                                    suffixIcon: const Icon(
                                      Icons.attach_money,
                                      color: AppColors.half_black,
                                    ),
                                  ),
                                  const SizedBox(height: 16),
                                  //* Description
                                  MainTextField(
                                    controller: _descriptionController,
                                    minlines: 2,
                                    maxlines: 4,
                                    islabelexist: true,
                                    labelText: 'Description',
                                    hintText: 'Description',
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),
                          Card(
                            elevation: 4,
                            margin: AppConsts.padd_marg_small,
                            child: Padding(
                              padding: AppConsts.padd_marg_small,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  //* Specs
                                  const Text(
                                    'Specifications (Optional)',
                                    style: AppTextStyles.bodyMedium,
                                  ),
                                  const SizedBox(height: 12),
                                  Form(
                                    key: _optionformKey,
                                    child: Row(
                                      children: [
                                        Expanded(
                                          flex: 3,
                                          child: MainTextField(
                                            controller: _optiontitleController,
                                            hintText: 'Feature',
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        Expanded(
                                          flex: 3,
                                          child: MainTextField(
                                            controller: _optionvalueController,
                                            hintText: 'Value',
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        IconButton(
                                          onPressed: () {
                                            //! add item
                                            if (_optionformKey.currentState!
                                                .validate()) {
                                              createProductCubit.addOption(
                                                value:
                                                    _optionvalueController.text,
                                                feature:
                                                    _optiontitleController.text,
                                              );
                                              _optiontitleController.clear();
                                              _optionvalueController.clear();
                                            }
                                          },
                                          icon: const Icon(
                                            Icons.add,
                                            color: AppColors.green,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  //*  features
                                  const SizedBox(height: 12),
                                  BlocBuilder<
                                    CreateProductCubit,
                                    CreateProductState
                                  >(
                                    builder: (context, state) {
                                      return Column(
                                        spacing: 10,
                                        children: state.options
                                            .map((e) => _featureWithOption(e))
                                            .toList(),
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),
                          Card(
                            elevation: 4,
                            margin: AppConsts.padd_marg_small,
                            child: Padding(
                              padding: AppConsts.padd_marg_small,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  //* Images
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      const Text(
                                        'Product Images',
                                        style: AppTextStyles.bodyMedium,
                                      ),
                                      MainButton(
                                        borderRadius: AppConsts.raduis_medium,
                                        textstyle: AppTextStyles.bodyMedium,
                                        text: 'Add',
                                        height: 40,
                                        width_present: 0.1,
                                        ontap: () {
                                          //! add image
                                          _showMyMenu(context);
                                        },
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 12),
                                  BlocBuilder<
                                    CreateProductCubit,
                                    CreateProductState
                                  >(
                                    builder: (context, state) {
                                      return Wrap(
                                        spacing: 10,
                                        runSpacing: 10,
                                        children: state.images
                                            .map((e) => _image(e))
                                            .toList(),
                                      );
                                    },
                                  ),
                                  const SizedBox(height: 12),
                                  Align(
                                    alignment: AlignmentGeometry.center,
                                    child: Text(
                                      'Long press to delete',
                                      style: AppTextStyles.bodyMedium.copyWith(
                                        color: AppColors.gray,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),
                          //* Publish
                          Center(
                            child: MainButton(
                              ontap: () {
                                if (_basicformKey.currentState!.validate()) {
                                  //! Publish
                                  if (_categoryController.text.isEmpty) {
                                    ToastManager.showError(
                                      'Please choose category',
                                    );
                                  }
                                  if (_conditionController.text.isEmpty) {
                                    ToastManager.showError(
                                      'Please Select condetion',
                                    );
                                  }
                                  context
                                      .read<CreateProductCubit>()
                                      .publishProduct(
                                        title: _titleController.text,
                                        price:
                                            double.tryParse(
                                              _priceController.text,
                                            ) ??
                                            0.0,
                                        description:
                                            _descriptionController.text,
                                        category: _categoryController.text,
                                        condition: _conditionController.text,
                                        sellerId:
                                            CacheHelper.getCachedUserModel()
                                                ?.id,
                                      );
                                }
                              },
                              text: 'Publish',
                              borderRadius: AppConsts.raduis_medium,
                              textstyle: AppTextStyles.headlineMedium.copyWith(
                                color: AppColors.white,
                              ),
                            ),
                          ),
                        ]),
                      ),
                    ),
                  ],
                ),
              ),

              // * if user not verified
              if (CacheHelper.getCachedUserModel()?.isVerified == false)
                Positioned.fill(
                  child: Container(
                    color: AppColors.black.withValues(alpha: 0.1),
                    child: Center(
                      child: Container(
                        padding: AppConsts.padd_marg,
                        decoration: BoxDecoration(
                          border: AppConsts.border_prim,
                          borderRadius: AppConsts.raduis_small,
                          color: AppColors.white,
                          boxShadow: AppConsts.prim1shadow_half,
                        ),
                        child: const Column(
                          spacing: 10,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.warning,
                              color: AppColors.prim1,
                              size: 50,
                            ),
                            Text(
                              'verify your account first',
                              style: AppTextStyles.bodyLarge,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  //* load pick image
  Widget _image(ImageEntitie item) {
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: 100,
        maxWidth: Responsive.ResponsiveWidth(
          context: context,
          width: 0.267639902676399,
        ),
      ),
      child: InkWell(
        onLongPressUp: () =>
            context.read<CreateProductCubit>().removeImage(id: item.id),
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.hover2,
            borderRadius: AppConsts.raduis_small,
            image: DecorationImage(
              image: Image.file(File(item.image.path)).image,
              fit: BoxFit.cover,
            ),
          ),
        ),
      ),
    );
  }

  Row _featureWithOption(OptionEntitie option) {
    final createProductCubit = context.read<CreateProductCubit>();
    return Row(
      children: [
        Expanded(
          flex: 3,
          child: MainTextField(
            isRequired: false,
            hintText: option.title,
            isenable: false,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          flex: 3,
          child: MainTextField(
            isRequired: false,
            hintText: option.value,
            isenable: false,
          ),
        ),
        const SizedBox(width: 8),
        IconButton(
          onPressed: () {
            //! Delete Spec
            createProductCubit.removeOption(id: option.id);
          },
          icon: const Icon(Icons.delete, color: AppColors.red),
        ),
      ],
    );
  }

  //* image picker bottom sheet
  void _showMyMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(16),
          height: 200,
          child: Column(
            children: [
              Container(
                width: 40,
                height: 5,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                spacing: 15,
                children: [
                  Flexible(
                    child: InkWell(
                      onTap: () {
                        //! Camera
                        context.read<CreateProductCubit>().pickImage(
                          ImageSource.camera,
                        );
                        Navigator.pop(context);
                      },
                      child: Container(
                        height: 140,
                        decoration: BoxDecoration(
                          color: AppColors.hover2,
                          borderRadius: AppConsts.raduis_medium,
                        ),
                        child: const Center(
                          child: Icon(
                            Icons.camera_alt,
                            size: 45,
                            color: AppColors.dark_blue,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Flexible(
                    child: InkWell(
                      onTap: () {
                        //! Gallery
                        context.read<CreateProductCubit>().pickImage(
                          ImageSource.gallery,
                        );
                        Navigator.pop(context);
                      },
                      child: Container(
                        height: 140,
                        decoration: BoxDecoration(
                          color: AppColors.hover2,
                          borderRadius: AppConsts.raduis_medium,
                        ),
                        child: const Center(
                          child: Icon(
                            Icons.photo,
                            size: 45,
                            color: AppColors.dark_blue,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
