import 'package:api_implementation/model/product_model.dart';
import 'package:api_implementation/utils/product_status.dart';
import 'package:equatable/equatable.dart';

class ProductState extends Equatable {
  final ProductStatus productStatus;
  final List<ProductModel> productList;
  final String message;

  const ProductState({
    this.productStatus = ProductStatus.loading,
    this.productList = const <ProductModel>[],
    this.message = '',
  });

  ProductState copyWith({
    final ProductStatus? productStatus,
    final List<ProductModel>? productList,
    final String? message,
  }) {
    return ProductState(
      productStatus: productStatus ?? this.productStatus,
      productList: productList ?? this.productList,
      message: message ?? this.message,
    );
  }

  @override
  List<Object?> get props => [productStatus, productList, message];
}
