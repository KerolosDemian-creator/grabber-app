import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grabber/cubit/counter_product_state.dart';
import 'package:grabber/models/product_model.dart';

class CounterProductCubit extends Cubit<CounterProductState> {
  CounterProductCubit() : super(CounterProductInitialState());
  final List<ProductModel> _products = [];
  void addProduct(ProductModel product) {
    _products.add(product);
    emit(CounterProductUpdatedState(List.from(_products)));
  }

  void removeProduct(ProductModel product) {
    _products.remove(product);
    emit(CounterProductUpdatedState(List.from(_products)));
  }

  int countItem(ProductModel product) {
    return _products.where((p) => p.id == product.id).length;
  }

  List<ProductModel> getUniqueProducts() {
    final ids = _products.map((e) => e.id).toSet();
    return ids.map((p) => _products.firstWhere((e) => e.id == p)).toList();
  }

  int countTotalItems() {
    return _products.length;
  }

  double totalPrice() {
    return _products.fold(
      0,
      (previousValue, element) => previousValue + element.price,
    );
  }
}
