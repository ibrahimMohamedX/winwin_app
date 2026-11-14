import 'package:WinWin/Modules/auth/domain/entities/user_entitie.dart';
import 'package:WinWin/Modules/auth/domain/repo/auth_repo.dart';
import 'package:WinWin/Modules/auth/presentation/cubit/user_cubit/user_state.dart';
import 'package:WinWin/core/helper/response_helper.dart';
import 'package:WinWin/core/services/api/domain/error_handler/network_exceptions.dart';
import 'package:WinWin/core/services/cache/cache_helper.dart';
import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:developer';

class UserCubit extends Cubit<UserState> {
  final AuthRepo _authRepo;

  UserCubit(this._authRepo) : super(UserInitial());

  final ImagePicker _picker = ImagePicker();

  List<SellerEntitiy> sellers = [];
  SellerEntitiy? currentuser;

  XFile? profile_image;
  XFile? user_image;
  XFile? nationalId_image;
  // List<int>? uploadedImagesId = [];
  int? user_image_id;
  int? profile_image_id;
  int? nationalId_image_id;

  //* create user
  Future<void> createSeller(SellerEntitiy user) async {
    try {
      final response = await _authRepo.createUser({
        "data": {
          "fullName": user.name,
          "governorate": user.governorate ?? '',
          "address": user.address ?? '',
          "whatsappNumber": user.whatsappNumber ?? '',
          "firebaseUID": user.firebaseId,
          "email": user.email,
          "phoneNumber": user.phoneNumber ?? '',
          "isVerified": user.isVerified,
          "products": {"data": []},
          "avatar": {
            "data": [
              {
                "attributes": {"url": user.image, "provider": "cloudinary"},
              },
            ],
          },
          "cover": {
            "data": [
              {
                "attributes": {"url": user.bgImage, "provider": "cloudinary"},
              },
            ],
          },
          "nationalIdImage": {
            "data": [
              {
                "attributes": {
                  "url": user.nationalIdImage,
                  "provider": "cloudinary",
                },
              },
            ],
          },
        },
      });
      response.when(
        success: (data) async {
          if (data.result != null) {
            try {
              currentuser = data.result;
              await CacheHelper.cacheUserModel(currentuser);

              log('✅ User created and cached successfully');
            } catch (e) {
              emit(UserError(error: "Parsing Error: $e"));
            }
          } else {
            emit(UserError(error: "No Data Found"));
          }
        },
        failure: (networkException) {
          emit(
            UserError(
              error: NetworkExceptions.getErrorMessage(networkException),
            ),
          );
          ResponseHelper.onNetworkFailure(networkException: networkException);
        },
      );
    } catch (e) {
      emit(UserError(error: "Unable to process the data"));
    }
  }

  //* get seller by id
  Future<void> getSellerById(int id) async {
    try {
      emit(UserLoading());
      final response = await _authRepo.getSellerById(id);
      response.when(
        success: (data) async {
          if (data.result != null) {
            try {
              emit(UserSuccess(user: data.result!));
              // Don't cache other users - only cache the current user
            } catch (e) {
              emit(UserError(error: "Parsing Error: $e"));
            }
          } else {
            emit(UserError(error: "No Seller Found"));
          }
        },
        failure: (networkException) {
          emit(
            UserError(
              error: NetworkExceptions.getErrorMessage(networkException),
            ),
          );
          ResponseHelper.onNetworkFailure(networkException: networkException);
        },
      );
    } catch (e) {
      emit(UserError(error: "Unable to process the data or find seller"));
    }
  }

  //* pick image
  Future<void> pickImage(
    ImageSource source,
    bool userimage,
    bool national,
  ) async {
    try {
      if (source == ImageSource.camera) {
        final XFile? selectedImage = await _picker.pickImage(
          source: ImageSource.camera,
          imageQuality: 80,
        );
        if (selectedImage != null) {
          if (national) {
            nationalId_image = selectedImage;
          } else if (userimage) {
            user_image = selectedImage;
          } else {
            profile_image = selectedImage;
          }
        }
        emit(UserInitial());
      }
      if (source == ImageSource.gallery) {
        final XFile? selectedImage = await _picker.pickImage(
          source: ImageSource.gallery,
          imageQuality: 80,
        );
        if (selectedImage != null) {
          if (national) {
            nationalId_image = selectedImage;
          } else if (userimage) {
            user_image = selectedImage;
          } else {
            profile_image = selectedImage;
          }
        }
        emit(UserInitial());
      }
    } catch (e) {
      emit(UserError(error: 'cannot upload this image'));
    }
  }

