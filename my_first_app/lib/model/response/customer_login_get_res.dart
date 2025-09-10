// To parse this JSON data, do
//
//     final customerIdxGetResponse = customerIdxGetResponseFromJson(jsonString);

import 'dart:convert';

CustomerIdxGetResponse customerIdxGetResponseFromJson(String str) =>
    CustomerIdxGetResponse.fromJson(json.decode(str));

String customerIdxGetResponseToJson(CustomerIdxGetResponse data) =>
    json.encode(data.toJson());

class CustomerIdxGetResponse {
  Customer customer;

  CustomerIdxGetResponse({required this.customer});

  factory CustomerIdxGetResponse.fromJson(Map<String, dynamic> json) =>
      CustomerIdxGetResponse(customer: Customer.fromJson(json["customer"]));

  Map<String, dynamic> toJson() => {"customer": customer.toJson()};
}

class Customer {
  int idx;
  String fullname;
  String phone;
  String email;
  String image;

  Customer({
    required this.idx,
    required this.fullname,
    required this.phone,
    required this.email,
    required this.image,
  });

  factory Customer.fromJson(Map<String, dynamic> json) => Customer(
    idx: json["idx"],
    fullname: json["fullname"],
    phone: json["phone"],
    email: json["email"],
    image: json["image"],
  );

  Map<String, dynamic> toJson() => {
    "idx": idx,
    "fullname": fullname,
    "phone": phone,
    "email": email,
    "image": image,
  };
}
