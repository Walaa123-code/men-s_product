import 'package:flutter/material.dart';

import '../../data/data.dart';
import '../../data/product-model.dart';
import '../widget/custom_widget.dart';
class HomeScreen extends StatelessWidget {
  static const String routeName = "home_screen";
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 80,
        title: Text('Mens Store', style: TextStyle(
          color: Colors.teal,
          fontWeight: FontWeight.w500, fontSize: 25
        ),

        ),
centerTitle: true,
      ),
      body: FutureBuilder<List<ProductModel>>(future: getData(), builder: (context,snapshot){
        if( snapshot .hasData){
          return ListView.builder(itemBuilder: (context, index){
            return CustomWidget(productModel: snapshot.data![index]);
          },
            itemCount: snapshot.data!.length,
          );
        }
        if( snapshot .hasError){
          return Text( snapshot.error.toString());
        }
        return Center(child: CircularProgressIndicator(
          color: Colors.teal,
        ));
      }),
    );
  }
}
