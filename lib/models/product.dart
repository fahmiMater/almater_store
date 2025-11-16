import 'package:almater_store/models/meta.dart';
import 'package:almater_store/models/review.dart';

class Product {
   late int id;
   String? title;
   String? description;
   String? category;
   int? price;
   int? discountPercentage;
   int? rating;
  late int stock;
  late List<String> tags;
  late String brand;
   late String sku;
  late  int weight;

  late String warrantyInformation;
  late String shippingInformation;
 late  String availabilityStatus;
 late  List<Review> reviews;
 late  String returnPolicy;
 late  int minimumOrderQuantity;
 late  Meta meta;
   List<String>? images;
   String? thumbnail;

  Product({
   // required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.price,
    required this.discountPercentage,
    required this.rating,
    // required this.stock,
    // required this.tags,
    // required this.brand,
    // required this.sku,
    // required this.weight,
    // required this.dimensions,
    // required this.warrantyInformation,
    // required this.shippingInformation,
    // required this.availabilityStatus,
    // required this.reviews,
   // required this.returnPolicy,
   // required this.minimumOrderQuantity,
   // required this.meta,
    required this.images,
    required this.thumbnail,
  });

   Product.fromJson(Map<String, dynamic> json) 
  {
        id =json["id"];
        title = json["title"];
        description = json["description"];
        category = json["category"];
        price= json["price"];
        discountPercentage= json["discountPercentage"];
        rating= json["rating"];
        stock= json["stock"];
        tags= List<String>.from(json["tags"].map((x) => x));
        brand= json["brand"];
        sku= json["sku"];
        weight= json["weight"];
     
        warrantyInformation= json["warrantyInformation"];
        shippingInformation= json["shippingInformation"];
        availabilityStatus= json["availabilityStatus"];
        reviews=
            List<Review>.from(json["reviews"].map((x) => Review.fromJson(x)));
        returnPolicy= json["returnPolicy"];
        minimumOrderQuantity= json["minimumOrderQuantity"];
        meta= Meta.fromJson(json["meta"]);
        images= List<String>.from(json["images"].map((x) => x));
        thumbnail= json["thumbnail"];
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "description": description,
        "category": category,
        "price": price,
        "discountPercentage": discountPercentage,
        "rating": rating,
        "stock": stock,
        "tags": List<dynamic>.from(tags.map((x) => x)),
        "brand": brand,
        "sku": sku,
        "weight": weight,
       
        "warrantyInformation": warrantyInformation,
        "shippingInformation": shippingInformation,
        "availabilityStatus": availabilityStatus,
        "reviews": List<dynamic>.from(reviews.map((x) => x.toJson())),
        "returnPolicy": returnPolicy,
        "minimumOrderQuantity": minimumOrderQuantity,
        "meta": meta.toJson(),
        "images": List<dynamic>.from(images!.map((x) => x)),
        "thumbnail": thumbnail,
      };
}
