class UserModel {
  final int userID;
  final int id;
  final String title;
  final bool completed;

  UserModel({
    required this.userID,
    required this.id,
    required this.title,
    required this.completed,
  });

  // Fix: json['userId"'] → json['userId']
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      userID: json['userId'],
      id: json['id'],
      title: json['title'],
      completed: json['completed'],
    );
  }

  // ✔️ toJson function
  Map<String, dynamic> toJson() {
    return {
      'userId': userID,
      'id': id,
      'title': title,
      'completed': completed,
    };
  }
}
