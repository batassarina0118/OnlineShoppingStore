class UserModel {
  String fullName;
  String email;
  String password;
  String phone;
  String address;

  UserModel({
    required this.fullName,
    required this.email,
    required this.password,
    this.phone = '',
    this.address = '',
  });

  String get initial =>
      fullName.trim().isEmpty ? '?' : fullName.trim()[0].toUpperCase();

  // The dummy account. Log in with:
  //   Email:    suraj@example.com
  //   Password: poshak123
  // Change these to your own details if you like.
  static UserModel currentUser = UserModel(
    fullName: 'Suraj Thapa',
    email: 'suraj@example.com',
    password: 'poshak123',
    phone: '9801234567',
    address: 'Ward 3, Lazimpat, Kathmandu',
  );
}