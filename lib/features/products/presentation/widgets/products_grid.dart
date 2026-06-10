import 'package:flutter/material.dart';
import 'package:task/core/widgets/app_image.dart';
import 'package:task/features/products/data/models/products.dart';

class ProductsGrid extends StatelessWidget {
  const ProductsGrid({super.key, required this.products, required this.count});
  final List<ProductsData> products;
  final int count;
  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      physics: BouncingScrollPhysics(),
      padding: EdgeInsets.all(16),
      itemCount: count,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio: 130 / 165,
      ),
      itemBuilder: (context, index) => _Item(model: products[index]),
    );
  }
}

class _Item extends StatelessWidget {
  const _Item({required this.model});
  final ProductsData model;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadiusGeometry.only(
              topLeft: Radius.circular(16),
              topRight: Radius.circular(16),
            ),
            child: Stack(
              alignment: Alignment.topRight,
              children: [
                AppImage(
                  model.image!,
                  height: 120,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                Positioned(
                  right: 8,
                  top: 12,
                  child: IconButton.filled(
                    onPressed: () {},
                    icon: Icon(Icons.favorite_outline),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  model.title ?? '',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    color: const Color(0xff283867),
                  ),
                ),
                Text(
                  model.description ?? '',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    color: const Color(0xff283867),
                  ),
                ),
                Text(
                  'EGP ${model.price}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontWeight: FontWeight.w400,
                    fontSize: 12,
                    color: const Color(0xff283867),
                  ),
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      'Review (${model.rating?.rate!.toStringAsFixed(1)})',
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 10,
                        color: const Color(0xff283867),
                      ),
                    ),
                    Icon(Icons.star_rounded, color: Colors.amber, size: 14),
                    Spacer(),
                    IconButton.filled(
                      onPressed: () {},
                      icon: Icon(Icons.add, fontWeight: FontWeight.w800),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
