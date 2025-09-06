import 'package:dio/dio.dart';
import 'package:product_mens/features/home/data/product-model.dart';

Future<List<ProductModel>>getData() async {
  Dio dio = Dio();
  var response = await dio.get("https://fakestoreapi.com/products");
  print(response);
  List data = response.data;

  List<ProductModel> list = data.map((e) => ProductModel.fromJson(e)).toList();
  print(list[0].image);
  return list;
}
