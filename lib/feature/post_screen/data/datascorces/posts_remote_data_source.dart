import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:sarmad/core/error/exceptions.dart';
import 'package:sarmad/feature/post_screen/data/model/posts_model.dart';

abstract interface class PostsRemoteDataSource {
  Future<List<PostsModel>> getUserPosts();
  Future<List<PostsModel>> getUserPostsById(int id);

}


class PostsRemoteDataSourceImpl implements PostsRemoteDataSource {
  final http.Client client; 
  PostsRemoteDataSourceImpl({required this.client});

  final String baseUrl = 'https://jsonplaceholder.typicode.com/posts';
  @override
  Future<List<PostsModel>> getUserPosts() async {
    try {
      final response = await client.get(
        Uri.parse(baseUrl),
      );

      if (response.statusCode == 200) {
        final List<dynamic> decodedData = json.decode(response.body);
        final List<PostsModel> res = decodedData.map((json) => PostsModel.fromJson(json)).toList();
        return res;
      } else {
        throw ServerException('Failed to load posts: ${response.statusCode}');
      }
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

    @override
  Future<List<PostsModel>> getUserPostsById(int id) async{
    try{
      final respons = await client.get(
        Uri.parse('$baseUrl?userId=$id')
      );

      if(respons.statusCode == 200){
        final List<dynamic> decodedData = json.decode(respons.body);
        return decodedData.map((json) => PostsModel.fromJson(json)).toList();
      }else {
        throw ServerException('Failed to load user: ${respons.statusCode}');
      }
    }catch(e){
      throw ServerException(e.toString());
    }
  }
}