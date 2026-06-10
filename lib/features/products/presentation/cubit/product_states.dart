import 'package:task/features/products/data/models/products.dart';

abstract class ProductStates {}

class GetProductsInitialState extends ProductStates {}

class GetProductsLoadingState extends ProductStates {}

class GetProductsSuccessState extends ProductStates {
  final List<ProductsData> products;

  GetProductsSuccessState({required this.products});
}

class GetProductsFailedState extends ProductStates {
  final String? msg;

  GetProductsFailedState({required this.msg});
}
