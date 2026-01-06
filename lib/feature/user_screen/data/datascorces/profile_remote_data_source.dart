import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:sarmad/core/error/exceptions.dart';
import 'package:sarmad/feature/user_screen/data/model/profile_model.dart';

abstract interface class ProfileRemoteDataSource {
  Future<List<ProfileModel>> getAllUsers();
}

class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  final http.Client client;


  ProfileRemoteDataSourceImpl({required this.client});

  @override
  Future<List<ProfileModel>> getAllUsers() async {
    try {
      final response = await client.get(
        Uri.parse('https://jsonplaceholder.typicode.com/users'),
      );

      if (response.statusCode == 200) {
        final List<dynamic> decodedData = json.decode(response.body);
        return decodedData
            .map((json) => ProfileModel.fromJson(json))
            .toList();
      } else {
        throw ServerException('Failed to load users: ${response.statusCode}');
      }
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}