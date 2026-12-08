import 'dart:convert';
import 'package:http/http.dart' as http;
import 'Post.dart';

class Service {

  static String URL_BASE = "https://jsonplaceholder.typicode.com/posts";

  static Future<Post> queryPostOne() async{
    final response = await http.get(Uri.parse("$URL_BASE/1"));

    if(response.statusCode == 200){
      return Post.fromJson(json.decode(response.body));
    } else {
      throw Exception("Error en conexion");
    }

  }

  static Future<Post> queryPost(String id) async{
    final response = await http.get(Uri.parse("$URL_BASE/$id"));

    if(response.statusCode == 200){
      return Post.fromJson(json.decode(response.body));
    } else {
      throw Exception("Error en conexion");
    }

  }

}