import 'package:ecommerce/src/feature/cart/cartScreen.dart';
import 'package:ecommerce/src/feature/model/product.dart';
import 'package:ecommerce/src/feature/product/product_vm.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ProductScreen extends ConsumerWidget {
  const ProductScreen({super.key});
  @override
  Widget build(BuildContext context, ref) {
    final _vm = ref.watch(productVMProvider);
    return Scaffold(
      appBar:
          AppBar(title: Text("Cart Item : ${_vm.cartList.length}"), actions: [
        Padding(
            padding: const EdgeInsets.all(8.0),
            child: ElevatedButton(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (context) => CartScreen()),
                  );
                },
                child: Text("Place Order"),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.green)))
      ]),
      body: ListView.builder(
          itemCount: _vm.productList.length,
          itemBuilder: (BuildContext context, int index) {
            ProductModel product = _vm.productList[index];
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: ListTile(
                  leading: Icon(Icons.inventory, color: Colors.blue, size: 50),
                  isThreeLine: true,
                  title: Text("${product.name}"),
                  subtitle:
                      Text("${product.description}\nPrice:${product.price}"),
                  trailing: ElevatedButton(
                      onPressed: () {
                        _vm.addToCart(product: product);
                        ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Product added to cart')));
                      },
                      child: Text("Add to cart"))),
            );
          }),
    );
  }
}
