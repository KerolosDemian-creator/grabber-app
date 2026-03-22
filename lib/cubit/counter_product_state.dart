import 'package:grabber/models/product_model.dart';

abstract class CounterProductState {}

class CounterProductInitialState extends CounterProductState {}

class CounterProductUpdatedState extends CounterProductState {
  final List<ProductModel> products;
  CounterProductUpdatedState(this.products);
}
