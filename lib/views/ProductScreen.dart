import 'package:almater_store/views/widgets/ProductCard.dart';
import 'package:flutter/material.dart';

class Productscreen extends StatelessWidget {
  const Productscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Products List")),
      body: const Padding(
        // استخدم EdgeInsets الصحيح
        padding: EdgeInsets.symmetric(horizontal: 10),
        child: _ProductsListView(),
      ),
    );
  }
}

class _ProductsListView extends StatelessWidget {
  const _ProductsListView({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 10,
      itemBuilder: (ctx, index) {
        return const Productcard();
      },
    );
  }
}
