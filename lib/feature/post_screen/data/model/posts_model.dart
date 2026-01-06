import 'package:sarmad/feature/post_screen/domain/entities/posts_entities.dart';

class PostsModel extends PostsEntities {
  PostsModel({required super.userId, required super.id, required super.title, required super.body});
  factory PostsModel.fromJson(Map<String, dynamic> json) {
    return PostsModel(
      userId: json['userId'],
      id: json['id'],
      title: json['title'],
      body: json['body'],
    );
  }
}