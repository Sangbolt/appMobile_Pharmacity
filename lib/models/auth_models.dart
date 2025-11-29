class Customer {
  final int makh;
  final String? hoten;
  final String? sdt;
  final String? email;
  final String? diachi;

  Customer({
    required this.makh,
    this.hoten,
    this.sdt,
    this.email,
    this.diachi,
  });

  factory Customer.fromJson(Map<String, dynamic> json) {
    return Customer(
      makh: json['makh'] as int,
      hoten: json['hoten'] as String?,
      sdt: json['sdt'] as String?,
      email: json['email'] as String?,
      diachi: json['diachi'] as String?,
    );
  }
}

class LoginResponse {
  final String token;
  final Customer user;

  LoginResponse({required this.token, required this.user});

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      token: json['token'] as String,
      user: Customer.fromJson(json['user'] as Map<String, dynamic>),
    );
  }
}
