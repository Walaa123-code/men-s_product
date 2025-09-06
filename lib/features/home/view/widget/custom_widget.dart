import 'package:flutter/material.dart';

import '../../data/product-model.dart';

class CustomWidget extends StatelessWidget {
  CustomWidget({super.key, required this.productModel});
  final ProductModel productModel;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(6.0),
      child: Card(
        color: Colors.black,
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            children: [
              Row(
                children: [
                  Text(productModel.id.toString(),
                      style: TextStyle(
                          color: Colors.teal,
                          fontSize: 18,
                          fontWeight: FontWeight.bold)),
                  Spacer(),
                  Text(
                         productModel.category,
                      style: TextStyle(
                          color: Colors.teal,
                          fontSize: 18,
                          fontWeight: FontWeight.bold)),
                ],
              ),
              Image.network(
                productModel.image,
                height: 400,
                //fit: BoxFit.cover,
              ),
              SizedBox(height: 15),
             Text( productModel.description,
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold)),
              SizedBox(height: 15),
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                        'Price: ${productModel.price.toString()}\$',
                        style: TextStyle(
                            color: Colors.teal,
                            fontSize: 18,
                            fontWeight: FontWeight.bold)),
                    Spacer(),
                    Icon(Icons.star, color: Colors.orange,size: 28,),
                    Icon(Icons.star, color: Colors.orange,size: 28,),
                    Icon(Icons.star, color: Colors.orange,size: 28,)
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
