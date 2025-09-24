import 'package:api/models/product_model.dart';
import 'package:api/product_details_screen/product_details.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shimmer/shimmer.dart';

class ProductHome extends StatefulWidget {
  const ProductHome({super.key});

  @override
  State<ProductHome> createState() => _ProductHomeState();
}

class _ProductHomeState extends State<ProductHome> {
  List<ProductModel>? products;
  bool isLoading = true;

  @override
  void initState() {
    fetchProduct();
    super.initState();
  }

  Future<void> fetchProduct() async {
    final response = await http.get(
      Uri.parse('https://api.restful-api.dev/objects'),
    );

    if (response.statusCode == 200) {
      setState(() {
        products = productModelFromJson(response.body);
        isLoading = false;
      });
    } else {
      print("Faild to connect API");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Center(child: Text("All Products",style: TextStyle(
          fontSize: 20,fontWeight: FontWeight.bold
        ),)),
      ),
      body: isLoading == true
          ? ListView.builder(
              itemCount: 10,
              itemBuilder: (BuildContext context, index) {
                return SizedBox(
                  width: double.infinity,
                  height: 100,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 5),
                    child: Shimmer.fromColors(
                      baseColor: Colors.grey.withOpacity(0.2),
                      highlightColor: Colors.white,
                      child: Container(color: Colors.white),
                    ),
                  ),
                );
              },
            )
          : ListView.builder(
              itemCount: products?.length ?? 0,
              itemBuilder: (context, index) {
                ProductModel? item = products?[index];
                return 
                  products != null ?
                  InkWell(
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => ProductDetails(productModel: item),),
                    );
                  },

                  child: Card(
                    child: ListTile(
                      title: Text(item?.id ?? "",style: TextStyle(
                        fontSize: 16,fontWeight: FontWeight.w800,color: Colors.amber
                      ),),
                      subtitle: Text(item?.name ?? "",style: TextStyle(
                        fontWeight: FontWeight.w700,color: Colors.deepOrangeAccent
                      ),),


                    ),
                  ),
                ) : Text("No Data Found");
              },
            ),
    );
  }
}
