class ProfileEntity {
  final int id;
  final String name;
  final String username;
  final String email;
  final AddressEntity address;
  final String phone;
  final String website;
  final CompanyEntity company;

  ProfileEntity({
    required this.id,
    required this.name,
    required this.username,
    required this.email,
    required this.address,
    required this.phone,
    required this.website,
    required this.company,
  });
}

class AddressEntity {
  final String street;
  final String suite;
  final String city;


  AddressEntity({
    required this.street,
    required this.suite,
    required this.city,
  });
}


class CompanyEntity {
  final String name;


  CompanyEntity({
    required this.name,
  });
}