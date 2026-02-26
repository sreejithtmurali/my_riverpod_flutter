import 'package:flutter_riverpod/legacy.dart';
import 'package:my_riverpod_flutter/service/ApiServiece.dart';
import 'package:my_riverpod_flutter/state/loginstate.dart';

import '../models/User.dart';

class LoginNotifier extends StateNotifier<Loginstate> {
  Apiserviece apiserviece;

  LoginNotifier(this.apiserviece) : super(Loginstate(isLoading: false, user: User()));

  Future<void> login({required String email, required String password}) async {
    state=state.copyWith(isLoading: true);
    try{
       User ?user=await apiserviece.login(email: email, password: password);
      state=state.copyWith(isLoading: false,user: user!);
    }
    catch (e){
      state=state.copyWith(errormsg: e.toString(),isLoading: null);
    }

  }
}

final loginProvider=StateNotifierProvider<LoginNotifier,Loginstate>((ref) => LoginNotifier(Apiserviece()));