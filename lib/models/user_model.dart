class User {
  String name;
  String gender;
  int age;

  User({
    required this.name,
    required this.gender,
    required this.age,
  });
}

// Data dummy user
User dummyUser = User(
  name: 'Dzaki Mutammadien I',
  gender: 'Laki-laki',
  age: 10,
);