import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:my_riverpod_flutter/view/home.dart';
import 'package:my_riverpod_flutter/view/loginview.dart';

import 'controller/counter_notifier.dart';

void main() {
  runApp(ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: Loginview(),
    );
  }
}

class MyHomePage extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    var provider = ref.watch(counterProvider);
    return Scaffold(body: Center(child: Text("${provider.count}")),

    floatingActionButton: FloatingActionButton(onPressed: (){
      ref.read(counterProvider.notifier).increment();
    }),
    );
  }
}
