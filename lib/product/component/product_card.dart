// import 'package:flutter/material.dart';
// import 'package:login_page_app/common/const/colors.dart';
// import 'package:login_page_app/restaurant/model/restaurant_detail_model.dart';

// class ProductCard extends StatelessWidget {
//   final Image image;
//   final String name;
//   final String detail;
//   final int price;

//   const ProductCard({
//     required this.image,
//     required this.name,
//     required this.detail,
//     required this.price,
//     key,
//   });

//   factory ProductCard.fromModel({required RestaurantProductModel model }) {
    
//   } {
//     return ProductCard(image: Image.network(model.imgUrl, height: 110, width: 110, fit: BoxFit.cover),
//    model.name,

//      model.detail,
//      model.price
//   }

//   @override
//   Widget build(BuildContext context) {
//     return IntrinsicHeight(
//       child: Row(
//         children: [
//           ClipRRect(borderRadius: BorderRadius.circular(8.0), child: image),
//           const SizedBox(width: 16.0),
//           Expanded(
//             child: Container(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.stretch,
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Text(
//                     name,
//                     style: TextStyle(
//                       fontSize: 18.0,
//                       fontWeight: FontWeight.w500,
//                     ),
//                   ),
//                   Text(
//                     detail,

//                     overflow: TextOverflow.ellipsis,
//                     maxLines: 2,

//                     style: TextStyle(color: BODY_TEXT_COLOR, fontSize: 14.0),
//                   ),
//                   Text(
//                     price,

//                     textAlign: TextAlign.right,
//                     style: TextStyle(
//                       color: PRIMARY_COLOR,
//                       fontSize: 12.0,
//                       fontWeight: FontWeight.w500,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'package:login_page_app/common/const/colors.dart';
import 'package:login_page_app/restaurant/model/restaurant_detail_model.dart';

class ProductCard extends StatelessWidget {
  final Image image;
  final String name;
  final String detail;
  final int price;

  const ProductCard({
    required this.image,
    required this.name,
    required this.detail,
    required this.price,
    super.key,
  });

  factory ProductCard.fromModel({
    required RestaurantProductModel model,
  }) {
    return ProductCard(
      image: Image.network(
        model.imgUrl,
        height: 110,
        width: 110,
        fit: BoxFit.cover,
      ),
      name: model.name,
      detail: model.detail,
      price: model.price,
    );
  }

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8.0),
            child: image,
          ),
          const SizedBox(width: 16.0),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 18.0,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 8.0),
                Text(
                  detail,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 2,
                  style: const TextStyle(
                    color: BODY_TEXT_COLOR,
                    fontSize: 14.0,
                  ),
                ),
                const SizedBox(height: 8.0),
                Text(
                  '${price.toString()}원',
                  textAlign: TextAlign.right,
                  style: const TextStyle(
                    color: PRIMARY_COLOR,
                    fontSize: 12.0,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