  //* upload images with proper error handling
  Future<void> uploadImages() async {
    try {
      if (user_image == null && profile_image == null) {
        log('⚠️ No images to upload');
        return;
      }

      FormData formData = FormData();

      if (user_image != null &&
          profile_image != null &&
          nationalId_image != null) {
        formData.files.add(
          MapEntry(
            "files",
            await MultipartFile.fromFile(
              user_image!.path,
              filename: user_image!.name,
            ),
          ),
        );
        formData.files.add(
          MapEntry(
            "files",
            await MultipartFile.fromFile(
              profile_image!.path,
              filename: profile_image!.name,
            ),
          ),
        );
        formData.files.add(
          MapEntry(
            "files",
            await MultipartFile.fromFile(
              nationalId_image!.path,
              filename: nationalId_image!.name,
            ),
          ),
        );
        log(
          '📸 Added user && profile && nationalId image to upload: ${user_image!.name}',
        );
      } else if (user_image != null) {
        formData.files.add(
          MapEntry(
            "files",
            await MultipartFile.fromFile(
              user_image!.path,
              filename: user_image!.name,
            ),
          ),
        );
        log('📸 Added user image to upload: ${user_image!.name}');
      } else if (profile_image != null) {
        formData.files.add(
          MapEntry(
            "files",
            await MultipartFile.fromFile(
              profile_image!.path,
              filename: profile_image!.name,
            ),
          ),
        );
        log('📸 Added profile image to upload: ${profile_image!.name}');
      } else if (nationalId_image != null) {
        formData.files.add(
          MapEntry(
            "files",
            await MultipartFile.fromFile(
              nationalId_image!.path,
              filename: nationalId_image!.name,
            ),
          ),
        );
        log('📸 Added nationalId image to upload: ${nationalId_image!.name}');
      }

      final data = await _authRepo.uploadUserImage(formData);
      data.when(
        success: (ids) {
          try {
            if (user_image != null &&
                profile_image != null &&
                nationalId_image != null) {
              user_image_id = ids[0];
              profile_image_id = ids[1];
              nationalId_image_id = ids[2];
            } else if (user_image != null &&
                profile_image != null &&
                nationalId_image == null) {
              user_image_id = ids[0];
              profile_image_id = ids[1];
            } else if (user_image != null) {
              user_image_id = ids[0];
            } else if (profile_image != null) {
              profile_image_id = ids[0];
            }
            // uploadedImagesId = ids;
            log('✅ Images uploaded successfully: ${ids.length} image(s)');
          } catch (e) {
            log('❌ Error processing uploaded images: $e');
            emit(UserError(error: "Unable to process uploaded images"));
          }
        },
        failure: (networkException) {
          log('❌ Image upload failed: $networkException');

          emit(
            UserError(
              error: NetworkExceptions.getErrorMessage(networkException),
            ),
          );
        },
      );
    } catch (e) {
      log('❌ Error in uploadImages: $e');
      emit(UserError(error: "Unable to upload images: $e"));
    }
  }

  //* update seller with proper cache sync
  Future<void> updateSeller(SellerEntitiy seller) async {
    try {
      emit(UserLoading());

      // Upload images first if any
      if (user_image != null || profile_image != null) {
        await uploadImages();
      }

      // Create updated seller with new image URLs
      // SellerEntitiy newSeller = SellerEntitiy(
      //   id: seller.id,
      // image: uploadedImagesId != null && uploadedImagesId!.isNotEmpty
      //     ? uploadedImagesId![0]
      //     : seller.image,
      //   bgImage: uploadedImagesId != null && uploadedImagesId!.length > 1
      //       ? uploadedImagesId![1]
      //       : seller.bgImage,
      //   nationalIdImage: seller.nationalIdImage,
      //   firebaseId: seller.firebaseId,
      //   email: seller.email,
      //   name: seller.name,
      //   bio: seller.bio,
      //   address: seller.address,
      //   whatsappNumber: seller.whatsappNumber,
      //   phoneNumber: seller.phoneNumber,
      //   governorate: seller.governorate,
      //   createAt: seller.createAt,
      //   isVerified: seller.isVerified,
      //   soldItems: seller.soldItems,
      // );

      Map<String, dynamic> newSeller = {
        "data": {
          "fullName": seller.name,
          "governorate": seller.governorate,
          "address": seller.address,
          "whatsappNumber": seller.whatsappNumber,
          "firebaseUID": seller.firebaseId,
          "email": seller.email,
          "phoneNumber": seller.phoneNumber,
          "isVerified": seller.isVerified,
          "bio": seller.bio,
          // Only update avatar if a new image was uploaded
          if (user_image_id != null) "avatar": user_image_id,
          // Only update cover if a new image was uploaded
          if (profile_image_id != null) "cover": profile_image_id,
          if (nationalId_image != null) "nationalIdImage": nationalId_image_id,
        },
      };

      // Update seller on backend
      final response = await _authRepo.updateSeller(newSeller, seller.id!);
      response.when(
        success: (data) async {
          if (data.result != null) {
            try {
              currentuser = data.result;

              // Update local cache
              // await CacheHelper.cacheUserModel(currentuser);
              await getAllSellers(shouldGetCurrentSeller: true);
              // Sync cache with backend

              // Update sellers list
              // final index = sellers.indexWhere((s) => s.id == currentuser?.id);
              // if (index != -1 && currentuser != null) {
              //   sellers[index] = currentuser!;
              // }
              // await CacheHelper.cacheUserModel(currentuser);
              // Clear image uploads
              // uploadedImagesId = [];
              user_image = null;
              profile_image = null;
              user_image_id = null;
              profile_image_id = null;
              nationalId_image_id = null;

              log('✅ User updated and cache synced');
              emit(UserSuccess(user: currentuser!));
            } catch (e) {
              log('❌ Error processing updated user: $e');
              emit(UserError(error: "Parsing Error: $e"));
            }
          } else {
            emit(UserError(error: "No Seller Found"));
          }
        },
        failure: (networkException) {
          log('❌ User update failed: $networkException');

          ResponseHelper.onNetworkFailure(networkException: networkException);
          emit(
            UserError(
              error: NetworkExceptions.getErrorMessage(networkException),
            ),
          );
          ResponseHelper.onNetworkFailure(networkException: networkException);
        },
      );
    } catch (e) {
      log('❌ Error in updateSeller: $e');
      emit(UserError(error: "Unable to process the data: $e"));
    }
  }

