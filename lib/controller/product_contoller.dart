import 'package:flutter_riverpod/legacy.dart';
import 'package:my_riverpod_flutter/service/ApiServiece.dart';
import 'package:my_riverpod_flutter/state/productState.dart';

class ProductNotifier extends StateNotifier<Productstate> {
  Apiserviece apiservice;

ProductNotifier(this.apiservice) : super(Productstate(isloading: true, products: [])){
  fetch();
}

  Future<void> fetch() async {
    state = state.copyWith(isloading: true);
    try {
      final list = await apiservice.fetchproducts();
      state = state.copyWith(isloading: false, products: list!);
    } catch (e) {
      state = state.copyWith(error: e.toString(),isloading: false);
    }
  }
}
final productProvider= StateNotifierProvider<ProductNotifier, Productstate>((ref) => ProductNotifier(Apiserviece()));