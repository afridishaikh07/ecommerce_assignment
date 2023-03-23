import 'package:ecommerce/src/feature/model/product.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final productVMProvider = ChangeNotifierProvider.autoDispose<ProductVM>((ref) {
  return ProductVM();
});

class ProductVM with ChangeNotifier {
  var fakeJson = [
    {"name": "Product 1", "price": 100.0, "description": "Descrition 1"},
    {"name": "Product 2", "price": 200.0, "description": "Descrition 2"},
    {"name": "Product 3", "price": 300.0, "description": "Descrition 3"},
    {"name": "Product 4", "price": 400.0, "description": "Descrition 4"},
    {"name": "Product 5", "price": 500.0, "description": "Descrition 5"},
    {"name": "Product 6", "price": 600.0, "description": "Descrition 6"},
  ];

  List<ProductModel> productList = [];
  List<ProductModel> cartList = [];

  double totalAmount = 0.0;
  double gst = 0.0;
  double netAmount = 0.0;

  //card
  String cardNumber = '';
  String expiryDate = '';
  String cardHolderName = '';
  String cvvCode = '';
  bool isCvvFocused = false;
  bool useGlassMorphism = false;
  bool useBackgroundImage = false;
  OutlineInputBorder? border;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  ProductVM() {
    getProduct();
  }

  getProduct() {
    for (var i in fakeJson) {
      ProductModel product = ProductModel.fromJson(i);
      productList.add(product);
    }
    notifyListeners();
  }

  addToCart({required ProductModel product}) {
    cartList.add(product);
    calculatePrice();
  }

  removeFromCart({required ProductModel product}) {
    cartList.remove(product);
    calculatePrice();
  }

  calculatePrice() {
    netAmount = 0.0;
    for (var i in cartList) {
      netAmount += i.price!;
    }
    gst = (13 * netAmount) / 100;
    totalAmount = gst + netAmount;
    notifyListeners();
  }
}
