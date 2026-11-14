import 'package:WinWin/Modules/main/domain/entity/image_entitie.dart';
import 'package:WinWin/Modules/main/domain/entity/option_entitie.dart';
import 'package:WinWin/Modules/main/domain/repo/createProduct_repo.dart';
import 'package:WinWin/Modules/main/presentation/cubit/createProduct/create_product_state.dart';
import 'package:WinWin/core/services/api/domain/error_handler/network_exceptions.dart';
import 'package:WinWin/core/utils/toast_manager.dart';
import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:developer';

class CreateProductCubit extends Cubit<CreateProductState> {
  final CreateProductRepo repo;

  CreateProductCubit(this.repo) : super(CreateProductState());

  List<OptionEntitie> options = [];
  List<ImageEntitie> images = [];
  final ImagePicker _picker = ImagePicker();
  List<int> uploadedImageIds = [];
  bool isCreateProductLoading = false;

  //* pick image
  Future<void> pickImage(ImageSource source) async {
    try {
      if (source == ImageSource.camera) {
        final XFile? selectedImage = await _picker.pickImage(
          source: ImageSource.camera,
          imageQuality: 80,
        );
        if (selectedImage != null) {
          images.add(ImageEntitie(id: images.length, image: selectedImage));
          log('📸 Image added from camera');
          return emit(state.copyWith(images: List.from(images)));
        }
      }
      final List<XFile> selectedImages = await _picker.pickMultiImage(
        imageQuality: 80,
      );

      // if (selectedImages != null && selectedImages.isNotEmpty) {
      if (selectedImages.isNotEmpty) {
        images.addAll(
          selectedImages.map((e) => ImageEntitie(id: images.length, image: e)),
        );
        log('📸 ${selectedImages.length} images added from gallery');
        emit(state.copyWith(images: List.from(images)));
      }
    } catch (e) {
      log('❌ Error picking image: $e');
      emit(state.copyWith(errorMessage: e.toString()));
    }
  }

  //* remove image
  void removeImage({required int id}) {
    images.removeWhere((e) => e.id == id);
    emit(state.copyWith(images: List.from(images)));
    log('🗑️ Image removed, remaining: ${images.length}');
  }

  //* add option
  void addOption({required String feature, required String value}) {
    options.add(
      OptionEntitie(id: options.length, title: feature, value: value),
    );
    emit(state.copyWith(options: List.from(options)));
    log('✅ Option added: $feature = $value');
  }

  //* remove option
  void removeOption({required int id}) {
    options.removeWhere((element) => element.id == id);
    emit(state.copyWith(options: List.from(options)));
    log('🗑️ Option removed');
  }

  //* clear cubit
  void clearCubit() {
    options.clear();
    images.clear();
    uploadedImageIds.clear();
    emit(
      state.copyWith(
        options: List.from(options),
        images: List.from(images),
        status: ProductStatus.initial,
      ),
    );
    log('🗑️ Cubit state cleared');
  }

  //* publish product
  Future<void> publishProduct({
    required String title,
    required double price,
    required String description,
    required String category,
    required String condition,
    required int? sellerId,
  }) async {
    isCreateProductLoading = true;
    emit(state.copyWith(status: ProductStatus.loading));
    try {
      log('🚀 Starting product publication...');

      // Validate inputs
      if (state.images.isEmpty) {
        isCreateProductLoading = false;
        emit(
          state.copyWith(
            status: ProductStatus.error,
            errorMessage: "Please select images",
          ),
        );
        ToastManager.showError(state.errorMessage ?? '', title: "Error");
        log('❌ Validation failed: No images selected');
        return;
      }

      if (sellerId == null) {
        isCreateProductLoading = false;
        emit(
          state.copyWith(
            status: ProductStatus.error,
            errorMessage: "Please Login Again",
          ),
        );
        ToastManager.showError(state.errorMessage ?? '', title: "Error");
        log('❌ Validation failed: No seller ID');
        return;
      }

      // Upload images first
      log('📸 Uploading ${state.images.length} image(s)...');
      await uploadImages();

      if (uploadedImageIds.isEmpty) {
        isCreateProductLoading = false;
        emit(
          state.copyWith(
            status: ProductStatus.error,
            errorMessage: "Image upload failed",
          ),
        );
        ToastManager.showError(state.errorMessage ?? '', title: "Error");
        log('❌ Image upload failed');
        return;
      }

      // Create product payload
      final productPayload = {
        "data": {
          "title": title,
          "price": price,
          "description": description,
          "category": category,
          "condition": condition,
          "isSold": false,
          "seller": sellerId,
          "images": uploadedImageIds,
          "specifications": state.options
              .map((e) => {"key": e.title, "value": e.value})
              .toList(),
        },
      };

      log('📦 Creating product with payload: $productPayload');

      // Send product creation request
      final data = await repo.createProduct(productPayload);
      data.when(
        success: (data) {
          isCreateProductLoading = false;

          // Clear product creation state
          clearCubit();

          emit(state.copyWith(status: ProductStatus.success));
          ToastManager.showSuccess(
            'Product Created Successfully',
            title: "Success",
          );

          log('✅ Product created successfully. Cache invalidated.');
        },
        failure: (networkException) {
          isCreateProductLoading = false;

          emit(
            state.copyWith(
              status: ProductStatus.error,
              errorMessage: NetworkExceptions.getErrorMessage(networkException),
            ),
          );
          ToastManager.showError(state.errorMessage ?? '', title: "Error");

          log('❌ Product creation failed: $networkException');
        },
      );
    } catch (e) {
      isCreateProductLoading = false;

      emit(
        state.copyWith(status: ProductStatus.error, errorMessage: e.toString()),
      );
      ToastManager.showError(state.errorMessage ?? '', title: "Error");

      log('❌ Exception in publishProduct: $e');
    }
  }

  //* upload images with proper error handling
  Future<void> uploadImages() async {
    try {
      if (state.images.isEmpty) {
        log('⚠️ No images to upload');
        uploadedImageIds = [];
        return;
      }

      FormData formData = FormData();

      for (XFile image in state.images.map((e) => e.image).toList()) {
        formData.files.add(
          MapEntry(
            "files",
            await MultipartFile.fromFile(image.path, filename: image.name),
          ),
        );
        log('📸 Added ${image.name} to upload');
      }

      final data = await repo.getUploadedImages(formData);
      data.when(
        success: (data) {
          try {
            uploadedImageIds = data;

            log('✅ ${data.length} images uploaded successfully');
          } catch (e) {
            log('❌ Error processing uploaded image IDs: $e');
            emit(
              state.copyWith(
                status: ProductStatus.error,
                errorMessage: 'Unable to process uploaded images',
              ),
            );
          }
        },
        failure: (networkException) {
          log('❌ Image upload failed: $networkException');

          emit(
            state.copyWith(
              status: ProductStatus.error,
              errorMessage: NetworkExceptions.getErrorMessage(networkException),
            ),
          );
        },
      );
    } catch (e) {
      log('❌ Exception in uploadImages: $e');

      emit(
        state.copyWith(status: ProductStatus.error, errorMessage: e.toString()),
      );
    }
  }
}
