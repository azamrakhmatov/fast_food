import 'package:login_page_app/common/const/data.dart';


// part 'restaurant_model.g.dart'; 



enum RestaurantPriceRange { expensive, medium, cheap }


// @JsonSerializable()
class RestaurantModel {
  final String id;
  final String name;
  final String thumbUrl;
  final List<String> tags;
  final RestaurantPriceRange priceRange;
  final int ratingsCount; // double edi
  final int deliveryTime;
  final int deliveryFee;
  final double ratings; // yangi yozildi

  RestaurantModel({
    required this.id,
    required this.name,
    required this.thumbUrl,
    required this.tags,
    required this.priceRange,
    required this.ratingsCount,
    required this.deliveryTime,
    required this.deliveryFee,
    required this.ratings,
  });

  factory RestaurantModel.fromJson({required Map<String, dynamic> json}) {
    return RestaurantModel(
      id: json['id'],
      name: json['name'],
      thumbUrl: 'http://$ip${json['thumbUrl']}',
      tags: List<String>.from(json['tags']),
      priceRange: RestaurantPriceRange.values.firstWhere(
        (e) => e.name == json['price'],
        orElse: () => RestaurantPriceRange.medium,
      ),
 


      ratingsCount: json['ratingsCount'],
      deliveryTime: json['deliveryTime'],
      deliveryFee: json['deliveryFee'],
      ratings: (json['rating'] ?? 0).toDouble(),
    );
  }
}
