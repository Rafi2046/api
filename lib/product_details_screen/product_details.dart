import 'package:api/models/product_model.dart';
import 'package:flutter/material.dart';

class ProductDetails extends StatefulWidget {
  ProductModel? productModel;

  ProductDetails({super.key, this.productModel});

  @override
  State<ProductDetails> createState() => _ProductDetailsState();
}

class _ProductDetailsState extends State<ProductDetails> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Center(child: Text("Product Details")),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          spacing: 12,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.productModel?.id ?? "",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: Colors.amber,
              ),
            ),
            Text(
              widget.productModel?.name ?? "",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Colors.deepOrangeAccent,
              ),
            ),
            Text(widget.productModel?.data?.color ?? ""),
            Text(widget.productModel?.data?.capacity ?? ""),
          ],
        ),
      ),
    );
  }
}
