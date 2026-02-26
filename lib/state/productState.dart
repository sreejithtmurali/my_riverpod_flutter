import '../models/ProductsAll.dart';

class Productstate {
  final bool isloading;
  final List<Products> products;
  final String? error;

  Productstate({required this.isloading, required this.products, this.error});

  Productstate copyWith({bool? isloading, List<Products>? products, String? error,})
  {
    return Productstate(
      isloading: isloading ?? this.isloading,
      products: products ?? this.products,
      error: error,
    );
  }

}
