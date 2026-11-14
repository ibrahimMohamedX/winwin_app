import 'package:WinWin/Modules/main/domain/entity/image_entitie.dart';
import 'package:WinWin/Modules/main/domain/entity/option_entitie.dart';

enum ProductStatus { initial, loading, success, error }

class CreateProductState {
  final List<OptionEntitie> options;
  final ProductStatus status;
  final String? errorMessage;
  final List<ImageEntitie> images;

  CreateProductState({
    this.options = const [],
    this.status = ProductStatus.initial,
    this.errorMessage,
    this.images = const [],
  });

  CreateProductState copyWith({
    List<OptionEntitie>? options,
    ProductStatus? status,
    String? errorMessage,
    List<ImageEntitie>? images,
  }) {
    return CreateProductState(
      options: options ?? this.options,
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      images: images ?? this.images,
    );
  }
}
