import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:my_riverpod_flutter/controller/product_contoller.dart';
import 'package:my_riverpod_flutter/state/productState.dart';

class Home extends ConsumerWidget{
  @override
  Widget build(BuildContext context, WidgetRef ref) {
  var state=ref.watch(productProvider);
  return Scaffold(
   body: _buildBody(state),
  );
  }

  Widget? _buildBody(Productstate state) {
    if(state.isloading){
      return Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    if(state.error!=null){
      return Scaffold(body: Center(child: Text("${state.error}")));
    }
    return Scaffold(
      body: ListView.builder(
        itemCount: state.products.length,
        itemBuilder: (BuildContext context, int index) {
          return ListTile(
            title: Text("${state.products[index].title}"),
            subtitle: Text("${state.products[index].description}"),
          );
        },
      ),
    );
  }

}