import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task/core/logic/dio_helper.dart';
import 'package:task/features/products/data/models/products.dart';

import 'product_states.dart';

class ProductsCubit extends Cubit<ProductStates> {
  ProductsCubit() : super(GetProductsInitialState());

  Future<void> getProducts() async {
    emit(GetProductsLoadingState());
    final response = await DioHelper.instance.get(
      'products',
    );

    if (response != null && response.isSuccess) {
      List data = response.response!.data['products'];
      final products = data.map((e) => ProductsData.fromJson(e)).toList();
      emit(GetProductsSuccessState(products: products));
    } else {
      emit(GetProductsFailedState(msg: 'Failed to load products'));
    }
  }
}
