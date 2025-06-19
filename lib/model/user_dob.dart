class UserDob {
  DateTime date;
    int age;

    UserDob({
        required this.date,
        required this.age,
    });

    factory UserDob.fromJson(Map<String, dynamic> json) {

      final date = json['date'];
    return UserDob(date: DateTime.parse(date), age: json['age']);
    }
}