import 'dart:developer';
import 'dart:io';

import 'package:WinWin/Modules/auth/domain/entities/user_entitie.dart';
import 'package:WinWin/Modules/auth/presentation/cubit/user_cubit/user_cubit.dart';
import 'package:WinWin/Modules/auth/presentation/cubit/user_cubit/user_state.dart';
import 'package:WinWin/core/consts/app_const.dart';
import 'package:WinWin/core/routes/navigation_data.dart';
import 'package:WinWin/core/services/cache/cache_helper.dart';
import 'package:WinWin/core/shared/widgets/components/main_dropdown.dart';
import 'package:WinWin/core/shared/widgets/components/main_textfiled.dart';
import 'package:WinWin/core/themes/app_colors.dart';
import 'package:WinWin/core/themes/app_textstyle.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

class AcountScreen extends StatefulWidget {
  const AcountScreen({super.key});

  @override
  State<AcountScreen> createState() => _AcountScreenState();
}

class _AcountScreenState extends State<AcountScreen> {
  List<String> governorates = [
    "Cairo",
    "Giza",
    "Alexandria",
    "Dakahlia",
    "Red Sea",
    "Beheira",
    "Fayoum",
    "Gharbiya",
    "Ismailia",
    "Menofia",
    "Minya",
    "Qaliubiya",
    "New Valley",
    "Suez",
    "Aswan",
    "Assiut",
    "Beni Suef",
    "Port Said",
    "Damietta",
    "Sharkia",
    "South Sinai",
    "Kafr Al sheikh",
    "Matrouh",
    "Luxor",
    "Qena",
    "North Sinai",
    "Sohag",
  ];
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneNumberController = TextEditingController();
  final TextEditingController _whatsappNumberController =
      TextEditingController();
  final TextEditingController _governorateController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _bioController = TextEditingController();
  SellerEntitiy? _currentUser;

