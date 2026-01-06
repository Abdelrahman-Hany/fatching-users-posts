import 'package:sarmad/feature/user_screen/domain/entities/profile.dart';

class ProfileModel extends ProfileEntity{
  ProfileModel({required super.id, required super.name, required super.username, required super.email, required super.address, required super.phone, required super.website, required super.company});

  factory ProfileModel.fromJson(Map<String, dynamic> json){
    return ProfileModel(
      id: json['id'],
      name: json['name'],
      username: json['username'],
      email: json['email'],
      address: AddressEntity(
        street: json['address']['street'],
        suite: json['address']['suite'],
        city: json['address']['city'],
      ),
      phone: json['phone'],
      website: json['website'],
      company: CompanyEntity(
        name: json['company']['name'],
      ),
    );
  }
}
