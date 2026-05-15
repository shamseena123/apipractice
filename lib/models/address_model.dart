class AddressModel {
  final String city;
  final String street;

  AddressModel({required this.city, required this.street});

  factory AddressModel.fromJson(Map<String, dynamic> json) {
    return AddressModel(city: json['city'], street: json['street']);
  }
  Map<String, dynamic> toJson() {
    return {'city': city, 'street': street};
  }
}
