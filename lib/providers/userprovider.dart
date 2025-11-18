import 'package:e_commerce/models/user_model.dart';
import 'package:flutter/material.dart';

class Userprovider extends ChangeNotifier {
  UserModel? _userModel;

  Future<void> getdata() async{
    _userModel = await UserService.getdata();
    notifyListeners();
  }
}