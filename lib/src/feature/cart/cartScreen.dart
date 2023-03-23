import 'package:ecommerce/src/feature/model/product.dart';
import 'package:ecommerce/src/feature/product/product_vm.dart';
import 'package:flutter/material.dart';
import 'package:flutter_credit_card/flutter_credit_card.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CartScreen extends ConsumerWidget {
  const CartScreen({super.key});
  @override
  Widget build(BuildContext context, ref) {
    final _vm = ref.watch(productVMProvider);
    final size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(title: Text("Checkout page")),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Cart Item : ${_vm.cartList.length}"),
              Text("Total Price : ${_vm.totalAmount}"),
              Text("13% gst : ${_vm.gst}"),
              Text("Net Amount : ${_vm.netAmount}"),
              Divider(),
              Container(
                height: size.height / 3,
                child: ListView.builder(
                    itemCount: _vm.cartList.length,
                    itemBuilder: (BuildContext context, int index) {
                      ProductModel product = _vm.cartList[index];
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: ListTile(
                            leading: Icon(Icons.inventory,
                                color: Colors.blue, size: 50),
                            isThreeLine: true,
                            title: Text("${product.name}"),
                            subtitle: Text(
                                "${product.description}\nPrice:${product.price}"),
                            trailing: ElevatedButton(
                                onPressed: () {
                                  _vm.removeFromCart(product: product);
                                  ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                          content: Text(
                                              'Product removed from cart')));
                                },
                                child: Text("Remove from cart"))),
                      );
                    }),
              ),
              Divider(),
              CreditCardForm(
                formKey: _vm.formKey,
                cardNumber: _vm.cardNumber,
                cvvCode: _vm.cvvCode,
                isHolderNameVisible: true,
                isCardNumberVisible: true,
                isExpiryDateVisible: true,
                cardHolderName: _vm.cardHolderName,
                expiryDate: _vm.expiryDate,
                themeColor: Colors.blue,
                cardNumberDecoration: InputDecoration(
                  labelText: 'Number',
                  hintText: 'XXXX XXXX XXXX XXXX',
                ),
                expiryDateDecoration: InputDecoration(
                  labelText: 'Expired Date',
                  hintText: 'XX/XX',
                ),
                cvvCodeDecoration: InputDecoration(
                  labelText: 'CVV',
                  hintText: 'XXX',
                ),
                cardHolderDecoration: InputDecoration(
                  labelText: 'Card Holder',
                ),
                onCreditCardModelChange: (e) {},
              ),
              Center(
                child: ElevatedButton(
                    onPressed: () {
                      if (_vm.formKey.currentState!.validate()) {
                        print("valid");
                      }
                    },
                    child: Text("Pay")),
              )
            ],
          ),
        ),
      ),
    );
  }
}
