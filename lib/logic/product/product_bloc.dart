import 'package:api_implementation/logic/product/product_event.dart';
import 'package:api_implementation/logic/product/product_state.dart';
import 'package:api_implementation/repository/product_repo.dart';
import 'package:api_implementation/utils/product_status.dart';
import 'package:bloc/bloc.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  ProductRepo productRepo = ProductRepo();

  ProductBloc() : super(ProductState()) {
    on<FetchProducts>(fetchProductsAPI);
  }

  void fetchProductsAPI(FetchProducts event, Emitter<ProductState> emit) async {
    await productRepo
        .fetchProducts()
        .then((value) {
          print(value);
          emit(
            state.copyWith(
              productStatus: ProductStatus.success,
              productList: value,
              message: "Success",
            ),
          );
        })
        .onError((error, stackTrace) {
          emit(
            state.copyWith(
              productStatus: ProductStatus.failure,
              message: error.toString(),
            ),
          );
        });
  }
}
