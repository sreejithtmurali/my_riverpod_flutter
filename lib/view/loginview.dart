import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../controller/login_controller.dart';

class Loginview  extends ConsumerWidget{
  TextEditingController email=TextEditingController();
  TextEditingController password=TextEditingController();
  final formkey=GlobalKey<FormState>();
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    var state=ref.watch(loginProvider);
    // ref.listen(loginProvider, (previous,next){
    //   if(state.user!=null){
    //     ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("login success")));
    //     //must navigate
    //   }
    // });

    return Scaffold(
      body: Form(
        key: formkey, child: Column(children: [
          TextFormField(
            decoration: InputDecoration(border: OutlineInputBorder()),
            controller: email,
            validator: (value){
              if(value!.isEmpty){
                return "please enter email";
              }
            }
          ),
        TextFormField(
            decoration: InputDecoration(border: OutlineInputBorder()),
            controller: password,
            validator: (value){
              if(value!.isEmpty){
                return "please enter password";
              }
            }
        ),
        state.errormsg!=null?Text(state.errormsg!,style: TextStyle(color: Colors.red),):Container(),
        ElevatedButton(onPressed: (){
          if(formkey.currentState!.validate()){
            ref.read(loginProvider.notifier).login(email: email.text, password: password.text);
          }
        }, child: Text("login")),
      ],),
      )
    );

  }
}