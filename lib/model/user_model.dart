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

<<<<<<< HEAD
  // The dummy account. Log in with:
  //   Email:    suraj@example.com
  //   Password: poshak123
  // Change these to your own details if you like.
=======

 
>>>>>>> main
  static UserModel currentUser = UserModel(
    fullName: 'Basuna Manandhar',
    email: 'basuna123@gmail.com',
    password: '123poshak',
    phone: '9876541230',
    address: ' Kathmandu, Nepal',
  );
}