import 'package:dio/dio.dart';
import 'package:dio_practice/models/post_model.dart';

class PostService {
  final Dio dio = Dio(
    BaseOptions(baseUrl: 'https://jsonplaceholder.typicode.com')
  );
  Future<List<PostModel>>fetchPosts()async{
    final response = await dio.get('/posts');
    final List<dynamic>data = response.data;
    return data.map((json)=>PostModel.fromJson(json)).toList();
  }
}