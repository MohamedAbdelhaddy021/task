import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task/features/products/presentation/cubit/product_states.dart';
import 'package:task/features/products/presentation/cubit/products_cubit.dart';
import 'package:task/features/products/presentation/widgets/products_grid.dart';

class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  late ProductsCubit cubit;

  @override
  void initState() {
    super.initState();
    cubit = ProductsCubit()..getProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocProvider(
          create: (context) => cubit,
          child: BlocBuilder<ProductsCubit, ProductStates>(
            builder: (context, state) {
              if (state is GetProductsSuccessState) {
                return ProductsGrid(
                  products: state.products,
                  count: state.products.length,
                );
              } else if (state is GetProductsLoadingState) {
                return const Center(child: CircularProgressIndicator());
              } else if (state is GetProductsFailedState) {
                return Center(
                  child: Text(
                    state.msg ?? 'Something went wrong',
                    style: const TextStyle(color: Colors.red),
                  ),
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ),
      ),
    );
  }
}