  @override
  void initState() {
    super.initState();
    _currentUser = CacheHelper.getCachedUserModel();
    if (_currentUser != null) {
      _nameController.text = _currentUser!.name ?? '';
      _phoneNumberController.text = _currentUser!.phoneNumber ?? '';
      _whatsappNumberController.text = _currentUser!.whatsappNumber ?? '';
      _governorateController.text = _currentUser!.governorate ?? '';
      _addressController.text = _currentUser!.address ?? '';
      _bioController.text = _currentUser!.bio ?? '';
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneNumberController.dispose();
    _whatsappNumberController.dispose();
    _governorateController.dispose();
    _addressController.dispose();
    _bioController.dispose();
    super.dispose();
  }

  bool isloading = false;

  @override
  Widget build(BuildContext context) {
    log(_currentUser?.firebaseId?.toString() ?? 'sss');
    final userCubit = context.watch<UserCubit>();
    log(userCubit.user_image.toString());
    return Scaffold(
      backgroundColor: AppColors.light_bg,
      body: BlocConsumer<UserCubit, UserState>(
        listener: (context, state) {
          if (state is UserLoading) {
            // return const Center(child: CircularProgressIndicator());
            isloading = true;
          }
          if (state is UserSuccess) {
            isloading = false;

            // Show success message
            // await context.read<UserCubit>().get
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Profile updated successfully!'),
                backgroundColor: Colors.green,
                duration: Duration(seconds: 2),
              ),
            );
            setState(() {
              _currentUser = CacheHelper.getCachedUserModel();
              if (_currentUser != null) {
                _nameController.text = _currentUser!.name ?? '';
                _phoneNumberController.text = _currentUser!.phoneNumber ?? '';
                _whatsappNumberController.text =
                    _currentUser!.whatsappNumber ?? '';
                _governorateController.text = _currentUser!.governorate ?? '';
                _addressController.text = _currentUser!.address ?? '';
                _bioController.text = _currentUser!.bio ?? '';
              }
            });
          } else if (state is UserError) {
            isloading = false;
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.error),
                backgroundColor: Colors.red,
                duration: const Duration(seconds: 3),
              ),
            );
          } else if (state is UserInitial) {
            isloading = false;
          }
        },

        builder: (context, state) {
          return Stack(
            children: [
              Form(
                key: _formKey,
                child: CustomScrollView(
                  physics: const BouncingScrollPhysics(),
                  slivers: [
                    //* Header
                    SliverAppBar(
                      expandedHeight: 320,
                      pinned: true,
                      stretch: true,
                      leadingWidth: 70,
                      backgroundColor: AppColors.dark_blue,
                      leading: Padding(
                        padding: const EdgeInsets.only(left: 15),
                        child: Center(
                          child: IconButton.filled(
                            style: IconButton.styleFrom(
                              backgroundColor: AppColors.prim1,
                              shape: RoundedRectangleBorder(
                                borderRadius: AppConsts.raduis_medium,
                              ),
                            ),
                            onPressed: () {
                              //! Back
                              pop(context);
                            },
                            icon: const Icon(
                              Icons.arrow_back,
                              color: AppColors.white,
                            ),
                          ),
                        ),
                      ),
                      actions: [
                        Padding(
                          padding: const EdgeInsets.only(right: 15),
                          child: IconButton.filled(
                            style: IconButton.styleFrom(
                              backgroundColor: AppColors.hover2.withValues(
                                alpha: 0.5,
                              ),
                            ),
                            onPressed: () {
                              //! EditCover
                              _uploadImage(context, userImage: false);
                            },
                            icon: const Icon(
                              Icons.camera_alt_outlined,
                              color: AppColors.white,
                            ),
                          ),
                        ),
                      ],
                      flexibleSpace: FlexibleSpaceBar(
                        stretchModes: const [
                          StretchMode.zoomBackground,
                          StretchMode.blurBackground,
                        ],
                        background: Stack(
                          fit: StackFit.expand,
                          children: [
                            //* CoverImage
                            userCubit.profile_image != null
                                ? Container(
                                    decoration: BoxDecoration(
                                      color: AppColors.hover2,
                                      borderRadius: AppConsts.raduis_small,
                                      image: DecorationImage(
                                        image: Image.file(
                                          File(userCubit.profile_image!.path),
                                        ).image,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  )
                                : (_currentUser?.bgImage != null &&
                                      _currentUser!.bgImage!.startsWith(
                                        'https://',
                                      ))
                                ? CachedNetworkImage(
                                    imageUrl: _currentUser!.bgImage!,
                                    fit: BoxFit.cover,
                                    color: Colors.black.withValues(alpha: 0.2),
                                    colorBlendMode: BlendMode.darken,
                                  )
                                : Container(color: AppColors.accent),
                            //* ProfileInfo
                            Positioned(
                              bottom: 20,
                              left: 20,
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      //! EditProfileImage
                                      _uploadImage(context, userImage: true);
                                    },
                                    child: Stack(
                                      alignment: Alignment.bottomRight,
                                      children: [
                                        Container(
                                          decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            border: Border.all(
                                              color: AppColors.white,
                                              width: 4,
                                            ),
                                            boxShadow: AppConsts.blackshadow,
                                          ),
                                          child: CircleAvatar(
                                            radius: 50,
                                            backgroundColor: AppColors.white,
                                            backgroundImage:
                                                userCubit.user_image != null
                                                ? Image.file(
                                                    File(
                                                      userCubit
                                                          .user_image!
                                                          .path,
                                                    ),
                                                  ).image
                                                : (_currentUser?.image !=
                                                          null &&
                                                      _currentUser!.image!
                                                          .startsWith(
                                                            'https://',
                                                          ))
                                                ? CachedNetworkImageProvider(
                                                    _currentUser!.image!,
                                                  )
                                                : null,
                                            child:
                                                // (_currentUser?.image == null ||
                                                //     !_currentUser!.image!.startsWith(
                                                //       'https://',
                                                //     ))
                                                (_currentUser?.image == null &&
                                                    userCubit.profile_image !=
                                                        null)
                                                ? Text(
                                                    _currentUser?.name !=
                                                                null &&
                                                            _currentUser!
                                                                    .name!
                                                                    .length >
                                                                1
                                                        ? _currentUser!.name!
                                                              .substring(0, 1)
                                                              .toUpperCase()
                                                        : 'W',
                                                    style: AppTextStyles
                                                        .headlineLarge
                                                        .copyWith(
                                                          color:
                                                              AppColors.accent,
                                                        ),
                                                  )
                                                : null,
                                          ),
                                        ),
                                        const CircleAvatar(
                                          radius: 16,
                                          backgroundColor: AppColors.prim1,
                                          child: Icon(
                                            Icons.edit,
                                            size: 16,
                                            color: AppColors.white,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: 15),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Row(
                                        children: [
                                          Text(
                                            _currentUser?.name ?? 'User Name',
                                            style: AppTextStyles.headlineMedium
                                                .copyWith(
                                                  color: AppColors.white,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                          ),
                                          if (_currentUser?.isVerified ==
                                              true) ...[
                                            const SizedBox(width: 5),
                                            const Icon(
                                              Icons.verified,
                                              color: Colors.blue,
                                              size: 20,
                                            ),
                                          ],
                                        ],
                                      ),
                                      Text(
                                        _currentUser?.email ?? '',
                                        style: AppTextStyles.bodyMedium
                                            .copyWith(
                                              color: AppColors.white.withValues(
                                                alpha: 0.8,
                                              ),
                                            ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    //* FormSection
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: AppConsts.padd_marg,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Personal Details',
                              style: AppTextStyles.headlineSmall.copyWith(
                                fontWeight: FontWeight.bold,
                                color: AppColors.dark_blue,
                              ),
                            ),
                            const SizedBox(height: 15),
                            Card(
                              elevation: 0,
                              color: AppColors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: AppConsts.raduis_medium,
                                side: BorderSide(
                                  color: AppColors.accent.withValues(
                                    alpha: 0.2,
                                  ),
                                ),
                              ),
                              child: Padding(
                                padding: AppConsts.padd_marg,
                                child: Column(
                                  spacing: 20,
                                  children: [
                                    MainTextField(
                                      controller: _nameController,
                                      islabelexist: true,
                                      labelText: 'Full Name',
                                      hintText: 'Enter your name',
                                    ),
                                    MainTextField(
                                      islabelexist: true,
                                      labelText: 'Email Address',
                                      initialValue: _currentUser?.email ?? '',
                                      readonly: true,
                                    ),
                                    MainTextField(
                                      controller: _phoneNumberController,
                                      islabelexist: true,
                                      labelText: 'Phone Number',
                                      hintText: '+20 1xxx xxxx',
                                      keyboardType: TextInputType.phone,
                                    ),
                                    MainTextField(
                                      controller: _whatsappNumberController,
                                      islabelexist: true,
                                      labelText: 'WhatsApp',
                                      hintText: 'WhatsApp number',
                                      keyboardType: TextInputType.phone,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(height: 25),
                            Text(
                              'Location & Bio',
                              style: AppTextStyles.headlineSmall.copyWith(
                                fontWeight: FontWeight.bold,
                                color: AppColors.dark_blue,
                              ),
                            ),
                            const SizedBox(height: 15),
                            Card(
                              elevation: 0,
                              color: AppColors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: AppConsts.raduis_medium,
                                side: BorderSide(
                                  color: AppColors.accent.withValues(
                                    alpha: 0.2,
                                  ),
                                ),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(16.0),
                                child: Column(
                                  spacing: 20,
                                  children: [
                                    MainDropdown(
                                      controller: _governorateController,
                                      islabelexist: true,
                                      labelText: 'Governorate',
                                      hintText: "Select City",
                                      dropdownMenuEntries: governorates.map((
                                        e,
                                      ) {
                                        return DropdownMenuEntry<String>(
                                          value: e,
                                          label: e,
                                        );
                                      }).toList(),
                                      onSelected: (value) {
                                        _governorateController.text =
                                            value ?? '';
                                      },
                                    ),
                                    MainTextField(
                                      controller: _addressController,
                                      islabelexist: true,
                                      labelText: 'Detailed Address',
                                      hintText: 'Street, Building, Flat',
                                    ),
                                    MainTextField(
                                      controller: _bioController,
                                      islabelexist: true,
                                      labelText: 'Biography',
                                      minlines: 3,
                                      maxlines: 5,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Text(
                              'National ID Image (only one time)',
                              style: AppTextStyles.bodyMedium.copyWith(
                                fontWeight: FontWeight.bold,
                                color: AppColors.red,
                              ),
                            ),
                            //* national image
                            userCubit.nationalId_image != null
                                ? InkWell(
                                    onTap: () {
                                      if (_currentUser?.nationalIdImage != null)
                                        return;
                                      _uploadImage(
                                        context,
                                        userImage: false,
                                        national: true,
                                      );
                                    },
                                    child: Padding(
                                      padding: AppConsts.padd_marg,
                                      child: Container(
                                        height: 150,
                                        decoration: BoxDecoration(
                                          color: AppColors.hover2,
                                          borderRadius: AppConsts.raduis_small,
                                          image: DecorationImage(
                                            image: Image.file(
                                              File(
                                                userCubit
                                                    .nationalId_image!
                                                    .path,
                                              ),
                                            ).image,
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ),
                                    ),
                                  )
                                : (_currentUser?.nationalIdImage != null &&
                                      _currentUser!.nationalIdImage!.startsWith(
                                        'https://',
                                      ))
                                ? Padding(
                                    padding: AppConsts.padd_marg,
                                    child: CachedNetworkImage(
                                      height: 150,
                                      imageUrl: _currentUser!.nationalIdImage!,
                                      fit: BoxFit.cover,
                                      color: Colors.black.withValues(
                                        alpha: 0.2,
                                      ),
                                      colorBlendMode: BlendMode.darken,
                                    ),
                                  )
                                : Padding(
                                    padding: AppConsts.padd_marg,
                                    child: InkWell(
                                      onTap: () {
                                        _uploadImage(
                                          context,
                                          userImage: false,
                                          national: true,
                                        );
                                      },
                                      child: Container(
                                        height: 150,
                                        padding: AppConsts.padd_marg_small,
                                        decoration: BoxDecoration(
                                          borderRadius: AppConsts.raduis_medium,
                                          color: AppColors.accent,
                                        ),
                                        child: const Center(
                                          child: Icon(
                                            Icons.add_a_photo_outlined,
                                            color: AppColors.black,
                                            size: 40,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                            const SizedBox(height: 40),
                            //* ActionButton
                            SizedBox(
                              width: double.infinity,
                              height: 55,
                              child: FilledButton(
                                style: FilledButton.styleFrom(
                                  backgroundColor: AppColors.dark_blue,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: AppConsts.raduis_medium,
                                  ),
                                  elevation: 4,
                                ),
                                onPressed: () {
                                  //! SaveChanges
                                  if (_currentUser == null) return;
                                  if (_formKey.currentState!.validate()) {
                                    //* check if newinfo is diffrent
                                    bool hasNewImages =
                                        userCubit.user_image != null ||
                                        userCubit.profile_image != null;
                                    bool hasTextChanged =
                                        _currentUser!.name !=
                                            _nameController.text ||
                                        _currentUser!.address !=
                                            _addressController.text ||
                                        _currentUser!.whatsappNumber !=
                                            _whatsappNumberController.text ||
                                        _currentUser!.phoneNumber !=
                                            _phoneNumberController.text ||
                                        _currentUser!.governorate !=
                                            _governorateController.text;

                                    if (!hasNewImages && !hasTextChanged) {
                                      return;
                                    }
                                    //* create new seller
                                    SellerEntitiy newSeller = SellerEntitiy(
                                      id: _currentUser!.id,
                                      image: _currentUser!.image,
                                      bgImage: _currentUser!.bgImage,
                                      nationalIdImage:
                                          _currentUser!.nationalIdImage,
                                      firebaseId: _currentUser!.firebaseId,
                                      email: _currentUser!.email,
                                      name: _nameController.text,
                                      bio: _bioController.text,
                                      address: _addressController.text,
                                      whatsappNumber:
                                          _whatsappNumberController.text,
                                      phoneNumber: _phoneNumberController.text,
                                      governorate: _governorateController.text,
                                      createAt: _currentUser!.createAt,
                                      isVerified: _currentUser!.isVerified,
                                      soldItems: _currentUser!.soldItems,
                                    );
                                    //* update seller
                                    context.read<UserCubit>().updateSeller(
                                      newSeller,
                                    );
                                  }
                                },
                                child: Text(
                                  'Save Profile Changes',
                                  style: AppTextStyles.bodyLarge.copyWith(
                                    color: AppColors.white,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 1.1,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 40),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              if (isloading)
                Positioned.fill(
                  child: Container(
                    color: AppColors.half_black,
                    child: Center(
                      child: Container(
                        padding: AppConsts.padd_marg,
                        decoration: BoxDecoration(
                          borderRadius: AppConsts.raduis_small,
                          color: AppColors.white,
                        ),
                        child: const CircularProgressIndicator(),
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

  //* image picker bottom sheet
  void _uploadImage(
    BuildContext context, {
    required bool userImage,
    bool national = false,
  }) {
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
                        context.read<UserCubit>().pickImage(
                          ImageSource.camera,
                          userImage,
                          national,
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
                        context.read<UserCubit>().pickImage(
                          ImageSource.gallery,
                          userImage,
                          national,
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
