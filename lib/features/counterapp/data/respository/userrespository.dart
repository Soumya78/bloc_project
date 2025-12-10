import 'dart:convert';

import 'package:simpleblocapp/features/counterapp/data/model/usermodel.dart';
import 'package:http/http.dart' as http;

class Userrespository {
  Future<UserModel> fetchUsers() async {
    var response= await http.get(Uri.parse('https://jsonplaceholder.typicode.com/todos/1'));
    if (response.statusCode == 200) {
      return UserModel.fromJson(jsonDecode(response.body));
    }
    return UserModel(userID: 0, id: 0, title: '', completed: false);
  }
}