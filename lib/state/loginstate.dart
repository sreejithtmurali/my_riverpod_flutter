import '../models/User.dart';

class Loginstate {
 final bool isLoading;
 final User user;
  String ?errormsg;

 Loginstate({required this.isLoading, required this.user, this.errormsg});

 Loginstate copyWith({bool? isLoading, User? user, String? errormsg}){
   return Loginstate(
       isLoading: isLoading??this.isLoading,
       user: user??this.user,
       errormsg: errormsg);
 }
}