  //* get all users
  Future<void> getAllSellers({bool shouldGetCurrentSeller = false}) async {
    try {
      emit(UserLoading());
      final response = await _authRepo.getAllUsers();
      response.when(
        success: (data) async {
          if (data.result != null) {
            try {
              sellers = data.result ?? [];

              if (shouldGetCurrentSeller) {
                await getCurrentSeller();
              }
              emit(UserInitial());
            } catch (e) {
              emit(UserError(error: "Parsing Error: $e"));
            }
          } else {
            emit(UserError(error: "No Data Found"));
          }
        },
        failure: (networkException) {
          emit(
            UserError(
              error: NetworkExceptions.getErrorMessage(networkException),
            ),
          );
          ResponseHelper.onNetworkFailure(networkException: networkException);
        },
      );
    } catch (e) {
      emit(UserError(error: "Unable to process the data"));
    }
  }

  //* get current user
  Future<void> getCurrentSeller() async {
    log('get current seller');
    log('id ${currentuser?.id.toString()}');
    log('name ${currentuser?.name.toString()}');
    if (sellers.isNotEmpty) {
      try {
        final Map<String, SellerEntitiy> sellersMap = {
          for (var seller in sellers) seller.firebaseId ?? '': seller,
        };

        final String? firebaseId = currentuser?.firebaseId;
        if (firebaseId != null && sellersMap.containsKey(firebaseId)) {
          currentuser = sellersMap[firebaseId];
          await CacheHelper.cacheUserModel(currentuser);
          log('user cached ${currentuser?.firebaseId.toString()}');
        }

        if (currentuser?.id == null) {
          emit(UserEmpty());
        }
      } catch (e) {
        log('⚠️ Error getting current seller: $e');
        final cachedUser = CacheHelper.getCachedUserModel();
        if (cachedUser != null) {
          currentuser = cachedUser;
        }
      }
    } else if (sellers.isEmpty) {
      await getAllSellers();
    }
  }

  //* get user by id
  SellerEntitiy getUserByFirebaseId({String? firebaseId, int? id}) {
    try {
      final Map<String, SellerEntitiy> sellersByFirebaseId = {
        for (var seller in sellers) seller.firebaseId ?? '': seller,
      };

      final Map<int, SellerEntitiy> sellersById = {
        for (var seller in sellers) seller.id ?? -1: seller,
      };

      if (firebaseId != null && sellersByFirebaseId.containsKey(firebaseId)) {
        return sellersByFirebaseId[firebaseId]!;
      }

      if (id != null && sellersById.containsKey(id)) {
        return sellersById[id]!;
      }

      return SellerEntitiy(
        id: id,
        image: null,
        bgImage: null,
        nationalIdImage: null,
        firebaseId: firebaseId,
        email: null,
        name: null,
        address: null,
        whatsappNumber: null,
        phoneNumber: null,
        governorate: null,
        createAt: null,
        isVerified: null,
        soldItems: null,
      );
    } catch (e) {
      return SellerEntitiy(
        id: id,
        image: null,
        bgImage: null,
        nationalIdImage: null,
        firebaseId: firebaseId,
        email: null,
        name: null,
        address: null,
        whatsappNumber: null,
        phoneNumber: null,
        governorate: null,
        createAt: null,
        isVerified: null,
        soldItems: null,
      );
    }
  }
}
